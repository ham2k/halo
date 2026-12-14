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
class TranslationsTr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsTr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsTr _root = this; // ignore: unused_field

	@override 
	TranslationsTr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsTr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$tr common = _Translations$common$tr._(_root);
	@override late final _Translations$onboarding$tr onboarding = _Translations$onboarding$tr._(_root);
	@override late final _Translations$startScreen$tr startScreen = _Translations$startScreen$tr._(_root);
	@override late final _Translations$testerOverlay$tr testerOverlay = _Translations$testerOverlay$tr._(_root);
	@override late final _Translations$extensionsPanel$tr extensionsPanel = _Translations$extensionsPanel$tr._(_root);
	@override late final _Translations$home$tr home = _Translations$home$tr._(_root);
	@override late final _Translations$chase$tr chase = _Translations$chase$tr._(_root);
	@override late final _Translations$dialogs$tr dialogs = _Translations$dialogs$tr._(_root);
	@override late final _Translations$operation$tr operation = _Translations$operation$tr._(_root);
	@override late final _Translations$map$tr map = _Translations$map$tr._(_root);
	@override late final _Translations$mapsView$tr mapsView = _Translations$mapsView$tr._(_root);
	@override late final _Translations$activitiesView$tr activitiesView = _Translations$activitiesView$tr._(_root);
	@override late final _Translations$loggingControls$tr loggingControls = _Translations$loggingControls$tr._(_root);
	@override late final _Translations$formChrome$tr formChrome = _Translations$formChrome$tr._(_root);
	@override late final _Translations$qsoEditForm$tr qsoEditForm = _Translations$qsoEditForm$tr._(_root);
	@override late final _Translations$qsoList$tr qsoList = _Translations$qsoList$tr._(_root);
	@override late final _Translations$loggingPanel$tr loggingPanel = _Translations$loggingPanel$tr._(_root);
	@override late final _Translations$fyi$tr fyi = _Translations$fyi$tr._(_root);
	@override late final _Translations$callInfo$tr callInfo = _Translations$callInfo$tr._(_root);
	@override late final _Translations$settings$tr settings = _Translations$settings$tr._(_root);
	@override late final _Translations$commands$tr commands = _Translations$commands$tr._(_root);
	@override late final _Translations$commandDialog$tr commandDialog = _Translations$commandDialog$tr._(_root);
	@override late final _Translations$sets$tr sets = _Translations$sets$tr._(_root);
	@override late final _Translations$themes$tr themes = _Translations$themes$tr._(_root);
	@override late final _Translations$keyboardShortcuts$tr keyboardShortcuts = _Translations$keyboardShortcuts$tr._(_root);
	@override late final _Translations$expiredBuild$tr expiredBuild = _Translations$expiredBuild$tr._(_root);
	@override late final _Translations$staleness$tr staleness = _Translations$staleness$tr._(_root);
	@override late final _Translations$spotting$tr spotting = _Translations$spotting$tr._(_root);
	@override late final _Translations$dataFiles$tr dataFiles = _Translations$dataFiles$tr._(_root);
	@override late final _Translations$updates$tr updates = _Translations$updates$tr._(_root);
	@override late final _Translations$extensionService$tr extensionService = _Translations$extensionService$tr._(_root);
	@override late final _Translations$gpsFollower$tr gpsFollower = _Translations$gpsFollower$tr._(_root);
	@override late final _Translations$operationLocationScreen$tr operationLocationScreen = _Translations$operationLocationScreen$tr._(_root);
	@override late final _Translations$versionLabel$tr versionLabel = _Translations$versionLabel$tr._(_root);
	@override late final _Translations$notices$tr notices = _Translations$notices$tr._(_root);
	@override late final _Translations$syncAccount$tr syncAccount = _Translations$syncAccount$tr._(_root);
	@override late final _Translations$deepLink$tr deepLink = _Translations$deepLink$tr._(_root);
	@override late final _Translations$confirmDevice$tr confirmDevice = _Translations$confirmDevice$tr._(_root);
	@override late final _Translations$switchAccounts$tr switchAccounts = _Translations$switchAccounts$tr._(_root);
	@override late final _Translations$qsonImport$tr qsonImport = _Translations$qsonImport$tr._(_root);
	@override late final _Translations$adifImport$tr adifImport = _Translations$adifImport$tr._(_root);
	@override late final _Translations$offline$tr offline = _Translations$offline$tr._(_root);
	@override late final _Translations$exportSettings$tr exportSettings = _Translations$exportSettings$tr._(_root);
	@override late final _Translations$templateEditor$tr templateEditor = _Translations$templateEditor$tr._(_root);
	@override late final _Translations$fileOpen$tr fileOpen = _Translations$fileOpen$tr._(_root);
	@override late final _Translations$sharedOperations$tr sharedOperations = _Translations$sharedOperations$tr._(_root);
	@override late final _Translations$diagInfo$tr diagInfo = _Translations$diagInfo$tr._(_root);
	@override late final _Translations$wrapped$tr wrapped = _Translations$wrapped$tr._(_root);
}

// Path: common
class _Translations$common$tr extends Translations$common$en {
	_Translations$common$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Kaydet';
	@override String get ok => 'Tamam';
	@override String get cancel => 'İptal';
	@override String get delete => 'Sil';
	@override String get create => 'Oluştur';
	@override String get error => 'Hata';
	@override String get close => 'Kapat';
	@override String get done => 'Tamamlandı';
	@override String get revert => 'Geri Al';
	@override String get callsign => 'Çağrı İşareti';
	@override String get clear => 'Temizle';
	@override String get dismiss => 'Kapat';
	@override String get copyDetails => 'Ayrıntıları kopyala';
	@override String get expand => 'Genişlet';
	@override String get collapse => 'Daralt';
	@override late final _Translations$common$list$tr list = _Translations$common$list$tr._(_root);
}

// Path: onboarding
class _Translations$onboarding$tr extends Translations$onboarding$en {
	_Translations$onboarding$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Ham2K Power Logger\'a hoş geldiniz!';
	@override String get welcomeBody => 'İhtiyaçlarınıza daha iyi uyum sağlayabilmemiz için birkaç sorumuz var.';
	@override String get skip => 'Atla';
	@override String get kContinue => 'Devam';
	@override String get back => 'Geri';
	@override String get next => 'İleri';
	@override String get done => 'Tamamlandı';
	@override String get callsignTitle => 'Çağrı işaretiniz nedir?';
	@override String get callsignBody => 'Bu uygulamadan yararlanabilmek için bir Amatör Telsiz Operatörü Lisansına ihtiyacınız var';
	@override String get callsignLabel => 'Operatörün Çağrı İşareti';
	@override String get alreadyHaveAccount => 'Zaten bir hesabınız var mı?';
	@override String get foundSiblingTitle => 'Mevcut bir hesap bağlansın mı?';
	@override String foundSiblingBody({required Object app}) => 'Bu cihazda ${app} bulduk. Bu uygulamayı aynı hesaba bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.';
	@override String get foundPoloBody => 'Bu cihazda Ham2K Portable Logger\'ın eski bir sürümünü bulduk. Bu uygulamayı aynı hesaba bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.';
	@override String get foundSiblingsBody => 'Bu cihazda başka Ham2K uygulamaları bulduk. Bu uygulamayı onların hesaplarından birine bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.';
	@override String linkWithApp({required Object app}) => '${app} ile bağla';
	@override String get linkWithPolo => 'Eski sürümdeki hesapla bağla';
	@override String get setUpFresh => 'Sıfırdan kur';
	@override String get activitiesTitle => 'Favori Aktiviteler';
	@override String get activitiesBody => 'Bu popüler aktivasyon programlarından herhangi biriyle ilgileniyor musunuz?';
	@override String get activitiesFooter => '(Ayarlar\'da daha fazla seçenek bulabilirsiniz)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Bulut Senkronizasyonu';
	@override String get syncBody => 'Ham2K Log Filer, loglarınızın bir yedeğini bulutta tutar ve onları Ham2K uygulamalarını kullandığınız tüm cihazlar arasında senkronize eder.';
	@override String get syncPricing => 'Ücretsiz! Ama ücretli bir abonelik daha hızlı çalışmasını sağlar.';
	@override String get syncLabel => 'Bulut Senkronizasyonunu Etkinleştir';
	@override String get syncOffWarning => 'UYARI: bu, örneğin cihazınız çökerse veya kaybolursa operasyon verilerinizi kaybetme olasılığınızı artırır.';
	@override String get notNow => 'Şimdi değil';
	@override String get consentTitle => 'Veri & Gizlilik';
	@override String get consentUsageBody => 'Uygulamayı daha iyi hale getirmemize yardımcı olmak için performans, çökme ve uygulama kullanım verilerini toplamak istiyoruz.';
	@override String get consentUsageLabel => 'Uygulama kullanım verilerini paylaş';
	@override String get consentOperationBody => 'Bazı özellikler operasyon verilerinizin diğer kullanıcılarla paylaşılmasını gerektirebilir. Dilediğiniz zaman bundan vazgeçebilirsiniz.';
	@override String get consentOperationLabel => 'Operasyon Verilerini Paylaş';
	@override String get finishingSetupTitle => 'Kurulum tamamlanıyor…';
	@override String get finishingSetup => 'Referans verileri indiriliyor…';
}

// Path: startScreen
class _Translations$startScreen$tr extends Translations$startScreen$en {
	_Translations$startScreen$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get credits => 'KI2D ve arkadaşlar tarafından';
}

// Path: testerOverlay
class _Translations$testerOverlay$tr extends Translations$testerOverlay$en {
	_Translations$testerOverlay$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get tape => 'DİKKAT: YAPIM AŞAMASINDA';
	@override String get warningTitle => 'Bu uygulama hâlâ geliştiriliyor';
	@override String get warningBody => 'Çoğu özelliğin yüzeyi engebeli ve her yerde takılıp düşme tehlikesi var. Lütfen güncellemeleri düzenli olarak kontrol edin.';
	@override String whatsNew({required Object build}) => 'Build ${build} ile gelen yenilikler';
	@override String get thanks => 'Bu uygulamayı geliştirmemize yardım etmek uğruna logunuzu riske attığınız için teşekkür ederiz!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$tr extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Aktiviteler';
	@override String get categoryAward => 'Ödüller';
	@override String get categoryContest => 'Yarışmalar';
	@override String get categoryLookup => 'Çağrı İşareti Sorguları';
	@override String get categorySpots => 'Spot Kaynakları';
	@override String get categoryDashboard => 'Gösterge Panelleri';
	@override String get categoryIntegration => 'Entegrasyonlar';
	@override String get categoryOther => 'Diğer Uzantılar';
	@override String get searchHint => 'Uzantılarda ara';
	@override String get applying => 'Uzantı değişiklikleri uygulanıyor, bu biraz zaman alabilir…';
	@override String get noMatches => 'Aramanızla eşleşen uzantı yok';
	@override String get installFromFile => 'Dosyadan yükle…';
	@override String installVersion({required Object version}) => 'Sürüm ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Ekran görüntüsü ${n} / ${count}';
	@override String get aboutSection => 'Bu uzantı hakkında';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Önceki ekran görüntüsü';
	@override String get nextScreenshot => 'Sonraki ekran görüntüsü';
	@override String get screenshotUnavailable => 'Ekran görüntüsü yok';
	@override String get canReach => 'Bu uzantı şunlara erişebilir';
	@override String canHoldConnection({required Object host}) => '${host}, canlı bir bağlantı üzerinden';
	@override String get canHoldLocalConnection => 'Yerel ağınızdaki cihazlar, canlı bir bağlantı üzerinden';
	@override String canHearProgram({required Object program}) => 'Yerel ağınızdaki ${program}, gönderdiklerini dinlemek için';
	@override String canSendProgram({required Object program}) => 'Yerel ağınızdaki ${program}, ona mesaj göndermek için';
	@override String canHearAndSendProgram({required Object program}) => 'Yerel ağınızdaki ${program}, gönderdiklerini dinlemek ve ona mesaj göndermek için';
	@override String get canUseLocation => 'Konumunuz';
	@override String get canReadRadio => 'Telsiziniz, anten switch\'leriniz ve rotorlarınız, ayarlarını okumak için';
	@override String get canControlRadio => 'Telsiziniz, anten switch\'leriniz ve rotorlarınız, onları kontrol etmek ve gönderim yapmak için — frekans ayarı, güç, CW, ses hafızaları, PTT, antenler ve yönler';
	@override String get canCommandRadioRaw => 'Telsiziniz, ona kendi protokolünde herhangi bir komut göndermek için — gönderim yapanlar veya ayarlarını değiştirenler dahil';
	@override String get canReadCluster => 'DX cluster, sizin adınızla giriş yapılarak, gönderdiklerini okumak için';
	@override String get canSpotCluster => 'DX cluster, sizin adınızla giriş yapılarak, adınıza spot göndermek için';
	@override String get canCommandCluster => 'DX cluster, sizin adınızla giriş yapılarak, adınıza herhangi bir komut göndermek için';
	@override String get canSetUserAgent => 'Sunuculara kendini kendi adıyla tanıtma';
	@override String get canChangeSettings => 'Ayarlarınız, herhangi birini komutlarıyla veya kendi başına değiştirmek için; komutlarıyla geliştirici modunu ve deneyleri de';
	@override String get canControlLayouts => 'Düzenleriniz, aralarında geçiş yapmak, bir paneli öne getirmek ve kendi düzenlerini eklemek için';
	@override String get canControlTheme => 'Uygulamanın renkleri, çalıştığı sürece bir görünümde, düzende veya panelde sizinkilerin yerine kendi renklerini kullanmak için';
	@override String get canDownloadAnyUrl => 'Herhangi bir web adresinden, örneğin sizin verdiğiniz bir adresten, veri dosyaları';
	@override String get canChangeDraft => 'Logladığınız temas, siz yazarken çağrı dahil herhangi bir alanını değiştirmek için';
	@override String get canCapture => 'Yakalanan QSO\'larınız, diğer programların logladığı temasları eklemek ve o programlar gibi değiştirip silmek için; eklenen temaslar onları alan operasyona katılır';
	@override String get noCapabilities => 'Uygulama dışında hiçbir şey istemiyor.';
	@override String get sandboxNote => 'Uzantılar korumalı alanda çalışır: dosyalarınıza erişemez ve burada listelenenler dışında ağa çıkamaz.';
	@override String get installAction => 'Yükle';
	@override String get updateAction => 'Güncelle';
	@override String get installFailed => 'Bu uzantı yüklenemedi';
	@override String get uninstallAction => 'Kaldır';
	@override String uninstallTitle({required Object name}) => '${name} kaldırılsın mı?';
	@override String get uninstallBody => 'Bu uzantı ve ayarları kaldırılacak. Loglarınıza dokunulmayacak.';
	@override String installedMessage({required Object name}) => '${name} yüklendi';
	@override String get installDownloading => 'İndiriliyor…';
	@override String get installWaiting => 'Yükleme bekleniyor…';
	@override String get installInstalling => 'Yükleniyor…';
	@override String get installAwaitingApproval => 'Onayınız bekleniyor…';
	@override String installAlreadyRunning({required Object name}) => '${name} zaten yükleniyor.';
	@override String updatedTo({required Object version}) => '${version} sürümüne güncellendi';
	@override String installIncomplete({required Object name}) => '${name} yüklemesi tamamlanmadı. Yeniden yüklenmesi gerekebilir.';
	@override String uninstallFailed({required Object name}) => '${name} kaldırılamadı';
	@override String installedFrom({required Object source}) => '${source} kaynağından indirildi';
	@override String secretsTitle({required Object name}) => '${name} için kayıtlı giriş bilgileri';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => '${name} uzantısını ${source} kaynağından yüklüyorsunuz, ancak sizdeki sürüm ${installedSource} kaynağından geldi. O sürüm için kaydettiğiniz giriş bilgilerine ve şifrelere erişmesine izin vermek istiyor musunuz?';
	@override String get secretsAllow => 'İzin Ver';
	@override String get secretsRemove => 'Bunları kaldır';
	@override String get sourceHam2k => 'Ham2K kataloğu';
	@override String get sourceFile => 'bir dosya';
	@override String secretsNotRemoved({required Object name}) => '${name} için kayıtlı giriş bilgilerinin tümü kaldırılamadı, bu yüzden yüklenmedi. Sizdeki sürüm değişmedi.';
	@override String secretsNotCarried({required Object name}) => 'Kayıtlı giriş bilgilerinin tümü ${name} uzantısına kopyalanamadı, bu yüzden yüklenmedi. Yerini alacağı uzantı değişmedi.';
	@override String installSourceUnknown({required Object name}) => 'Yüklü ${name} uzantısının nereden geldiği anlaşılamadı, bu yüzden güncellenmedi.';
	@override String downloadFailed({required Object source, required Object status}) => '${source}, bu uzantı için ${status} döndürdü.';
	@override String get downloadTooLarge => 'Bu indirme bir uzantı olamayacak kadar büyük.';
	@override String get downloadNotSecure => 'Bu indirme güvenli olmayan bir adrese yönlendirildi.';
	@override String get catalogLoading => 'Katalog yükleniyor…';
	@override String get catalogUnreachable => 'Kataloğa ulaşılamıyor';
	@override String get builtIn => 'Dahili';
	@override String get updateAvailableBadge => 'Güncelleme mevcut';
	@override String get updatesAvailableTitle => 'Uzantı güncellemeleri';
	@override String updateAvailableFor({required Object name}) => '${name} için bir güncelleme mevcut.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} ve ${count} uzantı daha güncellenmeli.';
	@override String updatesAvailableFor({required Object names}) => '${names} güncellenmeli.';
	@override String get pendingUpdatesSection => 'Bekleyen Güncellemeler';
	@override String get updateAllAction => 'Tümünü güncelle';
	@override String get updatesUnderWay => 'Bu güncellemeler zaten sürüyor.';
	@override String get updatesNothingLeft => 'Uzantılarınız güncel.';
	@override String get updatesNoticeAction => 'Daha fazla bilgi';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} uzantı güncellensin mi?',
		other: '${count} uzantı güncellensin mi?',
	);
	@override String get upgradeDoneTitle => 'Uzantılarınız hazır';
	@override String get upgradeDoneBody => 'Artık Ham2K uzantı kataloğundan geliyorlar, böylece uygulamanın yeni bir sürümünü beklemeden güncellenebilirler.';
	@override String upgradeDoneUnserved({required Object names}) => 'Yükseltilmedi: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Çalıştırılamadı: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Hâlâ yüklüler ve Ayarlar › Uzantılar bölümünde işaretliler — orada güncellemek onları geri getirir.';
	@override String get upgradeDoneUnservedHint => 'Katalogda bunların doğrudan bir karşılığı yok; kullandıklarınızı kapsayan uzantılar için oraya bakın.';
	@override String get retiredQp => 'QSO Partileri';
	@override String get retiredStateparks => 'Eyalet Parkları Etkinlikleri';
	@override String upgradeDoneMissing({required Object count}) => 'Uzantılarınızdan ${count} tanesi henüz gelmedi. Uzantı kataloğuna bir sonraki erişimde indirilecekler.';
	@override String get runtimeDeadBody => 'Uzantılarınız başlatılamadı. Uygulamayı yeniden başlatmak onları geri getirmeli.';
	@override String get refusedTitle => 'Bazı uzantılar çalıştırılamadı';
	@override String get upgradeBusyTitle => 'Kurulum sürüyor';
	@override String get upgradeRuntimeDeadTitle => 'Uzantılarınız çalışmıyor';
	@override String get restoreTitle => 'Bazı uzantılarınız eksik';
	@override String get restoreBody => 'Yüklediğiniz bu uzantılar bu cihazda yok. Onları Ham2K uzantı kataloğundan yeniden indirebiliriz:';
	@override String get restoreFromFile => 'Bir dosyadan yüklendi. Bunları dosyalarından yeniden yükleyin ya da unutun:';
	@override String get restoreOtherCatalog => 'Farklı bir uzantı kataloğundan yüklendi, bu yüzden burada kullanılamıyor:';
	@override String get restoreForget => 'Unut';
	@override String get restoreInstall => 'Yükle';
	@override String get restoreLater => 'Sonra';
	@override String get restoreInstalling => 'Uzantılarınız yükleniyor…';
	@override String get restoreDoneTitle => 'Uzantılarınız geri geldi';
	@override String restoreDoneBody({required Object names}) => 'Yeniden yüklendi: ${names}.';
	@override String get restorePartialTitle => 'Bazı uzantılar yüklenemedi';
	@override String restoreFailed({required Object names}) => 'Yüklenemedi: ${names}. Uygulamayı bir sonraki açışınızda yeniden önereceğiz.';
	@override String get restoreBusyBody => 'Uygulama uzantılarınızı hâlâ kuruyor. Bunları uygulamayı bir sonraki açışınızda yeniden önereceğiz.';
	@override String get restoreRuntimeDeadBody => 'Onları yeniden yükledik, ancak uzantılarınız başlatılamadı. Uygulamayı yeniden başlatmak onları geri getirmeli.';
	@override String revokedTitle({required Object name}) => '${name} geri çekildi';
	@override String get revokedBody => 'Katalog bu sürümü geri çekti, bu yüzden devre dışı bırakıldı.';
	@override String forceDisabledTitle({required Object name}) => '${name} devre dışı bırakıldı';
	@override String get forceDisabledBody => 'Ham2K bu uzantıyı şimdilik devre dışı bıraktı.';
	@override String replacedTitle({required Object name}) => '${name} başka bir uzantıyla değiştirildi';
	@override String replacedBody({required Object replacement}) => 'Yerini ${replacement} aldı. Uzantılar bölümünden geçiş yapabilirsiniz.';
	@override String replacedBy({required Object name}) => 'Yerini ${name} aldı';
	@override String replacedByInstalled({required Object name}) => 'Yerini zaten sahip olduğunuz ${name} aldı';
	@override String get replaceAction => 'Değiştir';
	@override String replaceInstalledBody({required Object replacement}) => 'Ayarları, zaten sahip olduğunuz ${replacement} uzantısına taşınır. Loglarınıza dokunulmayacak.';
	@override String get downloadHashMismatch => 'Bu indirme, kataloğun tanımladığı uzantı değil.';
	@override String catalogVersionUnknown({required Object key, required Object version}) => 'Katalogda ${key} için ${version} sürümü yok.';
	@override String get catalogLinkUnknown => 'Bu katalog bağlantısı bir uzantı sürümü belirtmiyor.';
	@override String catalogNoRelease({required Object key}) => 'Katalogda o kanalda ${key} için bir sürüm yok.';
	@override String get installFromLink => 'Bağlantıdan yükle';
	@override String get unstableReleaseWarning => 'Bu, yayıncısının henüz bitmiş saymadığı kararsız bir sürüm. Hatalı davranabilir ve kararsız güncellemeler almaya devam eder.';
	@override String get assistantWarning => 'Bu bir asistan: çalışırken yaptığınız her şeyi izler ve siz istemeden buna göre harekete geçer. Asistanlar uygulamanın ayarlarına doğrudan erişir, düzenlerinizi kontrol edebilir ve bir operasyon sırasında sözünüzü kesebilir. Yalnızca gerçekten güvendiğiniz bir kaynaktan yükleyin.';
	@override String get bleedingReleaseWarning => 'Bu deneysel bir sürüm: bozulabilecek veya ayarlarını kaybedebilecek, geliştirme aşamasındaki bir çalışma. Deneysel güncellemeler almaya devam eder.';
	@override String get channelUnstable => 'Kararsız';
	@override String get channelBleeding => 'Deneysel';
	@override String get followsUnstable => 'Kararsız ve kararlı sürümleri alır';
	@override String get followsBleeding => 'Deneysel, kararsız ve kararlı sürümleri alır';
	@override String get followStableAction => 'Yalnızca kararlı sürümleri takip et';
	@override String get revokedBadge => 'Geri çekildi';
	@override String get forceDisabledBadge => 'Ham2K tarafından devre dışı';
	@override String get refusedBadge => 'Yüklenemedi';
	@override String get downloadNotHttps => 'Bu indirme güvenli bir bağlantı üzerinden yapılmıyor.';
	@override String downloadUnreachable({required Object source}) => 'Bu uzantı için ${source} kaynağına ulaşılamadı.';
	@override String get detailsAction => 'Ayrıntılar';
	@override String get installedFromFile => 'Bir dosyadan yüklendi';
	@override String get detailsWhatItDoes => 'Şunlar için destek sağlar';
	@override String get installedPreloaded => 'Önceden yüklü';
	@override String get hookAccount => 'Hesap girişi';
	@override String get hookCallNotes => 'Çağrı işareti notları';
	@override String get hookDataFile => 'Çevrimdışı veri';
	@override String get hookExport => 'Dışa aktarma';
	@override String get hookLookup => 'Çağrı işareti sorguları';
	@override String get hookScoring => 'Puanlama';
	@override String get hookSpots => 'Spotlar';
	@override String hookHunting({required Object program}) => '${program} avlama';
	@override String hookActivating({required Object program}) => '${program} aktivasyonu';
	@override String get suggestedSection => 'Önerilen';
	@override String moreAvailableSection({required Object count}) => 'Daha fazlası mevcut (${count})';
}

// Path: home
class _Translations$home$tr extends Translations$home$en {
	_Translations$home$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Yeni operasyon';
	@override String get stationCallsign => 'İstasyon çağrı işareti';
	@override String get titleOptional => 'Başlık (isteğe bağlı)';
	@override String get emptyList => 'Henüz operasyon yok. Loglamaya başlamak için bir tane oluşturun.';
	@override String get quickLookup => 'Hızlı Sorgu';
	@override late final _Translations$home$nav$tr nav = _Translations$home$nav$tr._(_root);
	@override late final _Translations$home$panels$tr panels = _Translations$home$panels$tr._(_root);
	@override String get toggleNav => 'Gezinme etiketlerini göster veya gizle';
	@override late final _Translations$home$logs$tr logs = _Translations$home$logs$tr._(_root);
}

// Path: chase
class _Translations$chase$tr extends Translations$chase$en {
	_Translations$chase$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'avlıyor';
	@override String goalsTwo({required Object first, required Object second}) => '${first} ve ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} ve daha fazlası';
	@override late final _Translations$chase$station$tr station = _Translations$chase$station$tr._(_root);
	@override late final _Translations$chase$periodInline$tr periodInline = _Translations$chase$periodInline$tr._(_root);
	@override late final _Translations$chase$periodStats$tr periodStats = _Translations$chase$periodStats$tr._(_root);
	@override late final _Translations$chase$period$tr period = _Translations$chase$period$tr._(_root);
	@override late final _Translations$chase$goals$tr goals = _Translations$chase$goals$tr._(_root);
	@override late final _Translations$chase$panels$tr panels = _Translations$chase$panels$tr._(_root);
	@override late final _Translations$chase$claims$tr claims = _Translations$chase$claims$tr._(_root);
	@override late final _Translations$chase$notice$tr notice = _Translations$chase$notice$tr._(_root);
	@override late final _Translations$chase$alerts$tr alerts = _Translations$chase$alerts$tr._(_root);
	@override String get checklists => 'Avlama İlerlemesi';
	@override late final _Translations$chase$imports$tr imports = _Translations$chase$imports$tr._(_root);
}

// Path: dialogs
class _Translations$dialogs$tr extends Translations$dialogs$en {
	_Translations$dialogs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Operasyon detayları';
	@override String get activities => 'Aktiviteler';
	@override String get stationCallsign => 'İstasyon Çağrı İşareti';
	@override String get advanced => 'Gelişmiş';
	@override String get operatingPosition => 'Çalışma Pozisyonu (çok istasyonlu)';
	@override String get stationOwnerCall => 'İstasyon Sahibinin Çağrı İşareti';
	@override String get assistance => 'Yardımlı çalışma';
	@override String get assistanceDescription => 'Spot hizmetlerini ve diğer bilgi kaynaklarını kullan';
	@override String get selfSpotting => 'Kendini spotlama';
	@override String get selfSpottingDescription => 'Kendi frekans bilginizi bildiren özelliklere izin ver';
	@override String disabledByRules({required Object rules}) => '${rules} kurallarına uymak için devre dışı';
	@override late final _Translations$dialogs$lookupDespiteAssistance$tr lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$tr._(_root);
	@override String get notes => 'Notlar';
	@override String get deleteOperationTitle => 'Operasyonu Sil';
	@override String get purgeTestsTitle => 'Test Operasyonlarını Temizle';
	@override String get purgeTestsBody => 'Bu işlem, bu Test Operasyonlarını ve QSO\'larını kalıcı olarak siler. Geri alınamaz.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Ayrıca hiçbir operasyona ait olmayan ${count} test teması.',
		other: 'Ayrıca hiçbir operasyona ait olmayan ${count} test teması.',
	);
	@override String get purgeTestsAction => 'Temizle';
	@override String get syncAllTitle => 'Bu cihazın logu değiştirilsin mi?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL, bu cihazdaki QSO\'ları (${qsos}) yedekleyip temizler, ardından hesabın logunu sunucudan yeniden indirir. Yedek bu cihazın veritabanında kalır.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO henüz senkronize edilmedi — sunucu onu hiç almadı ve GERİ GELMEYECEK.',
		other: '${n} QSO henüz senkronize edilmedi — sunucu onları hiç almadı ve GERİ GELMEYECEKLER.',
	);
	@override String get syncAllAction => 'Sil ve Yeniden Senkronize Et';
	@override String get receivedPurgesTitle => 'Başka Yerde Kaldırılan Test Operasyonları';
	@override String get receivedPurgesBody => 'Bunlar başka bir cihazda Test Operasyonu olarak silindi. Burada da kaldırılsın mı? Bu işlem onları ve QSO\'larını kalıcı olarak siler ve geri alınamaz.';
	@override String get receivedPurgesAction => 'Kaldır';
	@override late final _Translations$dialogs$callChange$tr callChange = _Translations$dialogs$callChange$tr._(_root);
}

// Path: operation
class _Translations$operation$tr extends Translations$operation$en {
	_Translations$operation$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Bu operasyon silinmiş. Loglamak veya değişiklik yapmak için silmeyi geri alın.';
	@override late final _Translations$operation$tabs$tr tabs = _Translations$operation$tabs$tr._(_root);
	@override late final _Translations$operation$positions$tr positions = _Translations$operation$positions$tr._(_root);
	@override String get deleteOperation => 'Operasyonu sil';
	@override String get loggingControlsStale => 'Aktivite alanları güncel olmayabilir — yenilemek için operasyonu yeniden açın';
	@override String get scoringQsos => 'QSO\'lar puanlanıyor';
	@override String get vfoKeysNoFrequency => 'Ayar yapılacak frekans yok — bir frekans yazın veya bir telsiz bağlayın';
	@override String get spotKeysNoneUp => 'Bantta yukarıda başka spot yok';
	@override String get spotKeysNoneDown => 'Bantta aşağıda başka spot yok';
	@override String get spotKeysNoMultUp => 'Bantta yukarıda başka yeni çarpan yok';
	@override String get spotKeysNoMultDown => 'Bantta aşağıda başka yeni çarpan yok';
	@override String get spotKeysWrappedUp => 'Başa dönülüp bandın altına geçildi';
	@override String get spotKeysWrappedDown => 'Başa dönülüp bandın üstüne geçildi';
	@override String get generalOperation => 'Genel Operasyon';
	@override late final _Translations$operation$lifecycle$tr lifecycle = _Translations$operation$lifecycle$tr._(_root);
	@override String titleFor({required Object value}) => '${value} için';
	@override String titleAt({required Object value}) => '${value} konumunda';
	@override String segmentNow({required Object description}) => 'Şimdi ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$tr menu = _Translations$operation$menu$tr._(_root);
	@override late final _Translations$operation$layout$tr layout = _Translations$operation$layout$tr._(_root);
	@override late final _Translations$operation$export$tr export = _Translations$operation$export$tr._(_root);
	@override late final _Translations$operation$spots$tr spots = _Translations$operation$spots$tr._(_root);
	@override late final _Translations$operation$import$tr import = _Translations$operation$import$tr._(_root);
}

// Path: map
class _Translations$map$tr extends Translations$map$en {
	_Translations$map$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$tr outlineIssue = _Translations$map$outlineIssue$tr._(_root);
	@override String get outlinesDisclaimer => 'Sınır çizgileri yalnızca referans amaçlıdır. Kendi araştırmanızı yapın!';
	@override String outlinesCredit({required Object sources}) => 'Sınır çizgileri: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'İdari sınırlar: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Tesisler: ${sources}';
	@override String get fullCredits => 'Tüm veri kaynakları';
	@override String get fewerCredits => 'Daha az kaynak';
	@override String get emptyState => 'Henüz QSO konumu yok.\nGrid karesi, eyalet veya ülke bilgisi olan QSO\'lar burada görünür.';
	@override String get unavailable => 'Harita şu anda kullanılamıyor.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mil';
	@override String get flat => 'Düz';
	@override String get globe => 'Küre';
	@override String get zoomIn => 'Yakınlaştır';
	@override String get zoomOut => 'Uzaklaştır';
	@override String get resetNorth => 'Kuzeyi yukarı al';
	@override late final _Translations$map$postcard$tr postcard = _Translations$map$postcard$tr._(_root);
}

// Path: mapsView
class _Translations$mapsView$tr extends Translations$mapsView$en {
	_Translations$mapsView$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Haritalar';
	@override String get searchHint => 'Park, zirve ve daha fazlasını arayın';
	@override String get activities => 'Aktiviteler';
	@override String get layers => 'Katmanlar';
	@override String get baseMap => 'Temel harita';
	@override String get satellite => 'Uydu (Esri)';
	@override String get facilities => 'Park tesisleri';
	@override String get boundaries => 'İdari sınırlar';
	@override String get currentLocation => 'Mevcut konum';
	@override String noMatches({required Object text}) => '“${text}” ile eşleşen bir şey yok';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${where} konumunda ${count} referans',
		other: '${where} konumunda ${count} referans',
	);
	@override String get startOperation => 'Bu referanslarla bir operasyon başlat';
}

// Path: activitiesView
class _Translations$activitiesView$tr extends Translations$activitiesView$en {
	_Translations$activitiesView$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aktiviteler';
	@override String get activitiesCountZero => 'Seçili Aktivite Yok';
	@override String get activitiesCountOne => '1 Aktivite';
	@override String activitiesCountOther({required Object count}) => '${count} Aktivite';
	@override String get empty => 'Henüz aktivite yok — eklemek için aşağıdaki Öneriler ve Arama\'yı kullanın';
	@override String get removeActivity => 'Kaldır';
	@override String openReferenceLink({required Object name}) => '${name} bağlantısını aç';
	@override String get editActivity => 'Aktiviteyi düzenle';
	@override String get chooseLocation => 'Hangi konumunda bulunduğunuzu seçin';
	@override String changeLocation({required Object location}) => '${location} içinde. Konumu değiştir';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${location} (${count} konumdan)',
		other: '${location} (${count} konumdan)',
	);
	@override String get manageExtensions => 'Uzantıları Yönet';
	@override String get manage => 'Yönet';
	@override String activitiesTitle1({required Object first}) => 'Aktivite Türleri: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Aktivite Türleri: ${first} ve ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Aktivite Türleri: ${first}, ${second} ve ${more} daha';
	@override String get reference => 'Referans';
	@override String get invalidReference => 'Geçersiz';
	@override String get duplicateReference => 'Zaten eklendi';
	@override late final _Translations$activitiesView$gpsOrReference$tr gpsOrReference = _Translations$activitiesView$gpsOrReference$tr._(_root);
	@override String get searchHint => 'Ad, referans veya başka bir şeyle arayın…';
	@override String get noSuggestions => 'Eşleşme yok';
	@override String get noSuggestionsHint => 'Yukarıda referans adı veya numarasıyla arayın';
	@override String get noSuggestionsExample => '(örneğin \'trail\' veya \'4556\')';
	@override String get allOptions => 'Aktivite Türleri';
	@override String get determiningLocation => 'Mevcut konum belirleniyor…\nYakındaki referansları bulmak için GPS konumu bekleniyor';
	@override String get locationUnavailableTitle => 'Konum verisi mevcut değil';
	@override String get locationDeniedTitle => 'Konum izni reddedildi';
	@override String get locationBlockedTitle => 'Konum izni engellendi';
	@override String get noNearbyReason => 'Yakındaki referanslar belirlenemiyor';
	@override String locationManualHint({required Object icon}) => 'Konumunuzu elle girmek için ${icon} simgesine dokunun\nveya referansları adıyla arayın';
	@override String get locationGrantAction => 'Konum erişimine izin ver';
	@override String get locationSettingsAction => 'Ayarları Aç';
	@override String get locationSettingsUnavailable => 'Sistem ayarlarınızdan konum erişimine izin verin';
	@override String get locationGrantRefused => 'Hâlâ konum yok — sistem yine izin vermedi';
	@override String get searchUnavailableTitle => 'Aktivite araması kullanılamıyor';
	@override String get searchUnavailableReason => 'Bir aktivite uzantısı aramayı yanıtlayamadı. Birazdan tekrar deneyin.';
	@override String get emptySheet => 'Eklemek için aşağıdaki öneriler ve aramayı kullanın';
	@override String get exports => 'Dışa Aktarımlar';
	@override String get exportLogs => 'Logları Dışa Aktar';
	@override String get tools => 'Araçlar';
	@override String get toolsTitle => 'Operasyon Araçları';
	@override String get operationDetails => 'Operasyon Detayları';
	@override String get share => 'Paylaş';
	@override String get shareOperation => 'Operasyonu Paylaş…';
	@override String get sharingOperation => 'Paylaşılıyor…';
	@override String get sharedOperation => 'Paylaşılan Operasyon';
	@override String get operatorTitle => 'Operatör';
	@override String get joinCode => 'Katılım Kodu';
	@override String get joinCodeHint => 'Başkaları bu kodla bu operasyona katılabilir';
	@override String get joinCodeNotSynced => 'Henüz senkronize edilmedi';
	@override String get joinCodeWaiting => 'Kod, bu cihaz senkronize olduğunda gelir.';
	@override String get newJoinCode => 'Yeni Kod';
	@override String get copyJoinCode => 'Kodu kopyala';
	@override String get copiedJoinCode => 'Katılım kodu kopyalandı';
	@override String get sharingAutoAdmit => 'Tüm yeni istekleri “izleyici” olarak kabul et';
	@override String get sharingAutoAdmitOn => 'Katılım koduna sahip herkes, sorulmadan “izleyici” olarak ekleniyor';
	@override String get sharingAutoAdmitOff => 'Her üyenin elle onaylanması gerekiyor';
	@override String get shareFailed => 'Bu operasyon paylaşılamadı';
	@override String get sharingRequests => 'İstekler';
	@override String get sharingMembers => 'Üyeler';
	@override String get sharingRemoved => 'Kaldırılanlar';
	@override String sharingDevice({required Object id}) => 'Cihaz #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Cihaz #${id} - ${name}';
	@override String get sharingViewer => 'İzleyici';
	@override String get sharingLogger => 'Loglayıcı';
	@override String get sharingEditor => 'Düzenleyici';
	@override String get sharingManager => 'Yönetici';
	@override String get sharingDecline => 'Reddet';
	@override String get sharingRemove => 'Kaldır';
	@override String get sharingLetBackIn => 'Yeniden kabul et';
	@override String get sharingRefusedTitle => 'Üye değiştirilmedi';
	@override String get sharingRefusedText => 'Bu üyeyle ilgili başka bir karar daha önce verildi.';
	@override String get archive => 'Arşivle';
	@override String get deleteOperation => 'Operasyonu Sil';
	@override String get undeleteOperation => 'Operasyonu Geri Al';
	@override String get alreadySelected => 'Zaten seçili';
	@override String get selected => 'Seçili';
	@override String pickPosition({required Object index, required Object count}) => '${index} / ${count}';
	@override String get previousPick => 'Önceki eşleşme';
	@override String get nextPick => 'Sonraki eşleşme';
	@override String get retiredReference => 'Kullanımdan kalktı';
	@override String enableExtension({required Object name}) => '${name} uzantısını etkinleştir';
	@override String get enableExtensionHint => 'Bu uzantı aramanızla eşleşiyor, ancak şu anda etkin değil';
	@override String get enableExtensionForRefHint => 'Bu uzantı bu operasyonun referanslarından birini işliyor, ancak şu anda etkin değil';
	@override String extensionNotRunning({required Object name}) => '${name} çalışmıyor';
	@override String get extensionNotRunningHint => 'Bu uzantı devre dışı bırakıldı, daha fazla bilgi için Uzantı Ayarları\'nı açın';
	@override String installExtension({required Object name}) => '${name} uzantısını yükle';
	@override String get installExtensionHint => 'Bu uzantı aramanızla eşleşiyor, ancak yüklü değil';
	@override String get onlyCatalogMatches => 'Eşleşme yok\nKatalogdaki bazı uzantılarda sonuç olabilir.\nOnları aşağıdaki Aktivite Türleri\'nden yükleyin.';
	@override String get setupUnavailable => 'Bu aktivitenin kurulumu yüklenemedi — Yönet\'ten tekrar deneyin';
	@override String get controlsUnavailableTitle => 'Aktivite kontrolleri kullanılamıyor';
	@override String get controlsUnavailableReason => 'Referanslarınız güvende, ancak şu anda düzenlenemiyorlar.';
	@override String get controlsUnavailableRetry => 'Tekrar dene';
	@override String get onlyDisabledMatches => 'Eşleşme yok\nMevcut bazı uzantılarda sonuç olabilir.\nOnları aşağıdaki Aktivite Türleri\'nden etkinleştirin.';
	@override String get onlyNotRunningMatches => 'Eşleşme yok\nSonuç verebilecek bazı uzantılar çalışmıyor.\nAşağıdaki Aktivite Türleri\'ne bakın.';
	@override String get mapToggle => 'Harita';
	@override String get searchToggle => 'Ara';
	@override String get addToOperation => 'Operasyona Ekle';
	@override String get addToOperationShort => 'Op.\'a Ekle';
	@override String get mapEmptyState => 'Haritada gösterilecek sonuç yok';
	@override String get mapEmptyStateHint => 'Listeye geri dönün veya başka bir şey arayın';
	@override String get integrations => 'Entegrasyonlar';
}

// Path: loggingControls
class _Translations$loggingControls$tr extends Translations$loggingControls$en {
	_Translations$loggingControls$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Zaman (UTC)';
	@override String get timeInvalid => 'Geçerli bir saat değil: 0802 veya 08:02 gibi yazın';
	@override String get dateInvalid => 'Geçerli bir tarih değil: 2026-12-12 veya 20261212 gibi yazın';
	@override String get date => 'Tarih';
	@override String get now => 'Şimdi';
	@override String get manualTimeSettings => 'Manuel Zaman';
	@override String get manualTimeIncrement => 'QSO başına artış';
	@override String get manualTimeIncrementNone => 'Yok';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} dakika',
		other: '${count} dakika',
	);
	@override String get frequency => 'Frekans';
	@override String get mode => 'Mod';
	@override String get theirCall => 'Onların çağrısı';
	@override String get noteField => 'Not';
	@override String get todoField => 'Yapılacak';
	@override String get sent => 'Gönderildi';
	@override String get rcvd => 'Alındı';
	@override String get more => 'Diğer';
	@override String get revert => 'Geri Al';
	@override String get undoDelete => 'Silmeyi geri al';
	@override String get restore => 'Geri getir';
	@override String get wipe => 'Sil';
	@override String get undo => 'Geri Al';
	@override String get pendingDeleteTapWarning => 'Bu QSO\'yu silmek için çöp kutusuna bir kez daha dokunun';
	@override String get pendingDeleteClickWarning => 'Bu QSO\'yu silmek için çöp kutusuna bir kez daha tıklayın';
	@override String get deletedQsoWarning => 'Silinen QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Bu ${kind} öğesini silmek için çöp kutusuna bir kez daha dokunun';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Bu ${kind} öğesini silmek için çöp kutusuna bir kez daha tıklayın';
	@override String deletedEventWarning({required Object kind}) => 'Silinen ${kind}';
	@override String get timeControl => 'Zaman';
	@override String get radioControl => 'Telsiz';
	@override String get powerControl => 'Güç';
	@override String get notesControl => 'Notlar';
	@override String get operatorControl => 'Operatör';
	@override String get operatorField => 'Operatör';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} çağrı',
		other: '${count} çağrı',
	);
	@override String get editStationCalls => 'Listeyi düzenle';
	@override String get stationCallsTitle => 'İstasyon Çağrı İşaretleri';
	@override String get stationCallsHint => 'Buraya eklenen çağrılar bir sonraki temastan itibaren geçerli olur. Buradan kaldırılan bir çağrı, altında zaten loglanmış temasları korur.';
	@override String get stationCallsAdd => 'Bir çağrı işareti ekleyin';
	@override String get stationCallsAddButton => 'Ekle';
	@override String stationCallsRemove({required Object call}) => '${call} çağrısını kaldır';
	@override String stationSaveFailed({required Object error}) => 'Operatör veya istasyon çağrıları değiştirilemedi: ${error}';
	@override String get power => 'Güç';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Loglama Kontrolleri';
	@override String get spottingControl => 'Spotlama';
	@override String get spottingSelfControl => 'Kendini spotlama';
	@override String spotSelfAt({required Object freq}) => '${freq} frekansında kendini spotla';
	@override String spotOtherAt({required Object call, required Object freq}) => '${call} istasyonunu ${freq} frekansında spotla';
	@override String spotTooLate({required Object call}) => '${call} istasyonunu spotlamak için çok geç';
	@override String get spotNoFreq => 'Spotlamak için önce bir frekans ayarlayın';
	@override String get selfSpotDisabled => 'Kendini spotlama devre dışı';
	@override String get spotComment => 'Yorum';
	@override String get spottingAutoControl => 'Otomatik yeniden spotlama';
	@override String spotAutoEvery({required Object minutes}) => 'Her ${minutes} dakikada bir yeniden spotla';
	@override String spotAutoNext({required Object time}) => '${time} sonra otomatik. Durdurulsun mu?';
	@override String spotAutoInMinutes({required Object minutes}) => '${minutes}dk sonra otomatik';
	@override String spotAutoInSeconds({required Object seconds}) => '${seconds}sn sonra otomatik';
	@override String spotAutoInCount({required Object seconds}) => '${seconds} sonra otomatik';
	@override String get spotAutoNotStarted => 'Otomatik yeniden spotlama başlatılmadı: spot gönderilemedi';
	@override String get spotAutoMoved => 'Otomatik yeniden spotlama başlatılmadı: spotlama sırasında frekans değişti';
	@override String get spotAutoStopped => 'Otomatik yeniden spotlama durduruldu';
	@override String get spotAutoLeftFreq => 'Otomatik yeniden spotlama durduruldu: frekans değişti';
	@override String get spotAutoNoFreq => 'Otomatik yeniden spotlama durduruldu: telsiz frekans bildirmiyor';
	@override String get spotBusy => 'Başka bir spot hâlâ gönderiliyor';
	@override String get bandOrFreqRequired => 'Loglamadan önce bir frekans veya bant ayarlayın';
	@override String get modeRequired => 'Loglamadan önce bir mod seçin';
	@override String get localSpotNeedsFrequency => 'Yerel spot için frekans gerekli';
	@override String get localSpotNeedsLiveTime => 'Yerel spotlar yalnızca canlı zamanda yapılır';
	@override String get localSpotsOff => 'Yerel spotlar Ayarlar › Spotlama bölümünde kapalı';
	@override String incompleteExchange({required Object fields}) => '${fields} alanlarını doldurun veya alamadığınız yere ? koyun';
	@override String incompleteExchangeShift({required Object fields}) => '${fields} alanlarını doldurun veya alamadığınız yere ? koyun. Shift+Enter olduğu gibi loglar';
	@override String get missingBand => 'Bant Yok';
	@override String get missingMode => 'Mod Yok';
	@override String saveFailed({required Object error}) => 'Kaydedilemedi: ${error}';
	@override String deleteFailed({required Object error}) => 'Silinemedi: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} loglanmadı. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} loglanmadı';
	@override String get slideNoCall => 'Spot loglanmadı: çağrı işareti yok';
	@override String get slideEditOpen => 'Düzenleme için açık bir temas var';
	@override String get slideEntryInProgress => 'Loglama panelinde devam eden bir giriş var';
	@override late final _Translations$loggingControls$info$tr info = _Translations$loggingControls$info$tr._(_root);
}

// Path: formChrome
class _Translations$formChrome$tr extends Translations$formChrome$en {
	_Translations$formChrome$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(başlıksız)';
	@override String get showMore => 'Daha fazla göster';
	@override String get showAll => 'Tümünü göster';
	@override String get showFewer => 'Daha az göster';
	@override String get defaults => 'Varsayılanlar';
	@override String get search => 'Ara';
	@override String get clear => 'Temizle';
	@override String get openPage => 'Sayfayı aç';
	@override String get connected => 'Bağlı';
	@override String get notConnected => 'Bağlı Değil';
	@override String get manage => 'Yönet';
	@override String get connect => 'Bağlan';
	@override String get formTitle => 'Form';
	@override String addItem({required Object label}) => '${label} ekle';
	@override String editItem({required Object label}) => '${label} düzenle';
	@override String multiselectStatus({required Object total, required Object shown, required Object selected}) => '${total} öğeden ${shown} tanesi gösteriliyor (${selected} seçili)';
	@override String validationError({required Object error}) => 'Doğrulama hatası: ${error}';
	@override String transformationError({required Object error}) => 'Dönüştürme hatası: ${error}';
	@override String get notANumber => 'Sayı değil';
	@override String actionError({required Object error}) => 'Hata: ${error}';
	@override String get removeItem => 'Sil';
	@override String deleteItemTitle({required Object name}) => '${name} silinsin mi?';
	@override String get storageUnavailable => 'Giriş bilgileri kullanılamıyor';
	@override String get notSaved => 'Kaydedilmedi: bu değişiklik saklanamadı';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$tr extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSO\'yu Düzenle';
	@override String get operatorCall => 'Operatör';
	@override String get position => 'Pozisyon';
	@override String get ourGrid => 'Bizim grid';
	@override String get theirName => 'Ad';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Eyalet';
	@override String get band => 'Bant';
	@override String get notes => 'Notlar';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Onların bilgisi';
	@override String get sectionOur => 'Bizim bilgimiz';
	@override String get sectionNotes => 'Notlar';
	@override String get theirCity => 'Şehir';
	@override String get theirCounty => 'İlçe';
	@override String get theirEntity => 'Varlık';
	@override String get theirCqZone => 'CQ Bölgesi';
	@override String get theirItuZone => 'ITU Bölgesi';
	@override String get theirArrlSection => 'ARRL Bölümü';
	@override String get theirLat => 'Enlem';
	@override String get theirLon => 'Boylam';
	@override String get theirPower => 'Onların gücü';
}

// Path: qsoList
class _Translations$qsoList$tr extends Translations$qsoList$en {
	_Translations$qsoList$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Henüz QSO yok — birini çalışın!';
	@override String get bandOrModeWarning => 'Lütfen bant ve modunuzun doğru olduğundan emin olun';
	@override String get today => 'Bugün';
	@override String get yesterday => 'Dün';
	@override String get tomorrow => 'Yarın';
	@override late final _Translations$qsoList$find$tr find = _Translations$qsoList$find$tr._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$tr extends Translations$loggingPanel$en {
	_Translations$loggingPanel$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Operasyon İstatistikleri';
	@override String get scoring => 'Puanlama';
	@override String get duplicates => 'Çiftler';
}

// Path: fyi
class _Translations$fyi$tr extends Translations$fyi$en {
	_Translations$fyi$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Yüksek SWR ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => '${seconds} sn sonra yeniden spot';
	@override String spottedBy({required Object spotter}) => '${spotter} tarafından spotlandı';
	@override String spottedByOn({required Object spotter, required Object freq}) => '${spotter} tarafından ${freq} frekansında spotlandı';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$tr extends Translations$callInfo$en {
	_Translations$callInfo$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Görüntüyü Göster';
	@override String loadPhotoFrom({required Object host}) => 'Fotoğrafı ${host} sitesinden yükle';
	@override String get imageUnavailable => 'Fotoğraf mevcut değil';
	@override String get photo => 'Fotoğraf';
	@override String get notes => 'Notlar';
	@override String distanceTo({required Object distance}) => '${distance} mesafede';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) mesafede';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) mesafede';
	@override String distanceAway({required Object distance}) => '${distance} uzakta';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) uzakta';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) uzakta';
	@override String get awayPortable => 'Portatif';
	@override String get awayMobile => 'Mobil';
	@override String get awayMaritimeMobile => 'Denizde Mobil';
	@override String get awayAeronauticalMobile => 'Havada Mobil';
	@override String get awayParachuteMobile => 'Paraşütle Mobil';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => 'Bu operasyonda 1 QSO';
	@override String thisOpCountOther({required Object count}) => 'Bu operasyonda ${count} QSO';
	@override String get otherOpsCountOne => 'Diğer operasyonlarda 1 QSO';
	@override String otherOpsCountOther({required Object count}) => 'Diğer operasyonlarda ${count} QSO';
	@override String andMore({required Object count}) => '… ve ${count} daha';
	@override String withCall({required Object call}) => '${call} ile';
	@override String fromOperation({required Object where}) => '${where} operasyonundan';
	@override late final _Translations$callInfo$history$tr history = _Translations$callInfo$history$tr._(_root);
}

// Path: settings
class _Translations$settings$tr extends Translations$settings$en {
	_Translations$settings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get language => 'Dil';
	@override String languageSystem({required Object language}) => 'Sistem ayarlarını izle (${language})';
	@override late final _Translations$settings$theme$tr theme = _Translations$settings$theme$tr._(_root);
	@override late final _Translations$settings$themeDescription$tr themeDescription = _Translations$settings$themeDescription$tr._(_root);
	@override String get fontScale => 'Yazı Tipi Ölçeği';
	@override late final _Translations$settings$fontScaleOpts$tr fontScaleOpts = _Translations$settings$fontScaleOpts$tr._(_root);
	@override late final _Translations$settings$keepDeviceAwake$tr keepDeviceAwake = _Translations$settings$keepDeviceAwake$tr._(_root);
	@override String get layoutDensity => 'Düzen Yoğunluğu';
	@override late final _Translations$settings$layoutDensityOpts$tr layoutDensityOpts = _Translations$settings$layoutDensityOpts$tr._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'pencere çok kısa, ${effective} kullanılıyor';
	@override String get layoutDensityAtLimit => 'en uçta';
	@override String get distanceUnits => 'Mesafe Birimleri';
	@override late final _Translations$settings$distanceUnitsOpts$tr distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$tr._(_root);
	@override String get userInterface => 'Kullanıcı Arayüzü';
	@override late final _Translations$settings$logging$tr logging = _Translations$settings$logging$tr._(_root);
	@override late final _Translations$settings$catServer$tr catServer = _Translations$settings$catServer$tr._(_root);
	@override late final _Translations$settings$cluster$tr cluster = _Translations$settings$cluster$tr._(_root);
	@override late final _Translations$settings$spotting$tr spotting = _Translations$settings$spotting$tr._(_root);
	@override late final _Translations$settings$radio$tr radio = _Translations$settings$radio$tr._(_root);
	@override late final _Translations$settings$help$tr help = _Translations$settings$help$tr._(_root);
	@override late final _Translations$settings$exports$tr exports = _Translations$settings$exports$tr._(_root);
	@override late final _Translations$settings$assistants$tr assistants = _Translations$settings$assistants$tr._(_root);
	@override late final _Translations$settings$agentLink$tr agentLink = _Translations$settings$agentLink$tr._(_root);
	@override late final _Translations$settings$extensionSections$tr extensionSections = _Translations$settings$extensionSections$tr._(_root);
	@override late final _Translations$settings$map$tr map = _Translations$settings$map$tr._(_root);
	@override late final _Translations$settings$integrations$tr integrations = _Translations$settings$integrations$tr._(_root);
	@override late final _Translations$settings$linkSenders$tr linkSenders = _Translations$settings$linkSenders$tr._(_root);
	@override late final _Translations$settings$privacy$tr privacy = _Translations$settings$privacy$tr._(_root);
	@override String get operatorCall => 'Operatör Çağrı İşareti';
	@override late final _Translations$settings$sync$tr sync = _Translations$settings$sync$tr._(_root);
	@override late final _Translations$settings$peers$tr peers = _Translations$settings$peers$tr._(_root);
	@override String get developerMode => 'Geliştirici Modu';
	@override late final _Translations$settings$supporter$tr supporter = _Translations$settings$supporter$tr._(_root);
	@override late final _Translations$settings$syncPanel$tr syncPanel = _Translations$settings$syncPanel$tr._(_root);
	@override late final _Translations$settings$accounts$tr accounts = _Translations$settings$accounts$tr._(_root);
	@override late final _Translations$settings$station$tr station = _Translations$settings$station$tr._(_root);
	@override late final _Translations$settings$offlineData$tr offlineData = _Translations$settings$offlineData$tr._(_root);
	@override late final _Translations$settings$profiles$tr profiles = _Translations$settings$profiles$tr._(_root);
	@override late final _Translations$settings$search$tr search = _Translations$settings$search$tr._(_root);
	@override late final _Translations$settings$developer$tr developer = _Translations$settings$developer$tr._(_root);
	@override late final _Translations$settings$about$tr about = _Translations$settings$about$tr._(_root);
	@override late final _Translations$settings$credits$tr credits = _Translations$settings$credits$tr._(_root);
	@override late final _Translations$settings$panels$tr panels = _Translations$settings$panels$tr._(_root);
	@override String get showMoreSettings => 'Daha fazla ayar göster';
	@override String get gridPrecision => 'Grid Hassasiyeti';
	@override late final _Translations$settings$gridPrecisionOpts$tr gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$tr._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$tr gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$tr._(_root);
	@override late final _Translations$settings$systemLists$tr systemLists = _Translations$settings$systemLists$tr._(_root);
}

// Path: commands
class _Translations$commands$tr extends Translations$commands$en {
	_Translations$commands$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Önce Ayarlar\'dan senkronizasyonu etkinleştirin.';
	@override String get fullResyncStarted => 'Tam yeniden senkronizasyon başladı — yerel veriler önce yedeklendi.';
	@override String noDataFilesMatched({required Object target}) => '"${target}" ile eşleşen veri dosyası yok.';
	@override String reloadFailed({required Object error}) => 'Yeniden yükleme başarısız: ${error}';
	@override String get reloadingAll => 'Tüm veri dosyaları yeniden yükleniyor…';
	@override String reloadingTarget({required Object target}) => '${target} veri dosyaları yeniden yükleniyor…';
	@override String get updatingAllDataFiles => 'Tüm veri dosyalarında güncellemeler kontrol ediliyor…';
	@override String updatingDataFiles({required Object names}) => '${names} için güncellemeler kontrol ediliyor…';
	@override String updateDataFilesFailed({required Object error}) => 'Güncelleme başarısız: ${error}';
	@override String get appUpdatesNotChecked => 'Bu build güncellemeleri kontrol etmiyor';
	@override String get appUpToDate => 'Uygulama güncel';
	@override String get appUpdateCheckFailed => 'Uygulama güncellemeleri kontrol edilemedi';
	@override String get appUpdateNotOpened => 'Bir güncelleme mevcut, ancak mağaza sayfası açılamadı';
	@override String get noCatalogExtensions => 'Katalogdan yüklenmiş uzantı yok';
	@override String get extensionCheckFailed => 'Uzantı kataloğuna ulaşılamadı';
	@override String get extensionCheckUnderWay => 'Uzantı kataloğu zaten kontrol ediliyor — birazdan tekrar deneyin';
	@override String get extensionsUpToDate => 'Uzantılar güncel';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Yüklü bir uzantı değiştirildi — bildirimine bakın',
		other: '${count} yüklü uzantı değiştirildi — bildirimlerine bakın',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} uzantı güncellemesi bulundu',
		other: '${count} uzantı güncellemesi bulundu',
	);
	@override String unknownExperiment({required Object token}) => 'Bilinmeyen deneme "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} etkinleştirildi';
	@override String experimentDisabled({required Object name}) => '${name} devre dışı bırakıldı';
	@override String get sentryTestSent => 'Test hata raporu Sentry\'ye gönderildi';
	@override String get idleMetricsEnabled => 'Boşta kalma ölçümleri durum çubuğunda etkinleştirildi';
	@override String get idleMetricsDisabled => 'Boşta kalma ölçümleri devre dışı bırakıldı';
	@override String get sentryTestLocalOnly => 'Bu build\'de Sentry devre dışı — test hatası yalnızca yerel olarak loglandı';
	@override String get noOperationOpen => 'Bu komut açık bir operasyon gerektirir';
	@override String get notInChasing => 'Avlama, herhangi bir operasyonun dışında kayıt tutar; bu yüzden o komutun değiştireceği bir şey yok';
	@override String get operatorNotInChasing => 'Avlama, herhangi bir operasyonun dışında kayıt tutar: operatörünü Avlama İstasyonu\'nda ayarlayın';
	@override String unknownSegmentKind({required Object kind}) => '\'${kind}\' nasıl işaretleneceği bilinmiyor';
	@override String goUnavailable({required Object place}) => '${place} bu uygulamada açık değil';
	@override String goUnknown({required Object to}) => '\'${to}\' hedefine nasıl gidileceği bilinmiyor';
	@override String get goBlocked => 'Önce açık pencereyi kapatın';
	@override String get operationAlreadyStarted => 'Bu operasyonun zaten bir başlangıç işareti var';
	@override String get couldNotOpenLocation => 'Ara eklendi, ancak konum ekranı açılamadı';
	@override String get noTestOperations => 'Temizlenecek Test Operasyonu yok';
	@override String get purgeTestsUnavailable => 'PURGETESTS bir onay penceresi göstermeli, ancak burada bu mümkün değil';
	@override String get syncAllUnavailable => 'SYNCALL bir onay penceresi göstermeli, ancak burada bu mümkün değil';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} Test Operasyonu temizlendi',
		other: '${count} Test Operasyonu temizlendi',
	);
	@override String purgeTestsSomeFailed({required Object total, required Object purged}) => '${total} Test Operasyonundan ${purged} tanesi temizlendi — geri kalanı başarısız oldu; PURGETESTS\'i tekrar deneyin';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Operasyonu olmayan ${count} test teması temizlendi',
		other: 'Operasyonu olmayan ${count} test teması temizlendi',
	);
	@override String get purgeTestsContactsFailed => 'Test Operasyonları temizlendi, ancak operasyonu olmayan test temasları temizlenemedi; PURGETESTS\'i tekrar deneyin';
	@override String get purgeTestsNothingToDo => 'Hiçbir şey temizlenmedi';
	@override String receivedPurgesSomeFailed({required Object total, required Object removed}) => '${total} Test Operasyonundan ${removed} tanesi kaldırıldı — geri kalanı başarısız oldu; İncele\'yi tekrar deneyin';
	@override String get receivedPurgesFailed => 'Bu Test Operasyonları kaldırılamadı — İncele\'yi tekrar deneyin';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} Test Operasyonu başka bir cihazda kaldırıldı',
		other: '${count} Test Operasyonu başka bir cihazda kaldırıldı',
	);
	@override String get receivedPurgesReview => 'İncele';
	@override String get settingOn => 'Açık';
	@override String get settingOff => 'Kapalı';
	@override String get settingEmpty => '(boş)';
	@override String get settingSecretSet => '(ayarlı)';
	@override String get settingSecretUnset => '(ayarlanmadı)';
	@override String settingSelectedCount({required Object count}) => '${count} seçili';
	@override String get settingExpectsOnOff => 'on veya off';
	@override String settingExpectsOneOf({required Object choices}) => 'şunlardan biri: ${choices}';
	@override String get settingExpectsNumber => 'bir sayı';
	@override String settingVanished({required Object label}) => '“${label}” artık kullanılamıyor';
	@override String get noCwKeyer => 'Bağlı hiçbir telsiz CW anahtarlayamıyor';
	@override String get noKeyer => 'Bağlı hiçbir telsiz CW anahtarlayamıyor veya ses hafızalarını çalamıyor';
	@override String get keyerNeedsOperation => 'CW keyer\'ı kullanmak için bir operasyon açın';
	@override String get esmExperimentOff => 'Enter Mesaj Gönderir kapalı — EXP ESM ile açın';
	@override String cwSending({required Object text}) => 'CW gönderiliyor: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW mesajı F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW mesajı F${n} gönderilmedi: uzantılar hazır değil';
	@override String voiceMessageError({required Object n, required Object error}) => 'Telefon mesajı M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'uzantılar hazır değil';
	@override String so2rRadioCannotKey({required Object radio}) => 'Hiçbir şey gönderilmedi: Telsiz ${radio} bunu anahtarlayamıyor';
	@override String opStyleUnknown({required Object opStyle}) => 'Geçerli bir çalışma stili değil: ${opStyle}';
	@override String get opStyleTrackingOff => 'Run/S&P takibi kapalı — Ayarlar › Loglama\'dan açın';
	@override String get opStyleNeedsOperation => 'Run veya S&P ayarlamak için bir operasyon açın';
	@override String get so2rNoRadioB => 'Hiçbir şey gönderilmedi: bu setten anahtarlamak için İstasyon Yapılandırması\'nda bir Telsiz B seçin';
	@override String get swapExperimentOff => 'SO2R kapalı — EXP SO2R ile açın';
	@override String get swapNeedsOperation => 'Telsizlerin yerini değiştirmek için bir operasyon açın';
	@override String get swapNoRadioB => 'Hiçbir şey değiştirilmedi: İstasyon Yapılandırması\'nda bir Telsiz B seçin';
	@override String get swapEditing => 'Hiçbir şey değiştirilmedi: önce temasın düzenlenmesini bitirin';
	@override String swapOnAir({required Object radio}) => 'Hiçbir şey değiştirilmedi: Telsiz ${radio} havada';
	@override String swapKeyerBusy({required Object radio}) => 'Hiçbir şey değiştirilmedi: Telsiz ${radio} üzerinde gönderilen veya bekleyen mesajlar var';
	@override String get swapLocked => 'Hiçbir şey değiştirilmedi: bu operasyon şu anda değişiklik kabul edemiyor';
	@override String get swapDone => 'Telsiz A ve B yer değiştirdi';
	@override String swapNotConnected({required Object radio}) => 'Yer değiştirildi, ancak Telsiz ${radio} bağlı değil ve değişmedi';
	@override String get swapNoneConnected => 'Yer değiştirildi, ancak iki telsiz de bağlı değil, bu yüzden hiçbiri değişmedi';
	@override String get swapSplitDone => 'A ve B yer değiştirdi';
	@override String get swapSplitOnAir => 'Hiçbir şey değiştirilmedi: telsiz havada';
	@override String get swapNothing => 'Değiştirilecek bir şey yok: split kapalı';
	@override String settingNotStored({required Object label}) => '“${label}” bu değeri kabul etmedi';
}

// Path: commandDialog
class _Translations$commandDialog$tr extends Translations$commandDialog$en {
	_Translations$commandDialog$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Çağrı işareti arayın veya bir komut yazın';
	@override String noResults({required Object text}) => '“${text}” ile eşleşen bir şey yok';
	@override String get sectionCommands => 'Komutlar';
	@override String get sectionGoTo => 'Git';
	@override String get sectionOperations => 'Operasyonlar';
	@override String get goHome => 'Ana Sayfa';
	@override String get goSettings => 'Ayarlar';
	@override String get goNewOperation => 'Yeni operasyon';
	@override String get sectionSuggestions => 'Deneyin';
	@override String get lookingUp => 'Çağrı işareti sorgulanıyor…';
	@override String get blockedByPane => 'Bir panel veya pencere açıkken komutlar kullanılamaz';
}

// Path: sets
class _Translations$sets$tr extends Translations$sets$en {
	_Translations$sets$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Yeni Klasör';
	@override String get deleteFolder => 'Klasörü Sil';
	@override String deleteFolderConfirm({required Object name}) => '${name} klasörü silinsin mi? İçindekiler bir üst seviyeye taşınır.';
	@override String get rename => 'Yeniden Adlandır';
	@override String get duplicate => 'Çoğalt';
	@override String duplicateName({required Object name}) => '${name} kopyası';
	@override String duplicateFailed({required Object name, required Object error}) => '${name} çoğaltılamadı: ${error}';
	@override String get moveTo => 'Taşı…';
	@override String moveTitle({required Object name}) => 'Taşı: ${name}';
	@override String get topLevel => 'En üst seviye';
	@override String get export => 'Dışa Aktar…';
	@override String get import => 'İçe Aktar…';
	@override String get delete => 'Sil…';
	@override String get deleteSet => 'Seti Sil';
	@override String deleteConfirm({required Object name}) => '${name} silinsin mi? Bu işlem geri alınamaz.';
	@override String deleteFailed({required Object name, required Object error}) => '${name} silinemedi: ${error}';
	@override String get inUse => 'Kullanımda';
	@override String actions({required Object name}) => '${name} için işlemler';
	@override String get empty => 'Boş klasör';
	@override String exported({required Object location}) => '${location} konumuna kaydedildi';
	@override String exportedNamed({required Object names}) => '${names} kaydedildi';
	@override String exportFailed({required Object error}) => 'Dışa aktarılamadı: ${error}';
	@override String importPickerFailed({required Object error}) => 'Dosya açılamadı: ${error}';
	@override String importFailed({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}';
	@override String imported({required Object name}) => '${name} içe aktarıldı';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} bu uygulamanın okuyabileceği bir set değil: ${problem}';
	@override String get problemUnreadable => 'bir set dosyası değil';
	@override String get problemWrongKind => 'farklı türde bir set içeriyor';
	@override String get problemNewerVersion => 'uygulamanın daha yeni bir sürümüyle yazılmış';
	@override String get problemMalformed => 'bazı kısımları bozuk';
	@override String get extensionsFolder => 'Uzantılar';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name}, ${extension} uzantısından gelir.\nDeğişiklik yapmak için onu ${manage} içinde çoğaltın ve kopyasını kullanın.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${name} içe aktarıldı, ${n} sorunla',
		other: '${name} içe aktarıldı, ${n} sorunla',
	);
	@override String get problems => 'Sorunlar…';
	@override String problemsTitle({required Object name}) => '${name} İçindeki Sorunlar';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} sorun',
		other: '${n} sorun',
	);
}

// Path: themes
class _Translations$themes$tr extends Translations$themes$en {
	_Translations$themes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Renk Teması';
	@override String get title => 'Temalar';
	@override String get manage => 'Temaları Yönet…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Temam';
	@override String get fileLabel => 'Ham2K teması';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Bu tema bu cihazda yok';
	@override late final _Translations$themes$modeFixed$tr modeFixed = _Translations$themes$modeFixed$tr._(_root);
	@override String get replaceTitle => 'Temayı Değiştir';
	@override String replaceText({required Object name}) => 'Zaten bir ${name} temanız var. Bu dosyayla değiştirmek mi, yoksa ikisini de tutmak mı istiyorsunuz?';
	@override String get replace => 'Değiştir';
	@override String get keepBoth => 'İkisini de Tut';
	@override String get allLayouts => 'Tüm Düzenler İçin Renk Teması';
	@override String get overrideOption => 'Özelleştir…';
	@override String get overrideEdit => 'Özelleştirmeyi Düzenle…';
	@override String overrideTitle({required Object name}) => '${name} Tema Özelleştirmesi';
	@override String get overrideColors => 'Renkler';
	@override String get overrideColorsHelp => 'Yukarıda seçilen temanın ve modun üzerine, bir tema dosyasının yaptığı gibi renkleri ayarlayın ve düzenleyin.';
	@override String get overrideUnreadable => 'Bu metinden bir özelleştirme okunamıyor.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$tr extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Klavye Kısayolları';
	@override String get description => 'Tuş atamalarını özelleştirin';
	@override String get search => 'Komutlarda ve tuşlarda ara';
	@override late final _Translations$keyboardShortcuts$sets$tr sets = _Translations$keyboardShortcuts$sets$tr._(_root);
	@override String get resetAll => 'Tümünü Sıfırla';
	@override String get resetAllTitle => 'Tüm kısayollar sıfırlansın mı?';
	@override String get resetAllBody => 'Her komut varsayılan tuşlarına döner ve yazılı komutlara atanmış tuşlar kaldırılır.';
	@override String get resetAllKeepsMidi => 'Komutlar kendilerine atanmış MIDI kontrollerini korur.';
	@override String get reset => 'Sıfırla';
	@override String get noKey => 'Tuş yok';
	@override String get changed => 'Değiştirildi';
	@override String conflict({required Object keys, required Object commands}) => '${keys} ayrıca şuna da atanmış: ${commands}';
	@override String get groupApp => 'Uygulama';
	@override String get groupKeying => 'Anahtarlama';
	@override String get groupStation => 'İstasyon';
	@override String get groupLogging => 'Loglama';
	@override String get groupCommands => 'Komutlar';
	@override String get groupFixed => 'Sabit Tuşlar';
	@override String get contextApp => 'Her yerde';
	@override String get contextLogView => 'Operasyon, Avlama ve Loglar görünümleri';
	@override String get contextOperation => 'Operasyon görünümünde, bir CAT telsizini anahtarlarken';
	@override String get contextLogging => 'Loglama panelinde';
	@override String get contextStation => 'Operasyon ve Avlama görünümleri';
	@override String get addCommand => 'Komut Ekle…';
	@override String unknownCommand({required Object command}) => 'Bilinmeyen komut: ${command}';
	@override late final _Translations$keyboardShortcuts$command$tr command = _Translations$keyboardShortcuts$command$tr._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$tr fixed = _Translations$keyboardShortcuts$fixed$tr._(_root);
	@override late final _Translations$keyboardShortcuts$editor$tr editor = _Translations$keyboardShortcuts$editor$tr._(_root);
	@override late final _Translations$keyboardShortcuts$file$tr file = _Translations$keyboardShortcuts$file$tr._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$tr modifier = _Translations$keyboardShortcuts$modifier$tr._(_root);
	@override late final _Translations$keyboardShortcuts$platform$tr platform = _Translations$keyboardShortcuts$platform$tr._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$tr extends Translations$expiredBuild$en {
	_Translations$expiredBuild$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu build\'in süresi doldu';
	@override String get body => 'Lütfen ham2k.com adresini ziyaret edip daha yeni bir sürüm edinin.';
	@override String get visit => 'ham2k.com\'u ziyaret et';
	@override String get dismiss => 'Yine de devam et';
}

// Path: staleness
class _Translations$staleness$tr extends Translations$staleness$en {
	_Translations$staleness$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Önemli bir güncelleme bekliyor';
	@override String get codePushFloorBody => 'Bu sürümde henüz sizde olmayan bir düzeltme var.';
	@override String get restartToApply => 'Etkinleşmesi için uygulamayı yeniden başlatın.';
	@override String get quitAndReopen => 'Etkinleşmesi için uygulamadan çıkıp yeniden açın.';
	@override String get reopenToApply => 'Etkinleşmesi için uygulamayı kapatıp yeniden açın.';
	@override String get ignoreForNow => 'Şimdilik yok say';
}

// Path: spotting
class _Translations$spotting$tr extends Translations$spotting$en {
	_Translations$spotting$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Henüz spotlanacak loglanmış bir QSO yok.';
	@override String get setFrequencyFirst => 'Önce bir frekans ayarlayın.';
	@override String get nothingToSpot => 'Spotlanacak bir şey yok — burada hiçbir uzantı spotlama sunmuyor.';
	@override String noSuchSource({required Object source, required Object sources}) => '"${source}" ile eşleşen spot kaynağı yok — yüklü olanlar: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" burada spotlama yapmıyor — mevcut olanlar: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Kendinizi ${sources} üzerinden spotlamak istiyor musunuz?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Kendinizi ${sources} üzerinden "${comment}" yorumuyla spotlamak istiyor musunuz?';
	@override String selfSpottingTo({required Object sources}) => 'Kendi spotunuz ${sources} üzerinden gönderiliyor…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Kendi spotunuz ${sources} üzerinden gönderiliyor: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Son loglanan QSO ${sources} üzerinden spotlansın mı?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Son loglanan QSO ${sources} üzerinden "${comment}" yorumuyla spotlansın mı?';
	@override String spottingLastTo({required Object sources}) => 'Son QSO ${sources} üzerinden spotlanıyor…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Son QSO ${sources} üzerinden spotlanıyor: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => '${call}, ${sources} üzerinden spotlansın mı?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => '${call}, ${sources} üzerinden "${comment}" yorumuyla spotlansın mı?';
	@override String spottingCallTo({required Object call, required Object sources}) => '${call}, ${sources} üzerinden spotlanıyor…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => '${call}, ${sources} üzerinden spotlanıyor: ${comment}';
	@override String get incompleteCall => 'Eksik bir çağrı spotlanamaz — önce çağrı işaretini tamamlayın.';
	@override String notACall({required Object call}) => '${call} spotlanamaz — bu bir çağrı işareti değil.';
	@override String get needsLiveTime => 'Spotlar yalnızca canlı zamanda gönderilir.';
	@override String spotFailed({required Object source, required Object message}) => '${source} başarısız: ${message}';
	@override String get unknownError => 'bilinmeyen hata';
	@override String get notSent => 'Spot gönderilmedi.';
	@override String get allSkipped => 'Spot gönderilmedi: tüm spot kaynakları atladı.';
	@override String get notRefreshedOffline => 'Bağlantı yok — spotlar yenilenmedi';
	@override String get noDestination => 'Spot gönderilmedi: bunu alan bir hedef yok — Spotlama ayarlarındaki Hedefler bölümüne bakın.';
	@override String get noAutoDestination => 'Otomatik yeniden spotları alan bir hedef yok — Spotlama ayarlarındaki Hedefler bölümüne bakın.';
}

// Path: dataFiles
class _Translations$dataFiles$tr extends Translations$dataFiles$en {
	_Translations$dataFiles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'İndiriliyor…';
	@override String get upToDate => 'Zaten güncel';
	@override String downloadFailedTitle({required Object name}) => '${name} indirilemedi';
	@override String get downloadFailedWebHint => 'Bu bir ağ sorunu olabilir veya bu bağlantının sunucusu web tarayıcısından doğrudan indirmeyi desteklemiyor olabilir. Masaüstü veya mobil uygulamayı ya da farklı bir barındırma yerini deneyin.';
	@override String get downloadTimedOut => 'Sunucunun yanıt vermesi çok uzun sürdü. Daha sonra tekrar deneyin.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} bir hatayla yanıt verdi (HTTP ${status}). Daha sonra tekrar deneyin.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} bu dosyayı sağlayamadı (HTTP ${status}). Adresinin hâlâ doğru olduğunu kontrol edin.';
	@override String downloadRefused({required Object host}) => '${host}, bu uzantının indirme yapabileceği bir adres değil.';
	@override String downloadNotADatabase({required Object host}) => '${host} dosya yerine başka bir şeyle yanıt verdi — genellikle bir Wi-Fi ağının giriş sayfası. İnternete bağlandığınızda tekrar deneyin.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM\'de ${stem} için çağrı geçmişi dosyası yok.';
	@override String n1mmHistoryUnavailable({required Object stem}) => '${stem} için N1MM çağrı geçmişi indirilemedi. Daha sonra tekrar deneyin.';
	@override String processingFailedTitle({required Object name}) => '${name} işlenemedi';
	@override String importTooSmall({required Object existing, required Object imported}) => 'İndirilen dosyada bu cihazdaki ${existing} kayıttan yalnızca ${imported} tanesi vardı, bu yüzden dışarıda kalanlar korundu. Ayarlar › Çevrimdışı Veri bölümünden yenilerseniz yine de kabul edilir.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${label} için ${count} kayıt içe aktarıldı.',
		other: '${label} için ${count} kayıt içe aktarıldı.',
	);
	@override String importedData({required Object label}) => '${label} için veriler içe aktarıldı.';
	@override String get cleanedUpTitle => 'Uzantı verileri temizlendi';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Artık yüklü olmayan uzantılara ait ${count} veri dosyasının verileri kaldırıldı.',
		other: 'Artık yüklü olmayan uzantılara ait ${count} veri dosyasının verileri kaldırıldı.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} kayıt';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} kayıt',
		other: '${count} kayıt',
	);
	@override String get definitionUnavailable => 'Dosyanın kaynağı bir tanım sağlamadı — uzantısı yeniden başlıyor veya yanlış yapılandırılmış olabilir. Birazdan tekrar deneyin.';
}

// Path: updates
class _Translations$updates$tr extends Translations$updates$en {
	_Translations$updates$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Güncelleme mevcut';
	@override String newVersionAvailable({required Object version}) => 'Yeni bir sürüm (${version}) mevcut.';
	@override String get getIt => 'İndir';
	@override String get ok => 'Tamam';
	@override String get updateReady => 'Güncelleme hazır';
	@override String get restartToApply => 'Bir güncelleme indirildi. Etkinleşmesi için yeniden başlatın.';
	@override String get appliesNextLaunch => 'Bir güncelleme indirildi. Uygulamayı bir sonraki açışınızda etkinleşecek.';
	@override String get restartNow => 'Şimdi yeniden başlat';
	@override String get reloadToUpdate => 'Bu sayfanın daha yeni bir sürümü mevcut. Almak için sayfayı yeniden yükleyin.';
	@override String get reloadNow => 'Şimdi yeniden yükle';
	@override String get checkForUpdates => 'Güncellemeleri Kontrol Et';
	@override String get checkingForUpdates => 'Güncellemeler kontrol ediliyor…';
	@override String get upToDate => 'Güncel';
	@override String get checkFailed => 'Güncellemeler kontrol edilemedi';
	@override String get automaticChecks => 'Otomatik kontrol et';
	@override String get automaticChecksDescription => 'Uygulamayı bir sonraki başlatışınızdan itibaren arka planda yeni sürümleri ara';
}

// Path: extensionService
class _Translations$extensionService$tr extends Translations$extensionService$en {
	_Translations$extensionService$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Uzantı çalışma ortamı hazır değil.';
	@override String testFailed({required Object error}) => 'Test başarısız: ${error}';
	@override String connectedAs({required Object identity}) => '${identity} olarak bağlı';
	@override String get invalidFieldConfiguration => 'Geçersiz alan yapılandırması';
	@override String get invalidValue => 'Geçersiz değer';
	@override String validationError({required Object error}) => 'Doğrulama hatası: ${error}';
	@override String actionFailed({required Object error}) => 'İşlem başarısız: ${error}';
	@override String get commandFailed => 'Komut çalıştırılamadı';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} ayarları değiştiremez: kurulumda bunun için izin istemedi';
	@override String commandMayNotControlRadio({required Object name}) => '${name} telsizi kontrol edemez: kurulumda bunun için izin istemedi';
	@override String commandDeveloperOnly({required Object name}) => '${name} bunu çalıştıramaz: bu, uygulamanın kendi geliştirici komutlarından biri';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name}, ${setting} ayarını ${value} olarak değiştirdi';
	@override String switchedLayout({required Object name, required Object layout}) => '${name}, ${layout} düzenine geçti';
	@override String addedLayout({required Object name, required Object layout}) => '${name}, ${layout} düzenini ekledi';
	@override String changedLayout({required Object name, required Object layout}) => '${name}, ${layout} düzenini değiştirdi';
	@override String removedLayout({required Object name, required Object layout}) => '${name}, ${layout} düzenini kaldırdı';
	@override String changedTheme({required Object name}) => '${name} renkleri değiştirdi';
	@override String restoredTheme({required Object name}) => '${name} renklerinizi geri getirdi';
	@override String settingChangeFailed({required Object name}) => '${name} bir ayarı değiştiremedi';
	@override String layoutChangeFailed({required Object name}) => '${name} düzenleri değiştiremedi';
	@override String themeChangeFailed({required Object name}) => '${name} renkleri değiştiremedi';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Raporlar şu anda gönderilemiyor';
	@override String get stashUnavailable => 'Ham2K File Stash\'e şu anda ulaşılamıyor';
	@override String activitySearchSourcesFailed({required Object names}) => '${names} aktivite aramasına yanıt vermedi, bu yüzden bazı sonuçlar eksik olabilir.';
	@override String get activitySearchSomeSourcesFailed => 'Bazı aktivite uzantıları aramaya yanıt vermedi, bu yüzden bazı sonuçlar eksik olabilir.';
	@override String timersSuspendedBudget({required Object name}) => '${name} zamanlayıcılarında çok fazla zaman harcadı. Zamanlayıcılar, uzantılar yeniden başlayana kadar durduruldu.';
	@override String timersSuspendedFailures({required Object name}) => '${name} uzantısının zamanlayıcıları sürekli başarısız oldu. Zamanlayıcılar, uzantılar yeniden başlayana kadar durduruldu.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} bir zamanlayıcıda takıldı. Zamanlayıcıları, uzantılar yeniden başlayana kadar durduruldu.';
}

// Path: gpsFollower
class _Translations$gpsFollower$tr extends Translations$gpsFollower$en {
	_Translations$gpsFollower$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Canlı GPS konumu duraklatıldı';
	@override String get noPermission => 'Bu cihazın konumu belirlenemiyor. Operasyonun konumunu canlı tutmak için konum erişimine izin verin.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$tr extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operasyon Konumu';
	@override String get selectedLocation => 'Seçilen Konum';
	@override String get gridSquare => 'Maidenhead Grid Square Konum Bulucu';
	@override String get gridInvalid => 'FN31pr gibi 4, 6, 8 veya 10 karakter gerekir';
	@override String get suggestedLocations => 'Önerilen Konumlar';
	@override String get deviceGps => 'Cihaz GPS';
	@override String peerGps({required Object device}) => '${device} cihazından GPS';
	@override String receiverGps({required Object receiver}) => '${receiver} alıcısından GPS';
	@override String get liveGps => 'Canlı GPS konumu';
	@override String liveGpsNow({required Object grid}) => 'Şu an ${grid} — her 5 dakikada bir güncelleniyor';
	@override String get locating => 'Yer Tespiti Yapılıyor…';
	@override String get gpsUnavailable => 'Konum kullanılamıyor';
	@override String get permissionDenied => 'Konum izni reddedildi';
	@override String get permissionBlocked => 'Konum izni engellendi';
	@override String get moreDetails => 'Daha Fazla Ayrıntı';
	@override String get stateOrProvince => 'Eyalet veya İl (isteğe bağlı)';
	@override String get controlsUnavailableTitle => 'Aktivite kontrolleri kullanılamıyor';
	@override String get controlsUnavailableReason => 'Bu referanslar hâlâ kullanılabilir; yalnızca aktivitelerine ulaşılamadı.';
	@override String get controlsUnavailableRetry => 'Tekrar dene';
	@override String get county => 'İlçe (isteğe bağlı)';
}

// Path: versionLabel
class _Translations$versionLabel$tr extends Translations$versionLabel$en {
	_Translations$versionLabel$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Sürüm ${version}';
	@override String patch({required Object patch}) => 'Yama ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$tr extends Translations$notices$en {
	_Translations$notices$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Henüz bildirim yok';
	@override String get webStorageInMemory => 'Bu tarayıcı kalıcı depolama sağlayamadı — log yalnızca bellekte duruyor ve bu sekme kapandığında KAYBOLACAK. Güncel bir Chrome, Firefox, Safari veya Edge kullanın.';
	@override String get webStorageUnreliable => 'Bu tarayıcı birden fazla sekmeyle güvenli olmayan yedek bir depolama kullanıyor — tek bir sekme açık tutun ve senkronizasyonu açık bırakın.';
	@override String get logFromNewerBuildTitle => 'Bu log daha yeni bir sürüm gerektiriyor';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Logunuz bu uygulamanın daha yeni bir sürümüyle yazılmış (depolama sürümü ${storage}; bu sürüm ${understood} sürümünü anlıyor), bu yüzden açılamıyor ve yeni temaslar kaydedilmeyecek. Daha yeni sürümü yeniden yükleyin — ya da bu build\'i çalıştırmak istediyseniz onu farklı bir veri klasörüne yönlendirin. Log şurada: ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Logunuz bu uygulamanın daha yeni bir sürümüyle yazılmış (depolama sürümü ${storage}; bu sürüm ${understood} sürümünü anlıyor), bu yüzden açılamıyor ve yeni temaslar kaydedilmeyecek. Bunun yerine bu logu o daha yeni sürümle açın.';
	@override String get uncleanQuit => 'Bu uygulama geçen sefer kaydetmeyi bitirmeden kapandı, bu yüzden en son değişiklikleriniz eksik olabilir.';
	@override String get unfinishedImportTitle => 'Bir içe aktarma tamamlanmadı';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Bu uygulama ${filename} dosyasını içe aktarmayı bitirmeden kapandı, bu yüzden dosyadaki ${total} temasın bazıları eksik olabilir. Kalanları eklemek için dosyayı yeniden içe aktarın: logda zaten bulunan temaslar eşleştirilir, iki kez eklenmez.';
	@override String get quitDuringImportTitle => 'Bir içe aktarma hâlâ sürüyor';
	@override String quitDuringImport({required Object filename, required Object total, required Object written}) => '${filename} hâlâ içe aktarılıyor (${total} temastan ${written} tanesi). Şimdi çıkarsanız içe aktarma orada durur.';
	@override String get quitDuringImportKeep => 'İçe aktarmaya devam et';
	@override String get quitDuringImportQuit => 'Yine de çık';
	@override String get preferencesRestoredTitle => 'Ayarlar bir yedekten geri yüklendi';
	@override String get preferencesRestored => 'Ayarlar dosyası okunamadı, bu yüzden uygulama onun son sağlam kopyasını geri yükledi. Önceki oturumunuzda değiştirdiğiniz şeyleri yeniden ayarlamanız gerekebilir. Okunamayan dosya, shared_preferences.corrupt-….json adıyla yanında saklanıyor.';
	@override String get preferencesResetTitle => 'Ayarlar sıfırlandı';
	@override String get preferencesReset => 'Ayarlar dosyası okunamadı ve geri dönülecek bir yedek yoktu, bu yüzden uygulama varsayılan ayarlarıyla başladı. Okunamayan dosya, uygulamanın veri klasöründe shared_preferences.corrupt-….json adıyla saklanıyor.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} otomatik olarak bağlanmadı';
	@override String autoConnectHeld({required Object name}) => 'Bu uygulama ${name} telsizine en son bağlanmaya başladığında yanıt vermeyi bıraktı, bu yüzden aynı şeyi yeniden riske atmamak için bu kez ona dokunmadı. Telsizin açık ve kablosunun takılı olduğunu kontrol edin, ardından Ayarlar\'da onun için Bağlan\'a basın.';
	@override String get keychainMoveTitle => 'Bazı şifreler taşınamadı';
	@override String get keychainMove => 'Ham2K Power Logger artık şifrelerini ve giriş bilgilerini anahtar zincirinde kendi adı altında saklıyor, ancak sizinkilerin bazıları henüz oraya taşınamadı. Siz bir seçim yapana kadar onları bulundukları yerde kullanmaya devam ediyor. Yeniden denemek için Tekrar dene\'ye basın — macOS giriş anahtar zinciri şifrenizi isteyebilir — ya da onlar olmadan devam edin ve gerektiğinde yeniden girin.';
	@override String get keychainMoveRetry => 'Tekrar dene';
	@override String get keychainMoveContinue => 'Onlar olmadan devam et';
	@override String get syncAccountReplacedTitle => 'Bu Mac yeni bir hesapla senkronize ediliyor';
	@override String so2rSplit({required Object radio}) => 'Telsiz ${radio}, SO2R altında split çalışıyor.';
	@override String get so2rSplitEnd => 'Split\'i bitir';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Uygulama, şifrelerini anahtar zincirine taşırken bu Mac\'in senkronizasyon kimliğini aktaramadı, bu yüzden senkronizasyon sunucusu onu yeni bir hesaba (#${account}) yerleştirdi ve logunuz şimdi orada senkronize ediliyor. Bunun yerine önceki hesabınızla (#${previous}) senkronize etmek için Senkronizasyon ayarlarında bu Mac\'i ona yeniden bağlayın.';
}

// Path: syncAccount
class _Translations$syncAccount$tr extends Translations$syncAccount$en {
	_Translations$syncAccount$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anonim Hesap (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (onay bekleniyor)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (onay bekleniyor - #${id})';
}

// Path: deepLink
class _Translations$deepLink$tr extends Translations$deepLink$en {
	_Translations$deepLink$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Önce bir operasyon başlatın, ardından o teması tekrar gönderin';
	@override String get waitingInOperation => 'O temas, bu ekranın arkasındaki operasyonda bekliyor';
	@override String get waitingInChasing => 'O temas, bu ekranın arkasında Avlama\'da bekliyor';
	@override String unknownActivities({required Object refs}) => 'Bu cihazda ${refs} için aktivite yok, bu yüzden bu referanslar dışarıda bırakıldı';
	@override String activitiesUnavailable({required Object refs}) => 'Aktivitelerinize ulaşılamadı, bu yüzden ${refs} dışarıda bırakıldı — o bağlantıyı tekrar deneyin';
	@override String askTitle({required Object sender}) => '${sender} uygulamasından bağlantı';
	@override String get askTitleUnknown => 'Başka bir uygulamadan bağlantı';
	@override String askTune({required Object where}) => 'Telsiz ${where} frekansına ayarlansın mı?';
	@override String askQso({required Object calls}) => '${calls} için temas bilgileri doldurulsun mu?';
	@override String askQsoTuned({required Object calls, required Object where}) => '${calls} için temas bilgileri doldurulsun ve telsiz ${where} frekansına ayarlansın mı?';
	@override String askOperation({required Object refs}) => 'Gerekirse yeni bir tane başlatılarak ${refs} için operasyon açılsın mı?';
	@override String get askJoin => 'Bu bağlantının ait olduğu paylaşılan operasyona katılma isteği gönderilsin mi?';
	@override String askRemember({required Object sender}) => '${sender} uygulamasından gelen bağlantılar için bir daha sorma';
	@override String get askRememberUnknown => 'Başka uygulamalardan gelen bağlantılar için bir daha sorma';
	@override String get allow => 'İzin Ver';
	@override String get deny => 'Reddet';
}

// Path: confirmDevice
class _Translations$confirmDevice$tr extends Translations$confirmDevice$en {
	_Translations$confirmDevice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bir Cihazı Onayla';
	@override String get codePrompt => 'Bu hesaba katılmak isteyen cihazda gösterilen kodu girin.';
	@override String get code => 'Kod';
	@override String get lookUp => 'Sorgula';
	@override String get codeNotFound => 'Bu kodla eşleşen istek yok. Kodların süresi 10 dakika sonra dolar — diğer cihazdan yeni bir kod isteyin.';
	@override String get linkExpired => 'Bu bağlantının süresi doldu. Diğer cihazdan yeni bir QR kodu göstermesini isteyin.';
	@override String areYouSure({required Object device}) => '${device} bu hesaba bağlansın mı?';
	@override String get unnamedDevice => 'adsız bir cihaz';
	@override String get grantWarning => 'Bu hesaptaki her operasyonu ve QSO\'yu okuyabilecek ve değiştirebilecek.';
	@override String get needsSyncTitle => 'Bu cihaz henüz senkronize olmuyor';
	@override String get needsSyncText => 'Başka bir cihazı kabul edebilmesi için Ham2K Log Filer senkronizasyonunu açın ve bu cihazı bir hesaba bağlayın.';
	@override String get malformedRequest => 'Senkronizasyon sunucusu bu uygulamanın okuyamadığı bir istek gönderdi. Diğer cihazdan tekrar denemesini isteyin.';
	@override String get linkIt => 'Cihazı Bağla';
}

// Path: switchAccounts
class _Translations$switchAccounts$tr extends Translations$switchAccounts$en {
	_Translations$switchAccounts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Henüz hesap ayrıntısı yok';
	@override String get currentAccount => 'Mevcut hesap';
	@override String get otherAccounts => 'Diğer hesaplar';
	@override String get linkToAnother => 'Başka bir hesaba bağla';
	@override String get linkWithSibling => 'Başka bir Ham2K uygulamasıyla bağla';
	@override String get linkWithPolo => 'Eski sürümdeki hesapla bağla';
	@override String get linkWithSiblingDescription => 'Yüklü başka bir Ham2K uygulamanız var. Orada kullanılan hesapla bağlayın.';
	@override String siblingPrompt({required Object app}) => 'İsteği ${app} içinde onaylayın, ardından buraya geri dönün.';
	@override String openSiblingAgain({required Object app}) => '${app} uygulamasını yeniden aç';
	@override String get siblingNoGrant => 'Olmadı mı? Yeniden açın ya da geri dönüp başka bir yolla bağlayın.';
	@override String siblingOpenFailed({required Object app}) => '${app} açılamadı.';
	@override String siblingLinkRenewed({required Object app}) => 'Bağlantının süresi doldu ve yenisi hazır — ${app} uygulamasını yeniden açın.';
	@override String get tryAgain => 'Tekrar dene';
	@override String get linkWithQr => 'QR koduyla bağla';
	@override String get linkWithQrDescription => 'Hesabı zaten kullanan bir cihazdan tarayın';
	@override String get linkWithEmail => 'E-posta adresiyle bağla';
	@override String get linkWithEmailDescription => 'Bir kod veya e-posta bağlantısıyla onaylayın';
	@override String get enterEmailPrompt => 'Bu cihazın kullanmasını istediğiniz hesabın e-posta adresini girin.';
	@override String get emailAddress => 'E-posta adresi';
	@override String get linkAccount => 'Hesabı bağla';
	@override String get copiedCode => 'Kod panoya kopyalandı';
	@override String get copyCode => 'Kodu kopyala';
	@override String codePrompt({required Object email}) => '${email} ile zaten bağlı bir cihazda Ham2K uygulamasını açın ve isteği onaylamak için bu kodu girin:';
	@override String get waitingForConfirmation => 'Onay bekleniyor…';
	@override String get sendEmailInstead => 'Bunun yerine onay e-postası gönder';
	@override String emailSent({required Object email}) => '${email} adresine bir e-posta gönderildi. Bu cihazı bağlamak için e-postayı açıp isteği onaylayın.';
	@override String get resendEmail => 'E-postayı yeniden gönder';
	@override String get qrPrompt => 'Bu QR kodunu, istediğiniz hesaba zaten bağlı bir cihazdan tarayın — örneğin telefonunuzdaki bir Ham2K uygulamasıyla.';
	@override String get serverUnreachable => 'Senkronizasyon sunucusuna ulaşılamadı. Daha sonra tekrar deneyin.';
	@override String get emailRequired => 'Bağlamak için bir e-posta adresi girin.';
	@override String noAccountForEmail({required Object email}) => '${email} için hesap bulunamadı.';
	@override String serverRejected({required Object error}) => 'Senkronizasyon sunucusu isteği reddetti: ${error}';
	@override String get noLinkCode => 'Senkronizasyon sunucusu bir bağlantı kodu döndürmedi. Daha sonra tekrar deneyin.';
	@override String get noConfirmationCode => 'Senkronizasyon sunucusu bir onay kodu göndermedi. Daha sonra tekrar deneyin.';
	@override String get switchNotAccepted => 'Bu hesap geçişi kabul etmedi. Bunun yerine bir e-posta adresiyle bağlamayı deneyin.';
	@override String get requestFailed => 'Senkronizasyon sunucusuyla iletişimde bir şeyler ters gitti. Daha sonra tekrar deneyin.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} QSO',
		other: '${count} QSO',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} operasyon',
		other: '${count} operasyon',
	);
}

// Path: qsonImport
class _Translations$qsonImport$tr extends Translations$qsonImport$en {
	_Translations$qsonImport$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSON Operasyonu İçe Aktar';
	@override String get description => 'Geliştirici Modu\'nun burada veya PoLo\'da dışa aktardığı türden bir QSON dosyasından yeni bir operasyon oluşturun.';
	@override String importing({required Object filename}) => '${filename} içe aktarılıyor…';
	@override String failed({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}';
	@override String pickerFailed({required Object error}) => 'İçe aktarılacak dosya açılamadı: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} UTF-8 metin değil, dolayısıyla bir QSON dosyası değil';
	@override String notJson({required Object filename}) => '${filename} bir JSON dosyası değil, dolayısıyla bir QSON dosyası değil';
	@override String notOperation({required Object filename}) => '${filename} bir QSON operasyonu içermiyor';
	@override String get busy => 'Zaten bir içe aktarma çalışıyor. Başka birini başlatmadan önce bitmesini bekleyin.';
}

// Path: adifImport
class _Translations$adifImport$tr extends Translations$adifImport$en {
	_Translations$adifImport$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'ADIF\'ten QSO İçe Aktar';
	@override String reading({required Object filename}) => '${filename} okunuyor…';
	@override String comparing({required Object filename}) => '${filename} önceki içe aktarmalarla karşılaştırılıyor…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} kayıt',
		other: '${formatted} kayıt',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${total} kayıt, ${unique} benzersiz QSO',
		other: '${total} kayıt, ${unique} benzersiz QSO',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesi zaten logunuzda',
		other: '${formatted} tanesi zaten logunuzda',
	);
	@override String importedBefore({required Object date}) => 'Bu dosya ${date} tarihinde zaten içe aktarılmıştı';
	@override String get downloadCopy => 'İndir';
	@override String copyUnavailable({required Object filename}) => '${filename} dosyasının kopyası indirilemedi.';
	@override String noCopyKept({required Object filename}) => '${filename} dosyasının kopyası saklanmıyor.';
	@override String copySaved({required Object location}) => '${location} konumuna kaydedildi';
	@override String copySavedNamed({required Object names}) => '${names} kaydedildi';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesi logunuzdan silinmiş, bu yüzden yeniden içe aktarılmıyor',
		other: '${formatted} tanesi logunuzdan silinmiş, bu yüzden yeniden içe aktarılmıyor',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} QSO hangi çağrı işaretiyle yapıldığını belirtmiyor',
		other: '${formatted} QSO hangi çağrı işaretiyle yapıldığını belirtmiyor',
	);
	@override String get stationCallLabel => 'Şu çağrı işaretiyle içe aktar';
	@override String get stationCallConfirm => 'Devam et';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesi içe aktarılacak',
		other: '${formatted} tanesi içe aktarılacak',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} yeni temas',
		other: '${formatted} yeni temas',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesi mevcut bir temasla birleşecek',
		other: '${formatted} tanesi mevcut temaslarla birleşecek',
	);
	@override String get showChanges => 'Değişiklikleri göster';
	@override String get hideChanges => 'Değişiklikleri gizle';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(boş)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} boş alan dolduruldu',
		other: '${formatted} boş alan dolduruldu',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 've ${count} temas daha',
		other: 've ${formatted} temas daha',
	);
	@override String get noReplacements => 'Logunuzdaki hiçbir değerin üzerine yazılmıyor';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesi içe aktarılamaz (çağrı işareti yok)',
		other: '${formatted} tanesi içe aktarılamaz (çağrı işareti yok)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesinin daha yakından incelenmesi gerekiyor',
		other: '${formatted} tanesinin daha yakından incelenmesi gerekiyor',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} temas için referanslar ve onaylar okunamadı',
		other: '${formatted} temas için referanslar ve onaylar okunamadı',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} temas için ${programs} referansları veya onayları eksik olabilir',
		other: '${formatted} temas için ${programs} referansları veya onayları eksik olabilir',
	);
	@override String get stackingTypesUnknown => 'Birleştirilen temaslar bir referansı kaybedebilir — aktiviteler hangi türlerin birlikte sayılabildiğini bildiremedi. Bunu önlemek için iptal edip yeniden deneyin.';
	@override String get nothingToImport => 'Bu dosyada içe aktarılabilecek bir şey yok';
	@override String get confirm => 'İçe Aktar';
	@override String importing({required Object filename}) => '${filename} içe aktarılıyor…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${filename} dosyasından ${count} temas içe aktarıldı',
		other: '${filename} dosyasından ${formatted} temas içe aktarıldı',
	);
	@override String failed({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}';
	@override String notAdif({required Object filename}) => '${filename} bir ADIF dosyasına benzemiyor';
	@override String get needsManage => 'Bu paylaşılan operasyona yalnızca sahibi veya bir yöneticisi dosya içe aktarabilir';
	@override String get needsAccountManage => 'Bu hesaba yalnızca sahibi veya bir yöneticisi dosya içe aktarabilir';
	@override String stationWarning({required Object calls, required Object station}) => 'Uyarı: bu ADIF\'te ${calls} çağrılarına ait QSO\'lar var, ancak devam ederseniz ${station} olarak içe aktarılacaklar.';
	@override String get stationCallJoin => ' ve ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} tanesinin tarihi yok ve içe aktarılamaz',
		other: '${formatted} tanesinin tarihi yok ve içe aktarılamaz',
	);
	@override String activationFound({required Object refs}) => 'Bu dosya ${refs} aktivasyonunu kaydediyor.';
	@override String get addActivation => 'Bu operasyona ekle';
	@override String recordFailed({required Object filename}) => '${filename} dosyasının içe aktarıldığına dair kayıt saklanamadı, bu yüzden dosyayı yeniden içe aktarırsanız daha önce içe aktarıldığı söylenmeyecek.';
	@override String shortfall({required Object planned, required Object written}) => '${planned} kayıttan yalnızca ${written} tanesi uygulanabildi — siz karar verirken log değişti.';
	@override String get busy => 'Zaten bir içe aktarma çalışıyor. Başka birini başlatmadan önce bitmesini bekleyin.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} dosyasında ${limit} QSO\'dan fazla var; bir operasyon tek seferde en fazla bu kadarını içe aktarabilir.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} dosyasında ${limit} QSO\'dan fazla var. Bir operasyona ADIF içe aktarmak, büyük bir logu getirmek için değil, birkaç QSO eklemek içindir — bunun için Loglar görünümünü kullanın. Eminseniz geliştirici modu yine de içe aktarmanıza izin verir.';
	@override String get importAnyway => 'Yine de içe aktar';
}

// Path: offline
class _Translations$offline$tr extends Translations$offline$en {
	_Translations$offline$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'İnternet: ÇEVRİMDIŞI';
	@override String get statusOnline => 'İnternet: bağlı';
	@override String get noRoute => 'Hiç ağ bağlantısı yok.';
	@override String get unreachable => 'Ağ açık, ancak hiçbir sunucu yanıt vermiyor — çoğu zaman bir tarayıcıda bekleyen bir giriş sayfasının işareti.';
	@override String get reachable => 'Tüm hizmetler beklendiği gibi yanıt veriyor.';
	@override String get whatStops => 'Sorgular, spotlar ve veri dosyaları duraklatıldı. Loglama ve yakındaki cihazlarla senkronizasyon devam ediyor.';
	@override String get servicesTitle => 'Hizmetler';
	@override String get noServices => 'Henüz hiçbir hizmet durum bildirmedi.';
	@override String lastSuccess({required Object when}) => 'Son yanıt ${when} önce';
	@override String get neverSucceeded => 'Henüz yanıt vermedi';
	@override String nextAttempt({required Object when}) => 'Sonraki deneme ${when} sonra';
	@override String get nextAttemptNow => 'Sonraki deneme zamanı geldi';
	@override String get retry => 'Şimdi tekrar dene';
	@override String get retrying => 'Deneniyor…';
	@override String get retryReached => 'Yeniden çevrimiçi.';
	@override String get retryUnreachable => 'Hâlâ yanıt yok.';
	@override String get retryNotAttempted => 'Şu anda gönderilecek bir şey yok.';
	@override String get retryThrottled => 'Az önce denendi — biraz bekleyin.';
	@override String get retryDisabled => 'Senkronizasyon kapalı, bu yüzden yoklama yapılacak bir şey yok.';
	@override String get syncService => 'Ham2K LoFi senkronizasyonu';
	@override String get retryInFlight => 'Zaten deneniyor — bekleyin.';
}

// Path: exportSettings
class _Translations$exportSettings$tr extends Translations$exportSettings$en {
	_Translations$exportSettings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Tüm dışa aktarımlar için temel ayarlar; referans aktiviteleri ve diğer aktiviteler için ayrı dosya adı ve başlık şablonlarıyla. Her dışa aktarma türü kendi varsayılanlarını veya özel ayarlarını sağlayabilir.';
	@override String get referenceActivities => 'Referans Aktiviteleri';
	@override String get otherActivities => 'Diğer Aktiviteler';
	@override String get adifFields => 'ADIF Alanları';
	@override String get loadFailed => 'Dışa aktarma ayarları yüklenemedi.';
	@override String get retry => 'Tekrar dene';
	@override String get compactFileNamesDescriptionOn => 'Kısa dosya adları kullanılıyor, örneğin N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Açıklayıcı dosya adları kullanılıyor, örneğin 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'ADIF dosyalarına adlar, adresler, e-postalar, notlar ve kesin konumlar dahil ediliyor.';
	@override String get includePrivateDataDescriptionOff => 'Adlar, adresler, e-postalar ve notlar çıkarılıyor; konumlar altı karakterli grid\'lerle sınırlanıyor.';
	@override String get includeLookupDataDescriptionOn => 'Çağrı işareti sorgu hizmetlerinden gelen bilgiler dahil ediliyor.';
	@override String get includeLookupDataDescriptionOff => 'Çağrı işareti sorgu hizmetlerinden gelen bilgiler çıkarılıyor; elle girilen değerler korunuyor.';
	@override String get customTemplatesDescriptionOn => 'Özel şablonlarınız etkin ve aşağıda düzenlenebilir.';
	@override String get customTemplatesDescriptionOff => 'Varsayılan şablonlar etkin. Özel şablonlarınız daha sonra için saklanıyor.';
	@override String get type => 'Dışa aktarma türü';
	@override String get defaults => 'Varsayılanlar';
	@override String get includeLookupData => 'Sorgu verilerini dahil et';
	@override String get customTemplates => 'Özel şablonlar';
	@override String get filenameTemplate => 'Dosya adı şablonu';
	@override String get compactFilenameTemplate => 'Kısa dosya adı şablonu';
	@override String get titleTemplate => 'Başlık şablonu';
	@override String get adifNotesTemplate => 'ADIF QSO Notları';
	@override String get adifCommentTemplate => 'ADIF QSO Yorumları';
	@override String get adifQslMessageTemplate => 'ADIF QSL Mesajı';
	@override String get shared => 'Ayarlar, bu dışa aktarma türünü kullanan her uzantıya uygulanır.';
}

// Path: templateEditor
class _Translations$templateEditor$tr extends Translations$templateEditor$en {
	_Translations$templateEditor$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Önizleme:';
	@override String get reset => 'Sıfırla';
	@override String get docs => 'Şablon Belgeleri';
	@override String get preview => 'Örnek önizleme';
	@override String get reference => 'Şablon referansı';
	@override String get attributes => 'Mevcut Öznitelikler';
	@override String get filters => 'Filtreler';
	@override String get flowControl => 'Akış Kontrolü';
	@override String get unavailable => 'Uzantılar hazır olana kadar önizleme kullanılamaz.';
	@override String get empty => '(boş çıktı)';
}

// Path: fileOpen
class _Translations$fileOpen$tr extends Translations$fileOpen$en {
	_Translations$fileOpen$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Dosyanızı buraya bırakın';
	@override String chooseTitle({required Object filename}) => '${filename} dosyasını aç';
	@override String cannotOpen({required Object filename}) => '${filename} açılamıyor';
	@override String get cannotOpenDetail => 'Bu dosyanın içeriğini tanımıyoruz';
	@override String get installExtension => 'Uzantıyı yükle';
	@override String get importKeyboardShortcuts => 'Klavye kısayolu seti olarak içe aktar';
	@override String get importCwMessages => 'CW mesaj seti olarak içe aktar';
	@override String get importVoiceMessages => 'Sesli mesaj seti olarak içe aktar';
	@override String get importTheme => 'Tema olarak içe aktar';
	@override String get importIntoLogs => 'Loglar görünümüne içe aktar';
	@override String importInto({required Object name}) => '${name} içine aktar';
	@override String get importAsOperation => 'Yeni operasyon olarak içe aktar';
	@override String importLayoutInto({required Object view}) => '${view} düzeni olarak içe aktar';
	@override String get importChaseClaims => 'Avlama görünümüne içe aktar';
}

// Path: sharedOperations
class _Translations$sharedOperations$tr extends Translations$sharedOperations$en {
	_Translations$sharedOperations$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Paylaşılan bir operasyona katıldınız';
	@override String joinedFor({required Object owner}) => '${owner} tarafından paylaşılan bir operasyona katıldınız';
	@override String get asked => 'Katılma isteği gönderdiniz. Sahibi veya bir yönetici karar verecek';
	@override String askedTo({required Object title, required Object owner}) => '${title} operasyonuna katılma isteği gönderdiniz. ${owner} veya bir yönetici karar verecek';
	@override String get unknownCode => 'Bu katılım koduna sahip paylaşılan operasyon yok';
	@override String get removed => 'Bu cihaz o operasyondan çıkarıldı';
	@override String get rateLimited => 'Çok fazla deneme. Daha sonra tekrar deneyin';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Çok fazla deneme. ${count} dakika sonra tekrar deneyin',
		other: 'Çok fazla deneme. ${count} dakika sonra tekrar deneyin',
	);
	@override String get ownOperation => 'Bu sizin operasyonlarınızdan biri';
	@override String get unexpected => 'Katılınamadı: yanıt anlaşılamadı';
	@override String get noAccount => 'Paylaşılan bir operasyona katılmak için Ayarlar\'dan senkronizasyonu açın';
	@override String failed({required Object error}) => 'Katılınamadı: ${error}';
	@override String get unavailable => 'Katılmak için senkronizasyon sunucusuna ulaşılamadı';
	@override String get noNearby => 'Yakında bu katılım koduna sahip cihaz yok ve senkronizasyon sunucusuna ulaşılamıyor';
	@override String request({required Object call}) => '${call} katılmak istiyor';
	@override String requestTo({required Object call, required Object title}) => '${call}, ${title} operasyonuna katılmak istiyor';
	@override String get requestOpen => 'Aç';
	@override String joinedTo({required Object title}) => '${title} operasyonuna katıldınız';
	@override String declinedFor({required Object owner}) => '${owner} tarafından paylaşılan operasyona katılma isteğiniz reddedildi';
	@override String get declined => 'Paylaşılan bir operasyona katılma isteğiniz reddedildi';
	@override String recoverFrom({required Object title, required Object device}) => '${title}, ${device} cihazından kurtarılsın mı?';
	@override String recoverAnyFrom({required Object device}) => 'Paylaşılan operasyonunuz ${device} cihazından kurtarılsın mı?';
	@override String get recover => 'Kurtar';
	@override String get recoverLater => 'Şimdi değil';
	@override late final _Translations$sharedOperations$proposed$tr proposed = _Translations$sharedOperations$proposed$tr._(_root);
	@override late final _Translations$sharedOperations$ended$tr ended = _Translations$sharedOperations$ended$tr._(_root);
	@override String get noAnswer => 'Bu katılım koduna sahip yakındaki cihaz yanıt vermedi. Tekrar deneyin';
	@override late final _Translations$sharedOperations$refused$tr refused = _Translations$sharedOperations$refused$tr._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$tr extends Translations$diagInfo$en {
	_Translations$diagInfo$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tanılama Bilgileri';
	@override String get gathering => 'Tanılama bilgileri toplanıyor…';
	@override String get copy => 'Kopyala';
	@override String get copied => 'Tanılama bilgileri panoya kopyalandı';
	@override String get send => 'Sunucuya gönder';
	@override String get sent => 'Gönderildi. Teşekkürler!';
	@override String get notSent => 'Bu build rapor gönderemez. Metni kopyalayıp bize kendiniz gönderin';
	@override String get sendFailed => 'Gönderilemedi. Metni kopyalayıp bize kendiniz gönderin';
	@override String get offline => 'Çevrimdışısınız. Metni kopyalayıp bize kendiniz gönderin';
	@override String get copyFailed => 'Kopyalanamadı. Metni seçip kendiniz kopyalayın';
}

// Path: wrapped
class _Translations$wrapped$tr extends Translations$wrapped$en {
	_Translations$wrapped$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get close => 'Wrapped\'i kapat';
	@override String get previous => 'Önceki slayt';
	@override String get next => 'Sonraki slayt';
	@override String shareMessage({required Object year}) => 'Ham2K Power Logger ile havada geçen ${year} yılım #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Slayt paylaşılamadı. Tekrar deneyin.';
	@override String saveFailed({required Object error}) => 'Slayt kaydedilemedi: ${error}';
	@override String get copyFailed => 'Görüntü panoya kopyalanamadı. Tekrar deneyin.';
	@override late final _Translations$wrapped$footer$tr footer = _Translations$wrapped$footer$tr._(_root);
	@override late final _Translations$wrapped$intro$tr intro = _Translations$wrapped$intro$tr._(_root);
	@override late final _Translations$wrapped$totals$tr totals = _Translations$wrapped$totals$tr._(_root);
	@override late final _Translations$wrapped$bandsModes$tr bandsModes = _Translations$wrapped$bandsModes$tr._(_root);
	@override late final _Translations$wrapped$activations$tr activations = _Translations$wrapped$activations$tr._(_root);
	@override late final _Translations$wrapped$hunting$tr hunting = _Translations$wrapped$hunting$tr._(_root);
	@override String programRefs({required Object program, required Object unit}) => '${program} ${unit}';
	@override late final _Translations$wrapped$programs$tr programs = _Translations$wrapped$programs$tr._(_root);
	@override late final _Translations$wrapped$people$tr people = _Translations$wrapped$people$tr._(_root);
	@override late final _Translations$wrapped$dxcc$tr dxcc = _Translations$wrapped$dxcc$tr._(_root);
	@override late final _Translations$wrapped$map$tr map = _Translations$wrapped$map$tr._(_root);
	@override late final _Translations$wrapped$distance$tr distance = _Translations$wrapped$distance$tr._(_root);
	@override late final _Translations$wrapped$time$tr time = _Translations$wrapped$time$tr._(_root);
	@override late final _Translations$wrapped$endings$tr endings = _Translations$wrapped$endings$tr._(_root);
	@override late final _Translations$wrapped$support$tr support = _Translations$wrapped$support$tr._(_root);
	@override late final _Translations$wrapped$notice$tr notice = _Translations$wrapped$notice$tr._(_root);
	@override late final _Translations$wrapped$settingsRow$tr settingsRow = _Translations$wrapped$settingsRow$tr._(_root);
}

// Path: common.list
class _Translations$common$list$tr extends Translations$common$list$en {
	_Translations$common$list$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} ve ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$tr extends Translations$home$nav$en {
	_Translations$home$nav$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operasyonlar';
	@override String get chase => 'Avlama';
	@override String get logs => 'Loglar';
	@override String get maps => 'Haritalar';
	@override String get settings => 'Ayarlar';
}

// Path: home.panels
class _Translations$home$panels$tr extends Translations$home$panels$en {
	_Translations$home$panels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operasyon Listesi';
	@override String get operationsDescription => 'Operasyonlarınız, en yenisi en üstte.';
	@override String get version => 'Mevcut Sürüm';
	@override String get versionDescription => 'Ham2K logosu, bu uygulamanın adı ve çalıştırdığınız build.';
}

// Path: home.logs
class _Translations$home$logs$tr extends Translations$home$logs$en {
	_Translations$home$logs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loglar';
	@override String get titleFor => 'Loglar:';
	@override String get emptyCallsigns => 'Henüz loglanmış QSO yok';
	@override String emptyQsos({required Object call}) => '${call} için QSO yok';
	@override String get mapNoSelection => 'Haritada görmek için bir QSO seçin';
	@override String get searchHint => 'Çağrı işareti veya ad ara';
	@override String get noSearchMatches => 'Aramanızla eşleşen QSO yok';
	@override String get readFailed => 'Bu log okunamadı';
	@override String get refreshFailed => 'Bu log yenilenemedi, bu yüzden en son okunduğu hâliyle gösteriliyor';
	@override String get exportStale => 'Bu log yenilenemedi, dışa aktarma o zamandan beri değişenleri içermez';
	@override late final _Translations$home$logs$unreadable$tr unreadable = _Translations$home$logs$unreadable$tr._(_root);
	@override String get titleAll => 'Tüm Loglar';
	@override String get allCallsigns => 'Tüm çağrı işaretleri';
	@override String get noOperation => 'Bir operasyona ait değil';
	@override String get unsavedTitle => 'Kaydedilmemiş değişiklikler';
	@override String get unsavedBody => 'Bu QSO\'da kaydetmediğiniz değişiklikler var.';
	@override String get pendingDeleteBody => 'Bu QSO silinmek üzere işaretlendi.';
	@override String get editGone => 'Kaydedilmedi: o QSO artık bu logda değil.';
	@override String get discard => 'At';
	@override late final _Translations$home$logs$sheet$tr sheet = _Translations$home$logs$sheet$tr._(_root);
	@override late final _Translations$home$logs$groupBy$tr groupBy = _Translations$home$logs$groupBy$tr._(_root);
	@override late final _Translations$home$logs$period$tr period = _Translations$home$logs$period$tr._(_root);
	@override late final _Translations$home$logs$periodTitle$tr periodTitle = _Translations$home$logs$periodTitle$tr._(_root);
	@override late final _Translations$home$logs$columns$tr columns = _Translations$home$logs$columns$tr._(_root);
	@override late final _Translations$home$logs$imports$tr imports = _Translations$home$logs$imports$tr._(_root);
	@override late final _Translations$home$logs$qsl$tr qsl = _Translations$home$logs$qsl$tr._(_root);
	@override late final _Translations$home$logs$panels$tr panels = _Translations$home$logs$panels$tr._(_root);
	@override late final _Translations$home$logs$import$tr import = _Translations$home$logs$import$tr._(_root);
	@override late final _Translations$home$logs$review$tr review = _Translations$home$logs$review$tr._(_root);
}

// Path: chase.station
class _Translations$chase$station$tr extends Translations$chase$station$en {
	_Translations$chase$station$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avlama İstasyonu';
	@override String get stationLabel => 'İstasyon: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Konum yok';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$tr extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get today => 'bugün';
	@override String get thisWeek => 'bu hafta';
	@override String get last14Days => 'son 14 günde';
	@override String get thisMonth => 'bu ay';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$tr extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Bugünün istatistikleri';
	@override String get thisWeek => 'Bu haftanın istatistikleri';
	@override String get last14Days => 'Son 14 günün istatistikleri';
	@override String get thisMonth => 'Bu ayın istatistikleri';
}

// Path: chase.period
class _Translations$chase$period$tr extends Translations$chase$period$en {
	_Translations$chase$period$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Bugün';
	@override String get thisWeek => 'Bu Hafta';
	@override String get last14Days => 'Son 14 Gün';
	@override String get thisMonth => 'Bu Ay';
}

// Path: chase.goals
class _Translations$chase$goals$tr extends Translations$chase$goals$en {
	_Translations$chase$goals$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avlama Hedefleri';
	@override String remove({required Object name}) => '${name} avlamayı bırak';
	@override String get extensionsTitle => 'Diğer avlama programları';
	@override String setSetting({required Object label}) => '${label} ayarla';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} bir grid karesi değil';
}

// Path: chase.panels
class _Translations$chase$panels$tr extends Translations$chase$panels$en {
	_Translations$chase$panels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO\'lar';
	@override String get loggingDescription => 'Dönem içinde avlanan QSO\'ların üstünde loglama kontrolleri.';
	@override String get info => 'Bilgi';
	@override String get infoDescription => 'Loglanan çağrı işareti veya dönemin istatistikleri.';
	@override String get spots => 'Spotlar';
	@override String get spotsDescription => 'Havada spotlanmış, avlanmaya hazır istasyonlar.';
	@override String get map => 'Harita';
	@override String get mapDescription => 'Dönemin QSO\'ları ve loglanan istasyon.';
}

// Path: chase.claims
class _Translations$chase$claims$tr extends Translations$chase$claims$en {
	_Translations$chase$claims$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get checking => 'QSO\'lar avlama için kontrol ediliyor';
	@override String rebuilding({required Object program}) => 'Log ${program} için kontrol ediliyor';
	@override String progress({required Object total, required Object done}) => '${total} QSO\'dan ${done} tanesi';
}

// Path: chase.notice
class _Translations$chase$notice$tr extends Translations$chase$notice$en {
	_Translations$chase$notice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Yeni ${program}';
	@override String newRefGuess({required Object program}) => 'Muhtemelen yeni ${program}';
	@override String newBand({required Object program}) => 'Yeni ${program} bandı';
	@override String newBandGuess({required Object program}) => 'Muhtemelen yeni ${program} bandı';
	@override String newMode({required Object program}) => 'Yeni ${program} modu';
	@override String newModeGuess({required Object program}) => 'Muhtemelen yeni ${program} modu';
	@override String unconfirmed({required Object program}) => '${program} onaylanmamış';
	@override String programGuess({required Object notice}) => 'Muhtemelen ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$tr extends Translations$chase$alerts$en {
	_Translations$chase$alerts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uyarılar';
	@override String get newRef => 'Yeni referans';
	@override String get newBand => 'Yeni bant';
	@override String get newMode => 'Yeni mod';
	@override String get unconfirmed => 'Onaylanmamış';
}

// Path: chase.imports
class _Translations$chase$imports$tr extends Translations$chase$imports$en {
	_Translations$chase$imports$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => '${label} içe aktar';
	@override String pickTitle({required Object file}) => '${file} dosyasını şu olarak içe aktar';
	@override String done({required Object file, required Object count, required Object program}) => '${file} dosyasından ${count} ${program} kaydı içe aktarıldı';
	@override String doneSkipped({required Object file, required Object count, required Object program, required Object skipped}) => '${file} dosyasından ${count} ${program} kaydı içe aktarıldı, okunamayan ${skipped} kayıt atlandı';
	@override String nothing({required Object file, required Object program}) => '${file} dosyasında ${program} için içe aktarılabilecek bir şey yok';
	@override String failed({required Object program, required Object file}) => '${program}, ${file} dosyasını okuyamadı';
	@override String unreadable({required Object program, required Object file, required Object skipped}) => '${program}, ${file} dosyasındaki ${skipped} kaydın hiçbirini okuyamadı';
	@override String noProgram({required Object file}) => 'Hiçbir avlama programı ${file} dosyasını içe aktarmıyor';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$tr extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Çevrimiçi sorgulansın mı?';
	@override String get body => 'Bu operasyon için yardımlı çalışma devre dışı. Tüm QSO\'ları sorgulamak, bu seferlik QRZ gibi çevrimiçi hizmetleri kullanacak.';
	@override String bodyRules({required Object rules}) => 'Bu operasyon için yardımlı çalışma, ${rules} kurallarına uymak için devre dışı. Tüm QSO\'ları sorgulamak, bu seferlik QRZ gibi çevrimiçi hizmetleri kullanacak.';
	@override String get action => 'Çevrimiçi Sorgula';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$tr extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Geçersiz çağrı işareti: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Geçersiz çağrı işaretleri: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Şimdiye kadar ${previous} operatörlük yaptı. Yeni temaslar için ${typed} kaydedilecek.';
	@override String operatorNoneSoFar({required Object typed}) => 'Şimdiye kadar operatör kaydedilmedi. Yeni temaslar için ${typed} kaydedilecek.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Bu operasyonda zaten ${calls} tarafından yapılmış temaslar var. ${typed} yalnızca yeni temaslar için kaydedilecek.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${typed} çağrısını önceden loglanmış temasın operatörü olarak da kaydet',
		other: '${typed} çağrısını önceden loglanmış ${count} temasın tümünün operatörü olarak da kaydet',
	);
	@override String get operatorSeveralStations => 'Havada birden fazla istasyon kullanılırken ayrı operatörler desteklenmez';
	@override String get contactsUnreadable => 'Bu operasyonun temasları okunamadı, bu yüzden burada bir çağrı işaretini değiştirmek onları güncellemeyi önermeyecek';
	@override String restampFailed({required Object error}) => 'Önceden loglanmış temaslar güncellenemedi, bu yüzden hiçbir değişiklik yapılmadı: ${error}';
	@override String restampShortfall({required Object planned, required Object written}) => '${planned} temastan ${written} tanesi güncellendi — geri kalanı artık bu operasyonda değil';
}

// Path: operation.tabs
class _Translations$operation$tabs$tr extends Translations$operation$tabs$en {
	_Translations$operation$tabs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO';
	@override String get info => 'BİLGİ';
	@override String get spots => 'SPOTLAR';
	@override String get map => 'HARİTA';
	@override String get qsosPlain => 'QSO\'lar';
	@override String get clock => 'Saat';
	@override String get weather => 'Hava Durumu';
	@override String get website => 'Web Sitesi';
	@override String get remoteScreen => 'Uzak Ekran';
	@override String get solar => 'Güneş';
	@override String get radio => 'Telsiz';
	@override String get summaries => 'Operasyon Özetleri';
}

// Path: operation.positions
class _Translations$operation$positions$tr extends Translations$operation$positions$en {
	_Translations$operation$positions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Bu operasyonu paylaşan başka bir çalışma pozisyonu henüz yok.';
	@override String positionLabel({required Object number}) => 'Poz: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Başka bir pozisyon';
	@override String get thisDevice => 'Bizim çalışma pozisyonumuz';
	@override String get nameIn => ' — ';
	@override String get panelTitle => 'Pozisyonlar';
	@override String get panelDescription => 'Bu operasyonu paylaşan her çalışma pozisyonunun şu anda ne logladığı.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$tr extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Duraklatıldı';
	@override String pausedFor({required Object time}) => '${time} süreyle duraklatıldı';
	@override String get completed => 'Operasyon Tamamlandı';
	@override String get start => 'Başlangıcı işaretle';
	@override String get pause => 'Duraklat';
	@override String get continueOperation => 'Devam et';
	@override String get restart => 'Yeniden başlat';
	@override String get exports => 'Dışa Aktarımlar';
	@override String get end => 'Operasyonu bitir';
	@override String get moveFailed => 'Operasyonun durumu değiştirilemedi';
	@override String get started => 'Başladı';
	@override String get restarted => 'Yeniden başladı';
	@override String restartedAfter({required Object name, required Object time}) => '${name}, ${time} sonra';
	@override String get finished => 'Bitti';
	@override String finishedWith({required Object name, required Object time, required Object qsos}) => '${name}, ${time} içinde ${qsos} ile';
	@override String lastExportAgo({required Object time}) => 'Son dışa aktarım\n${time}';
	@override String lastExportOn({required Object date}) => 'Son dışa aktarım tarihi\n${date}';
	@override String get justNow => 'az önce';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} dakika önce',
		other: '${count} dakika önce',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} saat önce',
		other: '${count} saat önce',
	);
}

// Path: operation.menu
class _Translations$operation$menu$tr extends Translations$operation$menu$en {
	_Translations$operation$menu$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'RST alanlarını göster';
	@override String get showStateField => 'Eyalet alanını göster';
	@override String get showGridField => 'Grid alanını göster';
	@override String get showOptionalFields => 'İsteğe bağlı loglama alanlarını göster';
	@override String get includeOurExchange => 'Kendi değişimimizi loglama alanlarına dahil et';
	@override String get showDeletedQsos => 'Silinen QSO\'ları göster';
	@override String get showDeletedOps => 'Silinen operasyonları göster';
	@override String get showQsoNumbers => 'QSO Numaralarını Göster';
	@override String get lookupAllQsos => 'Tüm QSO\'ları sorgula';
	@override String get loggingSettingsTitle => 'Loglama Ayarları';
	@override String get actionsSection => 'Eylemler';
}

// Path: operation.layout
class _Translations$operation$layout$tr extends Translations$operation$layout$en {
	_Translations$operation$layout$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panel Ekle';
	@override String get availableSection => 'Mevcut paneller';
	@override String panelSettings({required Object panel}) => '${panel} ayarları';
	@override String get panelSettingsAction => 'Panel Ayarları';
	@override String get panelImportFile => 'Dosyadan İçe Aktar…';
	@override String get panelExportFile => 'Dosyaya Dışa Aktar…';
	@override String panelFileSaved({required Object location}) => '${location} konumuna kaydedildi';
	@override String panelFileFailed({required Object error}) => 'Dosya kaydedilemedi: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Bu dosya okunamadı: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} bu dosyayı kabul edemedi';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel}, ${entry} işlemini yapamadı';
	@override String panelSettingsFailed({required Object panel}) => '${panel} ayarlarını saklayamadı';
	@override String get viewName => 'Operasyon Görünümü';
	@override String get viewOptions => 'Görünüm düzeni seçenekleri';
	@override String get viewTitleBuiltIn => 'Bu görünüm uygulamaya yerleşiktir, adı da öyle';
	@override String get resetOptions => 'Varsayılanları Geri Yükle';
	@override String get removePane => 'Kaldır';
	@override String resetPaneConfirm({required Object panel}) => '${panel} varsayılanlarına döndürülsün mü?';
	@override String get resetPaneConfirmBody => 'Başlığı, üst bilgisi ve boyutu varsayılanlara döner. Düzenin geri kalanı olduğu gibi kalır.';
	@override String get resetViewConfirm => 'Bu görünüm varsayılan düzenine döndürülsün mü?';
	@override String get resetViewConfirmBody => 'Paneller varsayılan yerleşimine döner; görünümün ve her panelin seçenekleri de varsayılanlara döner.';
	@override String paneOptionsTitle({required Object panel}) => '${panel} Düzen Ayarları';
	@override String get paneTitle => 'Başlık';
	@override String get paneShowHeader => 'Üst bilgiyi göster';
	@override String get paneShowHeaderTabset => 'Bu bölme bir grubu paylaştığı sürece her zaman gösterilir — diğerlerine üst bilgiden ulaşılır';
	@override String get paneInherit => 'Uygulamayla aynı';
	@override String get searchHint => 'Panellerde ara';
	@override String get noPanelsMatch => 'Aramanızla eşleşen panel yok.';
	@override String get nothingToAdd => 'Bu görünümde zaten tüm olası paneller var';
	@override String addPanel({required Object panel}) => '${panel} ekle';
	@override String showPreview({required Object panel}) => '${panel} önizlemesi';
	@override String missingExtension({required Object name}) => '"${name}" uzantısı eksik';
	@override String get missingExtensionEnable => 'Etkinleştir';
	@override String get missingExtensionInstall => 'Yükle…';
	@override String get missingExtensionWontRun => 'Bu sürüm çalışmaz. Ayarlar › Uzantılar bölümünden güncelleyin.';
	@override String get missingExtensionUnavailable => 'Bu uygulamada mevcut değil';
	@override String get missingExtensionNotInCatalog => 'Katalogda yok';
	@override String get missingExtensionCatalogUnreachable => 'Kataloğa ulaşılamadı. Tekrar deneyin';
	@override String get missingExtensionFailed => 'Bu işe yaramadı. Tekrar deneyin';
	@override String get previewUnavailable => 'Bu panelin önizleme görüntüsü gösterilemedi.';
	@override String get nestedPaneTitle => 'Diğer';
	@override late final _Translations$operation$layout$layouts$tr layouts = _Translations$operation$layout$layouts$tr._(_root);
	@override String get editLayout => 'Düzeni Düzenle';
	@override String get editingLayout => 'Düzen Düzenleniyor';
	@override String get editingLayoutShort => 'Düzenleniyor';
	@override String get revertLayout => 'Düzen değişikliklerini at';
	@override String get done => 'Tamamlandı';
	@override String get layoutUnreadableTitle => 'Düzen okunamadı';
	@override String get layoutUnreadableBody => 'Kayıtlı düzeniniz okunamadı, bu yüzden yerine varsayılan yerleşim gösteriliyor. Siz saklamayı seçene kadar orijinalinizin üzerine kaydedilmez.';
	@override String get layoutUnreadableAction => 'Bu düzeni kullan';
	@override String panelRenderFailed({required Object panel}) => '${panel} görüntülenemedi';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} görüntülenemedi: ${max} karakterden fazla gönderdi';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} görüntülenemedi: çizimi ${max} öğeden fazla içeriyor';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} görüntülenemedi: çizimi ${max} seviyeden derin iç içe geçiyor';
	@override String panelNotArtwork({required Object panel}) => '${panel} görüntülenemedi: çizimi kendi başına bütün değil';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesi ${max} katmandan fazla içeriyor';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesi ${max} kontrolden fazla içeriyor';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesinin bir kısmı ${max} girdiden fazla içeriyor';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} görüntülenemedi: bir sahne metni ${max} karakterden uzun';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} görüntülenemedi: düzeni ${max} seviyeden derin iç içe geçiyor';
	@override String get panelRenderRetry => 'Tekrar dene';
	@override String get panelActionFailed => 'Bu panel eylemi başarısız oldu. Tekrar deneyin.';
	@override late final _Translations$operation$layout$panels$tr panels = _Translations$operation$layout$panels$tr._(_root);
	@override String get htmlPanelUnsupported => 'Bu panel, bu platformun sağlamadığı bir web görünümü gerektirir';
	@override String get htmlPanelUnsupportedOnWeb => 'Bu panel, web sürümünün sağlayamadığı bir korumalı alan gerektirir';
}

// Path: operation.export
class _Translations$operation$export$tr extends Translations$operation$export$en {
	_Translations$operation$export$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operasyon Dışa Aktarımları';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Operasyon Dışa Aktarımları: ${n} QSO',
		other: 'Operasyon Dışa Aktarımları: ${n} QSO',
	);
	@override String get logTitle => 'Log Dışa Aktarımları';
	@override String get chaseTitle => 'Avlama Dışa Aktarımları';
	@override String get filesTitle => 'Dosya Dışa Aktarımları';
	@override String get cloudSync => 'Ham2K Bulut Senkronizasyonu';
	@override String get syncNow => 'Şimdi Senkronize Et';
	@override String get syncOff => 'Senkronizasyon kapalı';
	@override String syncFailed({required Object error}) => 'Senkronizasyon başarısız: ${error}';
	@override String get syncNotRun => 'Senkronizasyon çalışmadı. Ayarlar\'daki Ham2K Bulut Senkronizasyonu\'nu kontrol edin.';
	@override String get syncedOperation => 'Operasyon senkronize edildi';
	@override String get unsyncedOperation => 'Operasyonda senkronize edilmemiş değişiklikler var';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bu operasyonda ${n} QSO',
		other: 'Bu operasyonda ${n} QSO',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Dışa aktarılacak ${n} QSO',
		other: 'Dışa aktarılacak ${n} QSO',
	);
	@override String get progressTitle => 'Dışa aktarılıyor';
	@override String progressCount({required num count, required Object n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO\'dan ${done} tanesi',
		other: '${n} QSO\'dan ${done} tanesi',
	);
	@override String qsosSynced({required Object total}) => '${total} QSO\'nun tümü senkronize edildi';
	@override String qsosPending({required Object total, required Object pending}) => '${total} QSO\'dan ${pending} tanesi senkronizasyon bekliyor';
	@override String eventsSynced({required Object total}) => '${total} olay işareti senkronize edildi';
	@override String eventsPending({required Object total, required Object pending}) => '${total} olay işaretinden ${pending} tanesi bekliyor';
	@override String get loading => 'Dışa aktarma seçenekleri yükleniyor…';
	@override String get noOptions => 'Mevcut dışa aktarma biçimi yok (uzantı çalışma ortamı hâlâ başlıyor olabilir mi?)';
	@override String get nothingLogged => 'Henüz dışa aktarılacak bir şey yok — bu operasyonda QSO yok.';
	@override String get share => 'Paylaş';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı kaydet',
		other: '${n} dosyayı kaydet',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı paylaş',
		other: '${n} dosyayı paylaş',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı dışa aktar',
		other: '${n} dosyayı dışa aktar',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı indir',
		other: '${n} dosyayı indir',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birleştirilmiş ${n} dosyayı kaydet',
		other: 'Birleştirilmiş ${n} dosyayı kaydet',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı kaydet',
		other: 'Tüm ${n} dosyayı kaydet',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birleştirilmiş ${n} dosyayı paylaş',
		other: 'Birleştirilmiş ${n} dosyayı paylaş',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı paylaş',
		other: 'Tüm ${n} dosyayı paylaş',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birleştirilmiş ${n} dosyayı dışa aktar',
		other: 'Birleştirilmiş ${n} dosyayı dışa aktar',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı dışa aktar',
		other: 'Tüm ${n} dosyayı dışa aktar',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birleştirilmiş ${n} dosyayı indir',
		other: 'Birleştirilmiş ${n} dosyayı indir',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı indir',
		other: 'Tüm ${n} dosyayı indir',
	);
	@override String saveOne({required Object name}) => '${name} dosyasını kaydet';
	@override String shareOne({required Object name}) => '${name} dosyasını paylaş';
	@override String exportOne({required Object name}) => '${name} dosyasını dışa aktar';
	@override String downloadOne({required Object name}) => '${name} dosyasını indir';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı Stash\'e kaydet',
		other: '${n} dosyayı Stash\'e kaydet',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birleştirilmiş ${n} dosyayı Stash\'e kaydet',
		other: 'Birleştirilmiş ${n} dosyayı Stash\'e kaydet',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosyayı Stash\'e kaydet',
		other: 'Tüm ${n} dosyayı Stash\'e kaydet',
	);
	@override String get settingsButton => 'Dışa aktarma ayarları';
	@override String get settingsTitle => 'Dışa Aktarma Ayarları';
	@override late final _Translations$operation$export$compactFileNames$tr compactFileNames = _Translations$operation$export$compactFileNames$tr._(_root);
	@override late final _Translations$operation$export$includePrivateData$tr includePrivateData = _Translations$operation$export$includePrivateData$tr._(_root);
	@override String get resultTitle => 'Dışa aktarma tamamlandı';
	@override String get resultFailedTitle => 'Dışa aktarma başarısız oldu';
	@override String get resultPartialTitle => 'Dışa aktarma eksik kaldı';
	@override String get replaceTitle => 'Mevcut dosyalar değiştirilsin mi?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${names} bu klasörde zaten var. Değiştirilsin mi?',
		other: 'Bu dosyalardan ${count} tanesi bu klasörde zaten var: ${names}. Değiştirilsinler mi?',
	);
	@override String get replaceConfirm => 'Değiştir';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bu dosya oluşturulamadı:',
		other: 'Bu dosyalar oluşturulamadı:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosya ${path} konumuna dışa aktarıldı',
		other: '${n} dosya ${path} konumuna dışa aktarıldı',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosya dışa aktarıldı: ${path}',
		other: '${n} dosya dışa aktarıldı: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosya paylaşıldı',
		other: '${n} dosya paylaşıldı',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosya indirildi',
		other: '${n} dosya indirildi',
	);
	@override String exportFailed({required Object error}) => 'Dışa aktarma başarısız: ${error}';
	@override late final _Translations$operation$export$stash$tr stash = _Translations$operation$export$stash$tr._(_root);
	@override late final _Translations$operation$export$push$tr push = _Translations$operation$export$push$tr._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$tr extends Translations$operation$spots$en {
	_Translations$operation$spots$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Filtrelerinizle eşleşen spot yok';
	@override String get disabledNoLocal => 'Bu operasyon için spotlar devre dışı, elle girilmiş spot yok';
	@override String get disabledLocalOff => 'Bu operasyon için spotlar devre dışı, Ayarlar › Spotlama bölümünden Yerel Spotlar\'ı etkinleştirin';
	@override String error({required Object error}) => 'Spotlar yüklenemedi: ${error}';
	@override String get unknownBand => 'Diğer';
	@override String get auto => 'Otomatik';
	@override String autoValue({required Object value}) => 'Otomatik (Şu anki ${value})';
	@override String valueAuto({required Object value}) => '${value} (Oto)';
	@override String get any => 'Herhangi';
	@override String get allBands => 'Tüm Bantlar';
	@override String get allModes => 'Tüm Modlar';
	@override String get phoneAndCw => 'Telefon ve CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} spot',
		other: '${count} spot',
	);
	@override String spotsCountFiltered({required Object total, required Object count}) => '${total} spottan ${count} tanesi gösteriliyor';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} güncellemeyi görmek için yenileyin',
		other: '${count} güncellemeyi görmek için yenileyin',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} dakika';
	@override String get callsOfNote => 'Not Çağrıları';
	@override String get yourSpots => 'Spotlarınız';
	@override String get picks => 'Asistan Seçimleri';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${names} tarafından gizlenen ${count} spot',
		other: '${names} tarafından gizlenen ${count} spot',
	);
	@override String get showHidden => 'Göster';
	@override String get hideHidden => 'Gizle';
	@override String get allSpots => 'Tüm Spotlar';
	@override late final _Translations$operation$spots$continents$tr continents = _Translations$operation$spots$continents$tr._(_root);
	@override late final _Translations$operation$spots$filters$tr filters = _Translations$operation$spots$filters$tr._(_root);
	@override String get unavailableTitle => 'Spotlar kullanılamıyor';
	@override String unavailableText({required Object sources}) => '${sources} yanıt vermedi.';
	@override String get failedTitle => 'Spot kaynağı hatası';
	@override String failedText({required Object sources}) => '${sources} bir hata döndürdü.';
	@override String get slideLogIt => 'Logla';
	@override String get slideIgnore => 'Yok say';
	@override String get slideRestore => 'Geri getir';
	@override late final _Translations$operation$spots$logConflict$tr logConflict = _Translations$operation$spots$logConflict$tr._(_root);
}

// Path: operation.import
class _Translations$operation$import$tr extends Translations$operation$import$en {
	_Translations$operation$import$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Entegrasyonlar';
	@override String integrationSettingsButton({required Object title}) => '${title} ayarları';
	@override String get manageIntegrationExtensions => 'Entegrasyon uzantılarınızı yönetin…';
	@override String get importAdifAction => 'ADIF\'ten QSO İçe Aktar';
	@override String get protocolStatusReceiving => 'Veri alınıyor';
	@override String get protocolStatusNoData => 'Son zamanlarda veri alınmadı';
	@override String protocolBindError({required Object error}) => 'Dinleme başlatılamadı: ${error}';
	@override String get protocolPortShared => 'Port başka bir uygulama tarafından kullanılıyor';
	@override String captureFailed({required Object error}) => 'Gelen QSO\'lar kaydedilemedi, yeniden deneniyor: ${error}';
	@override String listenFor({required Object program}) => '${program} için dinle';
	@override String listenerOffer({required Object program}) => '${program} programının logladığı QSO\'ları yakalamak için uzantısını yükleyin';
	@override String get heardSectionTitle => 'QSO\'lar dinleniyor';
	@override String get senderThisComputer => 'Bu bilgisayar';
	@override String get senderNetwork => 'Ağ';
	@override String get senderNothingHeard => 'Henüz bir şey yok';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(bu bilgisayar hiçbir ağa bağlı değil)';
	@override String senderApps({required Object address, required Object apps}) => '${address} adresinde ${apps}';
	@override String senderAppsThisComputer({required Object apps}) => 'Bu bilgisayarda ${apps}';
	@override String senderAppsNetwork({required Object apps}) => 'Ağda ${apps}';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} QSO eklendi',
		other: '${count} QSO eklendi',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} QSO bekliyor',
		other: '${count} QSO bekliyor',
	);
	@override String get senderAddToOperation => 'Operasyona ekle';
	@override String get senderAddToChasing => 'Avlamaya Ekle';
	@override String get senderStopAdding => 'Eklemeyi durdur';
	@override String stationMismatch({required Object call}) => '${call} olarak loglandı, bu operasyonun istasyonu değil';
	@override String stationMismatchChasing({required Object call}) => '${call} olarak loglandı, avlama istasyonu değil';
	@override String get discardAction => 'At';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${programs} kaynağından ${count} yeni QSO',
		other: '${programs} kaynağından ${count} yeni QSO',
	);
	@override String get gapDialogTitle => 'Önceki yakalamalar dahil edilsin mi?';
	@override String gapDialogBody({required Object count}) => 'Verideki bir boşluktan önce ${count} QSO daha yakalandı. Onlar da dahil edilsin mi?';
	@override String get gapDialogRecentOnly => 'Yalnızca son olanlar';
	@override String gapDialogIncludeAll({required Object count}) => '${count} QSO\'nun tümünü dahil et';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$tr extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get link => 'Sorun mu var?';
	@override String get title => 'Sınır çizgisi sorunu bildir';
	@override String get reference => 'Hangi sınır çizgisi';
	@override String get severity => 'Ne kadar kötü?';
	@override String get minor => 'Küçük bir kusur';
	@override String get major => 'Büyük sorun';
	@override String get explanation => 'Sorun ne?';
	@override String get explanationHint => 'Sınır çizgisinin neyi yanlış gösterdiği ve nerede';
	@override String get send => 'Gönder';
	@override String get sending => 'Raporunuz gönderiliyor — teşekkürler';
	@override String get copy => 'Raporu kopyala';
	@override String get notSent => 'Rapor gönderilemedi';
	@override String get copied => 'Rapor kopyalandı';
	@override String get notCopied => 'Rapor kopyalanamadı';
}

// Path: map.postcard
class _Translations$map$postcard$tr extends Translations$map$postcard$en {
	_Translations$map$postcard$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get button => 'Operasyon Kartpostalı';
	@override String title({required Object title}) => '${title} için kartpostal';
	@override String get portrait => 'Dikey';
	@override String get landscape => 'Yatay';
	@override String get square => 'Kare';
	@override String get save => 'Kaydet…';
	@override String get download => 'İndir';
	@override String get share => 'Paylaş';
	@override String get copy => 'Kopyala';
	@override String get copied => 'Panoya kopyalandı';
	@override String saved({required Object path}) => '${path} konumuna kaydedildi';
	@override String downloaded({required Object name}) => '${name} indirildi';
	@override String savedMany({required Object count, required Object path}) => '${count} görüntü ${path} konumuna kaydedildi';
	@override String savedFiles({required Object names}) => '${names} kaydedildi';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} zaten kaydedilmişti';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${error} — ilk sayfa zaten kaydedilmişti',
		other: '${error} — ilk ${count} sayfa zaten kaydedilmişti',
	);
	@override String get saveToPhotos => 'Fotoğraflar\'a Kaydet';
	@override String get saveToGallery => 'Galeriye Kaydet';
	@override String get saveToFiles => 'Dosyalar\'a Kaydet…';
	@override String get savedToPhotos => 'Fotoğraflar\'a kaydedildi';
	@override String savedManyToPhotos({required Object count}) => '${count} görüntü Fotoğraflar\'a kaydedildi';
	@override String get savedToGallery => 'Galeriye kaydedildi';
	@override String savedManyToGallery({required Object count}) => '${count} görüntü galeriye kaydedildi';
	@override String get photosDenied => 'Bu uygulamanın Fotoğraflar erişimi kapalı — Ayarlar\'da Yalnızca Fotoğraf Ekle\'ye izin verin';
	@override String get photosRestricted => 'Bu cihazda Fotoğraflar\'a ekleme, Ekran Süresi veya bir cihaz profili tarafından kısıtlanmış';
	@override String downloadedMany({required Object count}) => '${count} görüntü indiriliyor — tarayıcı sorarsa izin verin';
	@override String get mapLeftOut => 'Harita yüklenmedi, bu yüzden dışarıda bırakıldı';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — harita yüklenmedi, bu yüzden dışarıda bırakıldı';
	@override String continued({required Object title}) => '${title} (devamı)';
	@override String get previousPage => 'Önceki sayfa';
	@override String get nextPage => 'Sonraki sayfa';
	@override String pageOf({required Object page, required Object count}) => 'Sayfa ${page} / ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} Q',
		other: '${count} Q',
	);
	@override String get options => 'Kartpostal Seçenekleri';
	@override String get bandLegend => 'Bant açıklamasını göster';
	@override String get grayline => 'Grayline\'ı göster';
	@override String get sectionsAndOrder => 'Özet Bölümleri ve Sıralama';
	@override String get sectionDays => 'Her gün';
	@override String get reset => 'Sıfırla';
	@override String failed({required Object error}) => 'Kartpostal oluşturulamadı: ${error}';
	@override String get mapNotReady => 'Harita yüklenmeyi bitirmedi. Bağlantıyı kontrol edip tekrar deneyin.';
	@override String saveFailed({required Object error}) => 'Kartpostal kaydedilemedi: ${error}';
	@override String get copyFailed => 'Görüntü panoya kopyalanamadı. Tekrar deneyin.';
	@override String get shareFailed => 'Kartpostal paylaşılamadı. Tekrar deneyin.';
	@override String get fileName => 'kartpostal';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$tr extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hangi konumu kullanalım?';
	@override String body({required Object ref, required Object distance}) => 'GPS konumunuz ${ref} referansına ${distance} uzaklıkta';
	@override String refBody({required Object ref, required Object other, required Object distance}) => '${ref}, ${other} referansına ${distance} uzaklıkta';
	@override String get gps => 'GPS konumu';
	@override String get currentGps => 'Mevcut GPS konumu';
	@override String get liveGps => 'Canlı GPS konumu';
	@override String liveGpsNow({required Object grid}) => 'Şu an ${grid} — her 5 dakikada bir güncelleniyor';
	@override String get liveGpsFailed => 'Canlı GPS konumu değiştirilemedi';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$tr extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Henüz QSO yok… hadi havaya çıkalım!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO';
	@override String qsosInTime({required Object time, required Object count}) => '${time} içinde ${count}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/sa';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} duraklatılmış, ${active} aktif)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/gün';
	@override String sinceLast({required Object time}) => 'Sonuncudan beri ${time}';
	@override String ratePer10({required Object rate}) => 'Son 10 için ${rate} Q/sa';
	@override String ratePer100({required Object rate}) => 'Son 100 için ${rate} Q/sa';
	@override String distanceTo({required Object distance}) => '${distance} mesafede';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) mesafede';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) mesafede';
	@override String distanceAway({required Object distance}) => '${distance} uzakta';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) uzakta';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) uzakta';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Çift!';
	@override String get noticeNewBand => 'Yeni Bant';
	@override String get noticeNewMode => 'Yeni Mod';
	@override String get noticeNewDXCC => 'Yeni DXCC';
	@override String get noticeNewState => 'Yeni Eyalet';
	@override String get noticeNewProvince => 'Yeni İl';
	@override String get noticeNewDay => 'Yeni Gün';
	@override String get noticeNewRef => 'Yeni Ref';
	@override String get noticeNewMult => 'Yeni Mult';
	@override String get noticeNewZone => 'Yeni Bölge';
	@override String get noticeInvalidMode => 'Yanlış Mod';
	@override String get noticeInvalidBand => 'Yanlış Bant';
	@override String get noticeInvalidCategory => 'Çalışılamaz';
	@override String get noticeOverTime => 'Süre Doldu';
	@override String get noticeWorkedBefore => 'Daha Önce Çalışıldı';
	@override String get noticeNewPark => 'Yeni Park';
	@override String get noticeNewSection => 'Yeni Bölüm';
	@override String get noticeBonusStation => 'Bonus İstasyon!';
	@override String get noticeMissingExchange => 'Değişim Yok';
	@override String get noticeInvalidExchange => 'Hatalı Değişim';
	@override String get noticeUnknownEvent => 'Bilinmeyen Etkinlik';
	@override String get noticeIncompleteCall => 'Eksik Çağrı — Puanlanmadı';
	@override String get noticeOurGrid => 'Grid\'imizi Ayarla';
	@override String get noticeRareCounty => 'Nadir İlçe!';
	@override String get noticeOurLocation => 'İlçemizi Ayarla';
	@override String get noticeShortGrid => 'Grid Çok Kısa';
}

// Path: qsoList.find
class _Translations$qsoList$find$tr extends Translations$qsoList$find$en {
	_Translations$qsoList$find$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Logda Bul (${shortcut})';
	@override String get menuItemNoShortcut => 'Logda Bul';
	@override String get hint => 'QSO numarası veya çağrı işareti';
	@override String get noMatches => 'Eşleşme yok';
	@override String get noOperationQsos => 'Bu operasyonda QSO yok';
	@override String get noPeriodQsos => 'Bu dönemde QSO yok';
	@override String get outsideQsosOne => 'Bu operasyon dışında 1 QSO';
	@override String outsideQsosOther({required Object count}) => 'Bu operasyon dışında ${count} QSO';
	@override String get pastQsosOne => '1 geçmiş QSO';
	@override String pastQsosOther({required Object count}) => '${count} geçmiş QSO';
}

// Path: callInfo.history
class _Translations$callInfo$history$tr extends Translations$callInfo$history$en {
	_Translations$callInfo$history$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => 'Son 7 günde ${n}';
	@override String today({required Object n}) => 'Bugün ${n}';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO',
		other: '${n} QSO',
	);
}

// Path: settings.theme
class _Translations$settings$theme$tr extends Translations$settings$theme$en {
	_Translations$settings$theme$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tema Modu';
	@override String get system => 'Sistem ayarlarını izle';
	@override String get light => 'Açık';
	@override String get dark => 'Koyu';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$tr extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get system => 'Sistem ayarları izleniyor';
	@override String get light => 'Her Zaman Açık Mod';
	@override String get dark => 'Her Zaman Koyu Mod';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$tr extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'En Küçük--';
	@override String get smallestMinus => 'En Küçük-';
	@override String get smallest => 'En Küçük';
	@override String get smaller => 'Daha Küçük';
	@override String get normal => 'Normal';
	@override String get larger => 'Daha Büyük';
	@override String get largest => 'En Büyük';
	@override String get largestPlus => 'En Büyük+';
	@override String get largestPlusPlus => 'En Büyük++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$tr extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cihazı Uyanık Tut';
	@override String get descriptionOn => 'Loglama ekranındayken veya senkronizasyon sürerken cihaz uyanık tutuluyor';
	@override String get descriptionOff => 'Cihaz her zamanki gibi uykuya geçiyor';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$tr extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Otomatik';
	@override String get densest => 'En Sık';
	@override String get dense => 'Sık';
	@override String get normal => 'Normal';
	@override String get sparse => 'Seyrek';
	@override String get sparsest => 'En Seyrek';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$tr extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometre';
	@override String get miles => 'Mil';
}

// Path: settings.logging
class _Translations$settings$logging$tr extends Translations$settings$logging$en {
	_Translations$settings$logging$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loglama';
	@override late final _Translations$settings$logging$leftieMode$tr leftieMode = _Translations$settings$logging$leftieMode$tr._(_root);
	@override late final _Translations$settings$logging$countryFlags$tr countryFlags = _Translations$settings$logging$countryFlags$tr._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$tr countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$tr._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$tr suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$tr._(_root);
	@override late final _Translations$settings$logging$showBearing$tr showBearing = _Translations$settings$logging$showBearing$tr._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$tr showReverseBearing = _Translations$settings$logging$showReverseBearing$tr._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$tr swapLoggingFields = _Translations$settings$logging$swapLoggingFields$tr._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$tr swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$tr._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$tr trackOpStyle = _Translations$settings$logging$trackOpStyle$tr._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$tr trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$tr._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$tr alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$tr._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$tr autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$tr._(_root);
	@override late final _Translations$settings$logging$defaultReport$tr defaultReport = _Translations$settings$logging$defaultReport$tr._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$tr defaultReportCW = _Translations$settings$logging$defaultReportCW$tr._(_root);
	@override String invalidReport({required Object example}) => 'Tam bir rapor değil: ${example} gibi rakamlarla girin';
	@override late final _Translations$settings$logging$defaultReportFT8$tr defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$tr._(_root);
	@override late final _Translations$settings$logging$numbersRow$tr numbersRow = _Translations$settings$logging$numbersRow$tr._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$tr numbersRowExtra = _Translations$settings$logging$numbersRowExtra$tr._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$tr numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$tr._(_root);
	@override String get bands => 'Tercih Edilen Bantlar';
	@override String get modes => 'Tercih Edilen Modlar';
}

// Path: settings.catServer
class _Translations$settings$catServer$tr extends Translations$settings$catServer$en {
	_Translations$settings$catServer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT Sunucusu';
	@override String get description => 'Diğer uygulamaların (WSJT-X, log programları vb.) telsizi Ham2K Power Logger üzerinden kontrol etmesine izin verir.';
	@override String get protocol => 'Protokol';
	@override late final _Translations$settings$catServer$protocolOpts$tr protocolOpts = _Translations$settings$catServer$protocolOpts$tr._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Açık erişim';
	@override String get openAccessOn => 'Yerel ağdaki herhangi bir bilgisayar bağlanabilir.';
	@override String get openAccessOff => 'Yalnızca bu bilgisayardaki uygulamalar bağlanabilir.';
	@override String get allowTransmit => 'Uygulamaların gönderime geçmesine izin ver';
	@override String allowTransmitOn({required Object minutes}) => 'Uygulamalar telsizin PTT\'sine her seferinde en fazla ${minutes} dakika basabilir.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Yerel ağdaki herhangi bir bilgisayardaki uygulamalar telsizin PTT\'sine her seferinde en fazla ${minutes} dakika basabilir.';
	@override String get allowTransmitOff => 'Uygulamalar telsizi anahtarlayamaz. VOX\'u veya kendi PTT düzeneklerini kullanın.';
	@override String get allowTransmitUnsupported => 'Ana VFO telsizi Ham2K Power Logger\'dan anahtarlanamıyor, bu yüzden uygulamalar onun üzerinden gönderime geçemez.';
	@override String get off => 'Kapalı.';
	@override String starting({required Object protocol}) => '${protocol} başlatılıyor…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol}, ${port} portunda. Bağlı istemciler: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol}, ${port} portunda, ancak bağlı bir Ana VFO telsizi yok.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol}, ${port} portunu dinleyemiyor: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinleyemiyor: başka bir program onu kullanıyor, çoğu zaman ${protocol} programının kendisi. O programı kapatın veya başka bir port seçin.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinleyemiyor: bu bilgisayar buna izin vermiyor. 1024\'ün üzerinde bir port seçin.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinlemeyi bıraktı. Tekrar deneniyor…';
}

// Path: settings.cluster
class _Translations$settings$cluster$tr extends Translations$settings$cluster$en {
	_Translations$settings$cluster$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX Cluster';
	@override String get description => 'Uzantıların operatör olarak giriş yapıp spot gönderdiği ve spot okuduğu sunucu.';
	@override String get connect => 'Cluster\'a bağlan';
	@override String get connectOn => 'Uzantılar gerektiğinde cluster\'a bağlanıyor';
	@override String get connectOff => 'Hiçbir şey cluster\'a bağlanmıyor';
	@override String get nodeFilters => 'Cluster\'da filtre ayarla';
	@override String get nodeFiltersOn => 'Uzantılar cluster\'ın size gönderdiklerini daraltıyor, diğer cluster programlarınız için de';
	@override String get nodeFiltersOff => 'Cluster, çağrınız için filtrelerinin izin verdiği her şeyi gönderiyor';
	@override String get console => 'Konsolu Göster';
	@override String get consoleDescription => 'Cluster\'ın gönderdikleri ve komut yazmak için bir yer';
	@override String get consoleTitle => 'Cluster Konsolu';
	@override String get consoleConnect => 'Bağlan';
	@override String get consoleDisconnect => 'Bağlantıyı Kes';
	@override String get consoleCommand => 'Komut';
	@override String get consoleEmpty => 'Henüz bir şey yok. Bağlanın ya da bir uzantının cluster\'ı kullanmasını bekleyin.';
	@override String consoleRetry({required Object command}) => 'Yeniden gönderiliyor: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Gönderilmedi: ${command} (${reason})';
	@override String get server => 'Cluster Sunucusu';
	@override String get selectServer => 'Sunucu Seç';
	@override String get serverOther => 'Diğer';
	@override String serverOtherIncomplete({required Object node}) => 'Henüz sunucu girilmedi, bu yüzden spotlar ${node} sunucusuna gidiyor';
	@override String get customHost => 'Sunucu';
	@override String get customPort => 'Port';
	@override String get password => 'Şifre';
	@override String get passwordDescription => 'Yalnızca gerekiyorsa';
	@override String passwordStored({required Object node}) => '${node} için kayıtlı şifre var';
	@override String get scrollback => 'Saklanan satır';
	@override String scrollbackOpt({required Object count}) => '${count} satır';
	@override String get connection => 'Bağlantı';
	@override String get statusIdle => 'Bağlı değil. Bir uzantı gerektirdiğinde bağlanır. Test etmek için dokunun.';
	@override String statusConnecting({required Object node}) => '${node} sunucusuna bağlanıyor…';
	@override String statusConnected({required Object node, required Object call}) => '${node} sunucusuna ${call} olarak bağlı.';
	@override String statusFailed({required Object node, required Object reason}) => '${node} sunucusuna bağlanılamadı: ${reason}';
	@override String get statusUnsupported => 'Web sürümünde kullanılamaz.';
	@override String get statusOff => 'Kapalı. Kullanmak için Cluster\'a bağlan seçeneğini açın.';
	@override late final _Translations$settings$cluster$errors$tr errors = _Translations$settings$cluster$errors$tr._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$tr extends Translations$settings$spotting$en {
	_Translations$settings$spotting$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotlama';
	@override String get respotInterval => 'Otomatik yeniden spotlama aralığı';
	@override String minutes({required Object minutes}) => '${minutes} dk';
	@override String get autoRespotByDefault => 'Varsayılan olarak otomatik yeniden spotla';
	@override String get autoRespotByDefaultOn => 'Herhangi bir spot gönderildikten sonra otomatik yeniden spotlama etkinleştiriliyor';
	@override String get autoRespotByDefaultOff => 'Otomatik yeniden spotlamayı etkinleştirmek için kullanıcının işlem yapması gerekiyor';
	@override String get pulseBeforeRespot => 'Her otomatik yeniden spotlamadan önce yanıp sön';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Spotlama etiketi her yeniden spotlamadan önceki ${seconds} saniye boyunca mavi yanıp sönüyor';
	@override String get pulseBeforeRespotOff => 'Otomatik yeniden spotlamadan önce yanıp sönme yok';
	@override String get localSpots => 'Yerel spotları etkinleştir';
	@override String get localSpotsDescription => 'Duyduğunuz çağrıları spot listesine kaydeder';
	@override String get destinations => 'Hedefler';
	@override String get destinationAll => 'Tüm spotlar';
	@override String get destinationQrvQrt => 'Yalnızca QRV ve QRT';
	@override String get destinationExceptAuto => 'Otomatik yeniden spotlar hariç tümü';
	@override String get destinationNone => 'Spot gönderme';
}

// Path: settings.radio
class _Translations$settings$radio$tr extends Translations$settings$radio$en {
	_Translations$settings$radio$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT Kontrolü';
	@override String get loggingAndCat => 'Loglama & CAT';
	@override String get tuningSection => 'Frekans Ayarı';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Hizmetler';
	@override String get stationConfigurationSection => 'İstasyon Yapılandırması';
	@override String get moreSettings => 'Diğer istasyon yapılandırma ayarları';
	@override late final _Translations$settings$radio$units$tr units = _Translations$settings$radio$units$tr._(_root);
	@override late final _Translations$settings$radio$pttKey$tr pttKey = _Translations$settings$radio$pttKey$tr._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$tr smartVfoSnap = _Translations$settings$radio$smartVfoSnap$tr._(_root);
	@override late final _Translations$settings$radio$snapDebounce$tr snapDebounce = _Translations$settings$radio$snapDebounce$tr._(_root);
	@override late final _Translations$settings$radio$snapLongMove$tr snapLongMove = _Translations$settings$radio$snapLongMove$tr._(_root);
	@override late final _Translations$settings$radio$snapMinMove$tr snapMinMove = _Translations$settings$radio$snapMinMove$tr._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$tr snapMinSpeed = _Translations$settings$radio$snapMinSpeed$tr._(_root);
	@override late final _Translations$settings$radio$enterSends$tr enterSends = _Translations$settings$radio$enterSends$tr._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$tr keyerSpeed = _Translations$settings$radio$keyerSpeed$tr._(_root);
	@override late final _Translations$settings$radio$cwMessages$tr cwMessages = _Translations$settings$radio$cwMessages$tr._(_root);
	@override late final _Translations$settings$radio$keyerControl$tr keyerControl = _Translations$settings$radio$keyerControl$tr._(_root);
	@override late final _Translations$settings$radio$voiceMessages$tr voiceMessages = _Translations$settings$radio$voiceMessages$tr._(_root);
	@override late final _Translations$settings$radio$voiceWords$tr voiceWords = _Translations$settings$radio$voiceWords$tr._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$tr avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$tr._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$tr zeroBeatRange = _Translations$settings$radio$zeroBeatRange$tr._(_root);
}

// Path: settings.help
class _Translations$settings$help$tr extends Translations$settings$help$en {
	_Translations$settings$help$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yardım & Kaynaklar';
	@override String get description => 'Topluluk ve destek';
	@override String get forums => 'Ham2K Forumları';
	@override String get forumsDescription => 'Yardım bulun, geri bildirim verin, fikirleri tartışın…';
	@override String get chat => 'Ham2K Sohbeti';
	@override String get chatDescription => 'Çevrimiçi topluluğumuz için Discord sunucusu';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videolar ve canlı yayınlar';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Çünkü fotoğrafın fazlası olmaz…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Haber ve güncellemeler için bizi takip edin';
	@override String get contact => 'İletişim';
	@override String get contactDescription => 'help@ham2k.com — ama önce Forumları veya Sohbet\'i deneyin!';
}

// Path: settings.exports
class _Translations$settings$exports$tr extends Translations$settings$exports$en {
	_Translations$settings$exports$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dışa & İçe Aktarma';
	@override String get fileOptions => 'Dosya Dışa Aktarma Seçenekleri';
	@override String get services => 'Hizmetler';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$tr extends Translations$settings$assistants$en {
	_Translations$settings$assistants$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Asistanlar';
	@override String get on => 'Bir operasyon açıkken izliyor';
	@override String get off => 'Kapalı';
	@override String get connectedApps => 'Bağlı Uygulamalar';
	@override String get connectedAppsHint => 'Bu bilgisayardaki Claude veya Gemini gibi ajan uygulamaları, onayınızla halo-mcp komutu üzerinden Ham2K Power Logger\'a bağlanabilir.';
	@override String get setupCommand => 'halo-mcp komutu';
	@override String get setupClaudeCode => 'Claude Code\'a Ekle';
	@override String get setupOtherApps => 'Başka bir ajan uygulamasına ekle';
	@override String get setupOtherAppsDescription => 'Claude Desktop, Cursor, Gemini CLI ve diğerlerinin okuduğu mcpServers girdisini kopyalar';
	@override String get setupCopied => 'Panoya kopyalandı';
	@override String get setupNoCommand => 'Bu Ham2K Power Logger build\'i halo-mcp komutunu içermiyor.';
	@override String get setupMoveApp => 'Ham2K Power Logger geçici bir konumdan çalışıyor. Bir ajan uygulamasını kurmak için onu Uygulamalar klasörünüze taşıyın ve oradan açın.';
	@override String connectedAppsPortInUse({required Object port}) => '${port} portunu başka bir program kullanıyor ya da sistem onu ayırmış, bu yüzden ajan uygulamaları bağlanamıyor.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger ${port} portunu dinleyemedi, bu yüzden ajan uygulamaları bağlanamıyor. Denemeye devam ediyor.';
	@override String get appWatch => 'Yalnızca izle';
	@override String get appChange => 'İzle ve değişiklik yap';
	@override String get appRemove => 'Kaldır';
	@override String appConnected({required Object access}) => '${access} · şu an bağlı';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, ${launcher} tarafından başlatıldı';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$tr extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '${name} uygulamasına izin verilsin mi?';
	@override String body({required Object name}) => '${name} uygulaması Ham2K Power Logger\'ı kullanmak istiyor.';
	@override String bodyLauncher({required Object launcher, required Object name}) => '${launcher} tarafından başlatılan ${name} uygulaması Ham2K Power Logger\'ı kullanmak istiyor.';
	@override String get watch => 'İzle';
	@override String get watchDetail => 'Operasyonlarınızı ve QSO\'larını, spotları, telsizi ve ekipmanınızı okur, loglarken yaptıklarınızı izler ve mesaj gösterir.';
	@override String get change => 'Değişiklik yap';
	@override String get changeDetail => 'QSO\'yu doldurur, spotları işaretler, telsizi ve ekipmanı kontrol eder, ayarları ve düzenleri değiştirir.';
	@override String stoppedWaiting({required Object name}) => '${name} beklemeyi bıraktı. İzin verirseniz bir sonraki bağlanışında içeri alınır.';
	@override String get warning => 'Yalnızca kendi başlattığınız bir uygulamaya izin verin. Ad, uygulamanın kendi beyanıdır; ne yapabileceğini Ayarlar\'da, Bağlı Uygulamalar altında değiştirebilir veya kaldırabilirsiniz.';
	@override String get deny => 'İzin Verme';
	@override String get allow => 'İzin Ver';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$tr extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Aktiviteler';
	@override String get hunting => 'Avlama';
	@override String get contests => 'Yarışmalar';
	@override String get lookups => 'Sorgular';
	@override String get dashboard => 'Gösterge Paneli';
}

// Path: settings.map
class _Translations$settings$map$tr extends Translations$settings$map$en {
	_Translations$settings$map$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Haritalar';
	@override late final _Translations$settings$map$style$tr style = _Translations$settings$map$style$tr._(_root);
	@override late final _Translations$settings$map$showCallsigns$tr showCallsigns = _Translations$settings$map$showCallsigns$tr._(_root);
	@override late final _Translations$settings$map$showGrayline$tr showGrayline = _Translations$settings$map$showGrayline$tr._(_root);
	@override late final _Translations$settings$map$movement$tr movement = _Translations$settings$map$movement$tr._(_root);
	@override late final _Translations$settings$map$framing$tr framing = _Translations$settings$map$framing$tr._(_root);
	@override late final _Translations$settings$map$styleOpts$tr styleOpts = _Translations$settings$map$styleOpts$tr._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$tr extends Translations$settings$integrations$en {
	_Translations$settings$integrations$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Entegrasyonlar';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$tr extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diğer Uygulamalardan Gelen Bağlantılar';
	@override String get unknownSender => 'Diğer tüm uygulamalar';
	@override String get allowed => 'İzin verildi';
	@override String get denied => 'Reddedildi';
	@override String get remove => 'Kaldır';
}

// Path: settings.privacy
class _Translations$settings$privacy$tr extends Translations$settings$privacy$en {
	_Translations$settings$privacy$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gizlilik';
	@override late final _Translations$settings$privacy$shareAppData$tr shareAppData = _Translations$settings$privacy$shareAppData$tr._(_root);
	@override late final _Translations$settings$privacy$shareOpData$tr shareOpData = _Translations$settings$privacy$shareOpData$tr._(_root);
	@override String get privacyPolicy => 'Gizlilik Politikası';
	@override String get termsOfService => 'Hizmet Şartları';
}

// Path: settings.sync
class _Translations$settings$sync$tr extends Translations$settings$sync$en {
	_Translations$settings$sync$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bulut Senkronizasyonu';
	@override String get moreSettings => 'Diğer senkronizasyon ayarları';
	@override String get enable => 'Senkronizasyonu Etkinleştir';
	@override String get deviceKey => 'Cihaz Anahtarı';
}

// Path: settings.peers
class _Translations$settings$peers$tr extends Translations$settings$peers$en {
	_Translations$settings$peers$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diğer Cihazlar';
	@override String get enable => 'Diğer cihazlara bağlan';
	@override String get enableDescription => 'Yerel ağ üzerinden diğer cihazlarla operasyon, loglama, CAT ve GPS paylaşımına izin verir';
	@override String get bleEnable => 'Bluetooth ile bağlan';
	@override String get bleDescription => 'Yerel ağ olmasa bile bağlanmak için Bluetooth LE kullanır';
	@override String get thisDevice => 'Bu Cihaz';
	@override String get deviceName => 'Ad';
	@override String get deviceNameHint => 'Bu cihazın diğer cihazlarda nasıl göründüğü';
	@override String get pairedDevices => 'Eşleştirilmiş Cihazlar';
	@override String get noPairedDevices => 'Henüz eşleştirilmiş cihaz yok. Eşleştirmek için bu ayarı bu ağdaki başka bir cihazda da açın.';
	@override String deviceListProblem({required Object error}) => 'Eşleştirilmiş cihazlarınız okunamıyor: ${error}';
	@override String get nearby => 'Yakındakiler';
	@override String get connected => 'Bağlı';
	@override String get viaBluetooth => 'Bluetooth üzerinden';
	@override String get connecting => 'Bağlanıyor…';
	@override String get syncing => 'Senkronize ediliyor…';
	@override String get waitingForThem => 'Diğer cihaz bekleniyor';
	@override String get notConnected => 'Bağlı değil';
	@override String get wantsToPair => 'bu operasyonu paylaşmak istiyor';
	@override String get allow => 'İzin Ver';
	@override String get link => 'Eşleştir';
	@override String get reject => 'Reddet';
	@override String get forget => 'Unut';
	@override String forgetTitle({required Object name}) => '${name} unutulsun mu?';
	@override String get forgetBody => 'Bu cihazla senkronizasyon durur. Daha sonra yeniden izin verebilirsiniz; önceden loglanmış temaslar korunur.';
	@override String pairTitle({required Object name}) => '${name} ile Eşleştir';
	@override String get pairBody => 'Bu cihaz yerel ağınızda ve bağlanmak istiyor.';
	@override String get pairBodyBle => 'Bu cihaz yakında ve Bluetooth LE üzerinden bağlanmak istiyor.';
	@override String get pairIdLabel => 'Cihaz Kimliği';
	@override String get pairWarning => 'Yalnızca tanıdığınız cihazlarla eşleştirin. Bu ağdaki herhangi bir cihaz istek gönderebilir.';
	@override String get pairWarningBle => 'Yalnızca tanıdığınız cihazlarla eşleştirin. Yakındaki herhangi bir cihaz istek gönderebilir.';
	@override String problem({required Object error}) => 'Yerel ağa ulaşılamıyor: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => '${device} cihazına bağlandı';
	@override String statusLost({required Object device}) => '${device} ile bağlantı kesildi';
	@override String statusLeft({required Object device}) => '${device} ayrıldı';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${device} cihazından gelen 1 temas buraya kaydedilemedi. Logun geri kalanı senkronize edilebilsin diye atlandı.',
		other: '${device} cihazından gelen ${formatted} temas buraya kaydedilemedi. Logun geri kalanı senkronize edilebilsin diye atlandı.',
	);
	@override String statusPerma({required Object linked, required Object connected}) => 'Diğer Cihazlar: ${linked} eşleştirilmiş cihazdan ${connected} tanesi bağlı';
	@override String get screenEnable => 'Ekranları ve pencereleri paylaş';
	@override String get screenDescription => 'Diğer cihazların bu bilgisayardaki ekranları veya pencereleri göstermesine izin verir';
	@override String get screenSources => 'Ekranlar ve Pencereler';
	@override String get screenRefresh => 'Listeyi yenile';
	@override String get screenUnsupportedPlatform => 'Bu cihaz ekranını paylaşamaz. macOS paylaşabilir; her cihaz başka bir cihazın paylaştığı ekranı gösterebilir.';
	@override String get screenUnsupportedVersion => 'Ekran paylaşmak için macOS 12.3 veya üstü gerekir. Bu cihaz yine de başka bir cihazın paylaştığı ekranı gösterebilir.';
	@override String get screenNeedsPermission => 'Bu uygulamanın ekran paylaşabilmesi için macOS\'in ekranı kaydetme izninize ihtiyacı var.';
	@override String get screenGrantPermission => 'İzin iste';
	@override String get screenRelaunchAfterGranting => 'Sistem Ayarları\'nda Gizlilik ve Güvenlik → Ekran Kaydı altında izin verin, ardından bu uygulamadan çıkıp yeniden açın — macOS değişikliği uygulamaya yalnızca bir sonraki açılışında bildirir.';
	@override String screenProblem({required Object error}) => 'Ekran paylaşımı: ${error}';
	@override String get screenChooseTitle => 'Neyin Paylaşılacağını Seçin';
	@override String get screenChooseButton => 'Neyin paylaşılacağını seç…';
	@override String get screenTabScreens => 'Ekranlar';
	@override String get screenTabApps => 'Uygulamalar';
	@override String get screenTabWindows => 'Pencereler';
	@override String get screenTabEmpty => 'Bu türden bir şey bulunamadı.';
	@override String get screenSharedSummaryNone => 'Henüz bir şey seçilmedi.';
	@override String get screenThisDevice => 'Bu cihaz';
	@override String screenSharedTo({required Object devices}) => '${devices} üzerinde gösteriliyor';
	@override String get screenSharedToNobody => 'Gösterilmiyor';
	@override String screenStopSharing({required Object name}) => '${name} paylaşımını durdur';
}

// Path: settings.supporter
class _Translations$settings$supporter$tr extends Translations$settings$supporter$en {
	_Translations$settings$supporter$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} Ham2K\'nin Destekçisidir';
	@override String couldBeSupporter({required Object call}) => '${call} Ham2K\'nin Destekçisi olabilir';
	@override String get contribute => 'Katkıda Bulun';
	@override String badge({required Object year}) => '${year} Destekçi rozeti';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$tr extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonelik';
	@override String get subscribe => 'Abone ol';
	@override String get subscribeDescription => 'Ücretsiz plan, son 7 gününüzü iki cihaz arasında sınırlı hızda senkronize eder. Abonelik ise tüm operasyonlarınızı tüm cihazlarınız arasında tam hızda senkronize eder.';
	@override String get subscribed => 'Abone olundu';
	@override String get subscribedDescription => 'Abone olduğunuz için teşekkürler! Her şey tüm cihazlarınız arasında tam hızda senkronize ediliyor. Yönetmek için dokunun.';
	@override String get purchasePending => 'Satın alma işlemini tarayıcınızda tamamlayın. İşlem bittiğinde burada görünecek.';
	@override String subscriptionRefused({required Object error}) => 'Senkronizasyon sunucusu aboneliği kabul etmedi: ${error}';
	@override String get purchaseUnavailable => 'Satın alımlar senkronizasyon hesabınıza işlenir ve bu hesaba ulaşılamadı. Çevrimiçi olduğunuzda tekrar deneyin.';
	@override String get manageUnavailable => 'Aboneliğinizin yönetim sayfası şu anda açılamıyor. Telefonda satın alınan bir abonelik, o telefonun uygulama mağazasından yönetilir.';
	@override String get configuration => 'Senkronizasyon Yapılandırması';
	@override String get enableTitle => 'Ham2K Log Filer ile senkronize et';
	@override String get enabledDescription => 'Logunuz yedekleniyor ve cihazlar arasında senkronize ediliyor';
	@override String get disabledDescription => 'Kapalı — yalnızca bu cihazda kalıyor';
	@override String get syncing => 'Senkronize ediliyor';
	@override String get account => 'Hesap';
	@override String get refresh => 'Yenile';
	@override String get switchAccounts => 'Hesap Değiştir';
	@override String get switchAccountsDescription => 'Bu cihazı QR kodu veya e-posta ile başka bir hesaba bağlayın';
	@override String get connectionRequests => 'Bağlantı İstekleri';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bir cihaz bu hesaba katılmayı bekliyor',
		other: '${n} cihaz bu hesaba katılmayı bekliyor',
	);
	@override String get accountEmailTitle => 'Hesap e-postası';
	@override String accountEmailSent({required Object email}) => 'Onay ${email} adresine gönderildi. Değişikliği tamamlamak için oradaki bağlantıyı açın.';
	@override String get resendConfirmation => 'Onay E-postasını Yeniden Gönder';
	@override String resendConfirmationDescription({required Object email}) => '${email} adresinden onay bekleniyor';
	@override String accountEmailResent({required Object email}) => '${email} adresine yeniden gönderildi.';
	@override String get deviceLinked => 'O cihaz artık bu hesaba bağlı.';
	@override String get checking => 'Kontrol ediliyor…';
	@override String get notLinked => 'Henüz bağlı değil';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Yerel veriler değiştirilsin mi?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} operasyon',
		other: '${n} operasyon',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO',
		other: '${n} QSO',
	);
	@override String get counts => 'Senkronize Veriler';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Bu cihaz: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Yüklenmeyi bekleyen: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Sunucu: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Bu cihaz: kontrol ediliyor…';
	@override String get countsServerChecking => 'Sunucu: kontrol ediliyor…';
	@override String get countsServerUnavailable => 'Sunucu: kullanılamıyor';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Bu işlem, bu cihazdaki ${operations} ve ${qsos} kaydını yedekleyip temizler, ardından yerine hesabın verilerini indirir. Yedek, bu cihazın veritabanında kalır.';
	@override String get replace => 'Değiştir';
	@override String get pendingBannerTitle => 'Yeni Ham2K Log Filer hesabı algılandı';
	@override String get pendingBannerBody => 'Bu cihazdaki mevcut operasyonları ve QSO\'ları koruyup hesapla birleştirin ya da hesabın verileriyle değiştirin (her iki durumda da bu cihazda bir yedek kalır).';
	@override String get combine => 'Birleştir';
	@override String get authIssueTitle => 'Senkronizasyon bağlanamıyor';
	@override String get authIssueText => 'Ham2K Log Filer bu cihazı reddetmeye devam ediyor. Senkronizasyon ayarlarında çağrı işaretinizi kontrol edin.';
	@override String stuckTitle({required Object time}) => 'Log şu zamandan beri yedeklenmedi: ${time}';
	@override String get stuckText => 'Senkronizasyon sürekli başarısız oluyor. Logladıklarınız, aktarılana kadar bu cihazda kalır.';
	@override String get openSettings => 'Senkronizasyon ayarlarını aç';
}

// Path: settings.accounts
class _Translations$settings$accounts$tr extends Translations$settings$accounts$en {
	_Translations$settings$accounts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hesaplar, Hizmetler ve Veri Kaynakları';
	@override String get none => 'Hesap kullanan etkin uzantı yok';
	@override String get notConfigured => 'Yapılandırılmadı';
	@override String get connected => 'Bağlı';
	@override String get cancelLogin => 'Girişi iptal et';
	@override String get openInBrowser => 'Tarayıcıda Aç';
	@override String loggedInAs({required Object identity}) => '${identity} olarak giriş yapıldı';
	@override String get pressSaveToKeep => 'Bu hesabı bağlı tutmak için Kaydet\'e basın.';
	@override String connectedTo({required Object label}) => '${label} hizmetine bağlı';
	@override String get connect => 'Bağlan';
	@override String signsInAt({required Object extension, required Object host}) => '${extension} için ${host} üzerinden giriş yapar';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Bu giriş ${owner} adına kayıtlı, bu yüzden ${extension} uzantısı onu kullanamaz';
	@override String oauthAnsweredByAnother({required Object extension}) => '${extension} uzantısının girişine başka bir hizmet yanıt verdi, bu yüzden giriş durduruldu';
	@override String get disconnect => 'Bağlantıyı Kes';
	@override String get connectedAs => 'Bağlı hesap';
	@override String get test => 'Test Et';
	@override String get chooseFile => 'Dosya Seç…';
	@override String get removeFile => 'Kaldır';
	@override String get noFileChosen => 'Dosya seçilmedi';
	@override String get fileChosen => 'Dosya seçildi';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} çok büyük: bu hesap en fazla ${size} KB boyutunda bir dosya kabul eder';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} çok büyük: bu hesap en fazla ${size} bayt boyutunda bir dosya kabul eder';
	@override String fileUnreadable({required Object error}) => 'Bu dosya okunamadı: ${error}';
	@override String fileEmpty({required Object name}) => '${name} boş';
	@override String get certificatePassword => 'Bu sertifika dosyasının şifresi';
	@override String certificateWrongPassword({required Object name}) => 'Şifre ${name} dosyasını açmıyor';
	@override String certificateNoKey({required Object name}) => '${name} özel anahtar içermiyor, bu yüzden imzalayamaz. Sertifikayı anahtarıyla birlikte yeniden kaydedin';
	@override String certificateNotPkcs12({required Object name}) => '${name} bir sertifika dosyası (.p12) değil';
	@override String certificateUnsupported({required Object name}) => '${name}, bu uygulamanın imzalamada kullanamadığı bir sertifika içeriyor';
	@override String certificateNotOnDevice({required Object name}) => 'Bu cihazda ${name} için anahtar yok. Buradan imzalamak için dosyayı yeniden seçin';
	@override String saveFailed({required Object error}) => 'Kaydetme başarısız: ${error}';
	@override String loginFailed({required Object error}) => 'Giriş başarısız: ${error}';
	@override String get lookupFailed => 'Hesaplar şu anda kullanılamıyor — birazdan tekrar deneyin';
	@override String get browserLoginTitle => 'Girişi web tarayıcınızda tamamlayın';
	@override String get relayLoginWaiting => 'Girişi tamamlamanız bekleniyor — tamamladığınızda otomatik olarak devam edecek.';
	@override String get loginNoResponse => 'Bu cihaz henüz girişten yanıt almadı. Tarayıcınızda zaten tamamladıysanız iptal edip yeniden bağlanmayı deneyin.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger tarayıcınızı otomatik olarak açamadı. Giriş sayfasını kendiniz açmak için aşağıdaki düğmeyi kullanın.';
	@override String get relayLoginUnavailable => 'Bu girişi tamamlamak için gereken senkronizasyon sunucusuna ulaşılamadı. Bağlantınızı kontrol edip tekrar deneyin.';
	@override String get loginIncompleteResponse => 'Bu giriş denemesi doğru şekilde tamamlanmadı. Lütfen yeniden bağlanmayı deneyin.';
	@override String tokenExchangeFailed({required Object status}) => 'giriş hizmeti kodu token ile takas etmedi (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'giriş hizmeti kodu token ile takas etmedi (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'giriş hizmeti token\'lar olmadan yanıt verdi';
	@override String get noKeyringTitle => 'Hesap giriş bilgileri kaydedilemiyor';
	@override String get noKeyringText => 'Ham2K Power Logger bu bilgisayarda bir anahtarlık hizmetine ulaşamıyor, bu yüzden hesap giriş bilgileri saklanamıyor veya okunamıyor — bu çözülene kadar hesap bağlamak başarısız olur. **gnome-keyring**, **KWallet** veya **KeePassXC** yükleyip başlatın ya da mevcut anahtarlığınızın kilidini açın, ardından yeniden başlatın. Loglama, dışa aktarma ve veri dosyaları etkilenmez; bu durum sürdükçe log senkronizasyonu kapalı kalır.';
	@override String get noKeyringInline => 'Giriş bilgileri kaydedilemiyor: bu bilgisayarın anahtarlığına ulaşılamıyor. gnome-keyring, KWallet veya KeePassXC yükleyip başlatın ya da mevcut olanın kilidini açın.';
	@override String get noSecureStorageInline => 'Giriş bilgileri kaydedilemiyor: bu bilgisayarın güvenli depolamasına ulaşılamıyor.';
}

// Path: settings.station
class _Translations$settings$station$tr extends Translations$settings$station$en {
	_Translations$settings$station$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İstasyon Yapılandırması ve CAT Kontrolü';
	@override String get none => 'Yapılandırılmış ekipman yok';
	@override String get add => 'Ekle';
	@override String get addTitle => 'Ekipman ekle';
	@override String get searchHint => 'Ekipman ara';
	@override String get noMatches => 'Eşleşen ekipman yok';
	@override String get detectedEquipment => 'Algılanan Ekipman';
	@override String discoveryUnavailable({required Object error}) => 'Telsizler dinlenemiyor: ${error}';
	@override String get edit => 'Ekipmanı düzenle';
	@override String get name => 'Ad';
	@override String get nameDescription => 'Ona verdiğiniz ad — "Sol Telsiz". İsteğe bağlı.';
	@override String get transport => 'Bağlantı';
	@override String get transportOther => 'Diğer…';
	@override String get speExpertNotes => '- **Önce SPE\'nin Term programını kapatın.** Amplifikatörün portu aynı anda tek bir programı kabul eder; USB ve RS-232 portları da aynı anda kullanılamaz.\n- **Gücü Aç düğmesi amplifikatörü açık tutar.** SPE\'nin kendi programı gibi portun DTR hattını yükseltir ve yüksek tutar; bu amplifikatör bunu hatırladığı için her bağlantıda hat yeniden yükseltilir. Hat yüksekken amplifikatörün kendi güç düğmesi onu kapatamaz. Gücü Kapat düğmesi hattı düşürür ve amplifikatörü kapatır. Uygulamadan çıkmak veya kabloyu çıkarmak da onu kapatabilir.\n- **Amplifikatör bandını kendisi seçer**; uygulama olmadan yaptığı gibi, telsizin CAT veya bant verisinden. Bant Aşağı ve Bant Yukarı düğmeleri yalnızca elle bant değiştirir.';
	@override String get serialTcpNotes => 'Bir ağ seri köprüsü (ser2net, bir seri cihaz sunucusu, socat) ekipmanın seri portunu bir TCP soketine aktarır ve uygulama, kabloyla olduğu gibi köprü üzerinden onunla konuşur. Ekipmanın değil, köprünün adresini ve portunu girin.\n\n- **Yalnızca raw modu.** Telnet veya RFC 2217 modundaki bir köprü akışa kendi baytlarını ekler ve ekipman bunları anlamsız veri olarak okur. ser2net\'te bağlantının accepter\'ını `telnet` olmadan düz `tcp` yapın.\n- **Hızı köprü belirler** ve kabloda olduğu gibi ekipmanın kendi hızıyla eşleşmelidir. Uygulamanın kendini o hatta göre ayarlaması için Gelişmiş Ayarlar altındaki Hız\'ı aynı değere ayarlayın. Ekipmanın sabit tutulmasını istediği bir hattı, örneğin Kenwood\'da RTS\'yi veya SPE amplifikatöründe DTR\'yi de köprü tutmalıdır: uygulama onu değiştiremez.\n- **Aynı anda tek istemci.** Çoğu köprü port başına bir bağlantı kabul eder ve diğerlerini hemen kapatır. Bu durumda bağlantı köprünün belirttiği nedenle başarısız olur ya da köprü neden belirtmezse portu başka bir şeyin, örneğin istasyondaki bir log programının, WSJT-X\'in veya rigctld\'nin kullanıyor olabileceğini söyler.\n- **Uygulama bağlandıktan sonra yarım saniye bekler**, köprü seri portu açarken hiçbir şey göndermez: köprü bundan önce gelen her şeyi atar.';
	@override String get serialTcpBaudRateDescription => 'Köprünün telsizin seri portunu çalıştırdığı hız: telsizin CAT hızı. Hızı köprünün kendi ayarı belirler; bu ayar uygulamaya o hattın ne kadar hızlı olduğunu bildirir.';
	@override String get moreBand => 'Diğer';
	@override String get host => 'Adres';
	@override String get hostDescription => 'Telsizin ağınızdaki ana makine adı veya IP adresi.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Adres gerekli';
	@override String get portInvalid => 'Port 1 ile 65535 arasında olmalı';
	@override String get listenPort => 'Dinlenecek Port';
	@override String get listenPortDescription => 'GPS\'i paylaşan uygulamanın veri göndermek üzere ayarlandığı port.';
	@override String listeningOn({required Object port}) => '${port} portu dinleniyor';
	@override String get connect => 'Bağlan';
	@override String get disconnect => 'Bağlantıyı Kes';
	@override String get stopConnecting => 'Bağlanmayı durdur';
	@override String get remove => 'Kaldır';
	@override String removeTitle({required Object name}) => '${name} kaldırılsın mı?';
	@override String get removeMessage => 'Bu yalnızca onu uygulamadan kaldırır. Ekipmanın ayarları olduğu gibi kalır.';
	@override String unknownType({required Object typeKey}) => 'Tanınmayan ekipman türü "${typeKey}"';
	@override String get report => 'Bildir';
	@override String get reportTitle => 'Bu telsizi bildir';
	@override String get reportIntro => 'Bu telsizin gerçekte hangi model olduğunu ve nasıl gittiğini bize anlatın. Raporunuz Ham2K ekibinin okuduğu bir karta dönüşür; çalıştırma konusunda yazdıklarınız, aynı telsize sahip bir sonraki operatöre yardımcı olabilir.';
	@override String get reportManufacturer => 'Üretici';
	@override String get reportManufacturerDescription => 'Kim üretiyor — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Üretici gerekli';
	@override String get reportModel => 'Model';
	@override String get reportModelDescription => 'Telsizin kendi adlandırdığı şekliyle model — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'Model gerekli';
	@override String get reportOutcome => 'Nasıl gitti?';
	@override String get reportOutcomeWorks => 'İyi çalıştı';
	@override String get reportOutcomeIssues => 'Çalıştı, ama sorunlu';
	@override String get reportOutcomeFails => 'Hiç çalışmadı';
	@override String get reportOutcomeRequired => 'Lütfen nasıl gittiğini bize anlatın';
	@override String get reportComments => 'Yorumlar';
	@override String get reportCommentsPlaceholder => 'Ne çalıştı, ne çalışmadı, sizi şaşırtan herhangi bir şey.';
	@override String get reportHints => 'Sorun giderme ipuçları';
	@override String get reportHintsPlaceholder => 'Diğer kullanıcılar için sorun giderme ipuçları önermek ister misiniz?';
	@override String get reportSend => 'Raporu gönder';
	@override String get reportSending => 'Raporunuz gönderiliyor…';
	@override String reportSent({required Object ref}) => 'Teşekkürler — raporunuz ${ref} olarak kaydedildi.';
	@override String get reportSentNoRef => 'Teşekkürler — raporunuz gönderildi.';
	@override String reportFailed({required Object error}) => 'Rapor gönderilmedi: ${error}';
	@override String get troubleshootingNotes => 'Sorun Giderme Notları';
	@override String get mainVfo => 'Ana VFO';
	@override String get serialPort => 'Seri port';
	@override String get serialPortDescription => 'Telsizin CAT arayüzünün göründüğü port.';
	@override String get serialPortRequired => 'Bir seri port seçin';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'port ${n} / ${total}';
	@override String get serialPortSuggested => 'önerilen';
	@override String get serialPortJustNow => 'Az önce bağlandı';
	@override String get serialPortNoDriver => 'sürücü yok';
	@override String get serialDeviceRequest => 'USB cihazı ekle…';
	@override String get bleDevice => 'Bluetooth LE cihazı';
	@override String get bleDeviceDescription => 'Telsizinizin üzerinden bağlandığı seri köprü; örneğin Mode 4\'teki bir LiNK500MP veya bir BLE seri adaptörü.';
	@override String get bleScan => 'Bluetooth LE cihazlarını tara…';
	@override String get bleScanNoneFound => 'Bluetooth LE cihazı bulunamadı. Köprünün açık, yakında ve Bluetooth LE modunda (LiNK500MP\'de Mode 4) olduğunu kontrol edin.';
	@override String bleScanFailed({required Object reason}) => 'Bluetooth LE taraması çalıştırılamadı: ${reason}';
	@override String get bleOff => 'Bluetooth kapalı.';
	@override String get bleDenied => 'Bluetooth izni verilmedi. Sistem ayarlarından izin verip tekrar deneyin.';
	@override String get bleUnsupported => 'Bu cihazda Bluetooth LE yok.';
	@override String get bleStarting => 'Bluetooth hâlâ başlıyor. Birazdan tekrar deneyin.';
	@override String get bleConnectFailed => 'Bluetooth LE cihazına ulaşılamıyor. Açık, yakında ve başka bir uygulamaya bağlı olmadığını kontrol edin.';
	@override String bleNoSerialService({required Object services}) => 'Bu Bluetooth LE cihazında uygulamanın tanıdığı bir seri hizmet yok. Lütfen hizmetleriyle birlikte bildirin: ${services}';
	@override String get baudRate => 'Hız (baud)';
	@override String get baudRateDescription => 'Telsizin CAT menüsüyle eşleşmelidir. Eşleşmezse telsiz anlamsız veri döndürür ve hata vermez.';
	@override String get serialRtsHigh => 'RTS\'yi yüksek tut';
	@override String get serialRtsHighDescription => 'Yalnızca yanıt vermeden önce RTS bekleyen bir telsiz için; örneğin CAT RTS açık bir Yaesu. Digirig, SignaLink ve çoğu ev yapımı kabloda RTS, PTT\'dir ve yüksek tutulursa telsiz gönderime geçer.';
	@override String get serialDtrHigh => 'DTR\'yi yüksek tut';
	@override String get serialDtrHighDescription => 'Yalnızca gücünü DTR\'den alan bir CAT arayüzü için; örneğin FT-817 için bazı RS-232 kabloları. Birçok kabloda DTR, CW\'yi veya PTT\'yi anahtarlar ve yüksek tutulursa telsiz gönderime geçer.';
	@override String get serialUsbDriver => 'USB çip sürücüsü';
	@override String get serialUsbDriverDescription => 'Otomatik, çoğu adaptörü tanır. Çipi yalnızca port listesinde sürücüsü olmadığı görünen bir adaptör için seçin — çipin adı ambalajında veya bir USB cihaz listesinde yazar.';
	@override String get serialUsbDriverAuto => 'Otomatik';
	@override String get civAddress => 'Telsiz CI-V adresi';
	@override String get civAddressDescription => 'Telsizin CI-V menüsünde gösterildiği gibi, onaltılık. IC-705 fabrikadan A4 olarak gelir.';
	@override String get civAddressInvalid => 'CI-V adresi iki onaltılık basamaktır, 01 ile FF arası';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Bu uygulamadaki Slice ${letter}';
	@override String flexSliceOnApp({required Object app, required Object letter}) => '${app} üzerindeki Slice ${letter}';
	@override String flexSliceOnAppAt({required Object station, required Object app, required Object letter}) => '${station} istasyonunda, ${app} üzerindeki Slice ${letter}';
	@override String flexSliceAt({required Object station, required Object letter}) => '${station} istasyonundaki Slice ${letter}';
	@override String get flexNewSlice => 'Yeni Slice';
	@override String get flexNewSliceRefused => 'Telsiz yeni bir slice açmadı';
	@override String get flexCloseSliceRefused => 'Telsiz slice\'ı kapatmadı';
	@override String get flexStationRefused => 'Telsiz bu uygulamayı istasyon olarak kabul etmedi';
	@override String flexSliceOtherStation({required Object station}) => 'Anahtarlanmadı: Slice\'ı kontrol eden ${station} istasyonuna hâlâ ulaşılmaya çalışılıyor';
	@override String audioProblemOutput({required Object name}) => 'Buradan dinlenemiyor: ${name} çıkışı bağlı değil';
	@override String get audioProblemOutputOpen => 'Buradan dinlenemiyor: ses çıkışı açılmadı';
	@override String get audioProblemRoute => 'Buradan dinlenemiyor: bu uygulama sesini yönlendiremedi';
	@override String audioProblemReceiveCard({required Object name}) => 'Buradan dinlenemiyor: ${name} ses kartı bağlı değil';
	@override String get audioProblemReceiveCardOpen => 'Buradan dinlenemiyor: ses kartı açılmadı';
	@override String get audioProblemDaxChannels => 'Buradan dinlenemiyor: telsizdeki tüm DAX kanalları dolu';
	@override String get audioProblemStream => 'Buradan dinlenemiyor: telsiz ses akışını reddetti';
	@override String get audioProblemStreamUnanswered => 'Buradan dinlenemiyor: telsiz, sesi istendiğinde yanıt vermedi';
	@override String audioProblemMicrophone({required Object name}) => 'Buradan konuşulamıyor: ${name} mikrofonu bağlı değil';
	@override String get audioProblemMicrophoneOpen => 'Buradan konuşulamıyor: mikrofon açılmadı';
	@override String get audioProblemTalkStream => 'Buradan konuşulamıyor: telsiz mikrofon akışını reddetti';
	@override String audioProblemTalkCard({required Object name}) => 'Buradan konuşulamıyor: ${name} ses kartı bağlı değil';
	@override String get audioProblemTalkCardOpen => 'Buradan konuşulamıyor: ses kartı açılmadı';
	@override String get audioProblemTalkCardRefused => 'Gönderim yapılamıyor: telsiz bilgisayarın sesini kabul etmedi';
	@override String get audioProblemTalkNotReady => 'Buradan henüz konuşulamıyor: telsiz mikrofon akışını henüz almadı';
	@override String get audioProblemIpv4 => 'Ses bu bilgisayardan geçemiyor: telsize bir IPv4 adresinden ulaşın';
	@override String get audioProblemEngine => 'Ses bu bilgisayardan geçemiyor: bu uygulamanın ses motoru başlamadı';
	@override String get flexStationNameComputer => 'Bu bilgisayarın SmartSDR Adı';
	@override String get flexStationNameDevice => 'Bu cihazın SmartSDR Adı';
	@override String get flexStationNameDescription => 'SmartSDR\'ın ve telsizin diğer istasyonlarının bu uygulamanın kendi slice\'larını altında listelediği ad. Boş bırakılırsa bu sistemin kullandığı ad olur.';
	@override String get flexCloseSlice => 'Slice\'ı Kapat';
	@override String get flexSliceInvalid => 'Telsizin slice\'larından birini seçin, A ile H arası';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} bu telsizde kullanılmıyor — başka bir slice seçin veya SmartSDR\'da oluşturun';
	@override String get listenToAudio => 'Sesi Dinle';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Telsizin diğer slice\'ları gönderim sırasında almaya devam ediyor';
	@override String get fullDuplexOff => 'Telsizin diğer slice\'ları gönderim sırasında susturuluyor';
	@override String get fullDuplexRefused => 'Telsiz Full Duplex ayarını değiştirmedi';
	@override String get audioMixing => 'Ses Karıştırma';
	@override String get audioVolume => 'Ses Seviyesi';
	@override String get audioOutput => 'Çıkış';
	@override String get audioOutputDefault => 'Sistemin varsayılan çıkışı';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (cihazlar listelenemedi)';
	@override String get audioOnThisComputer => 'Bu Bilgisayarda';
	@override String get audioOnThisDevice => 'Bu Cihazda';
	@override String get audioOnTheRadio => 'Telsizde';
	@override String audioThroughCard({required Object name}) => '${name} üzerinden';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'L';
	@override String get audioBalanceRightShort => 'R';
	@override String audioBalanceOf({required Object name}) => '${name} dengesi';
	@override String get audioBalanceCentered => 'Ortada';
	@override String audioBalanceLeft({required Object percent}) => '%${percent} sol';
	@override String audioBalanceRight({required Object percent}) => '%${percent} sağ';
	@override String audioMute({required Object name}) => '${name} sesini kapat';
	@override String audioUnmute({required Object name}) => '${name} sesini aç';
	@override String get audioMixAllMuted => 'Sessiz';
	@override String audioMixMuted({required Object names}) => 'Sessiz: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (bağlı değil)';
	@override String get receiveAudioDelay => 'Alınan ses için en fazla tamponlama';
	@override String get receiveAudioDelayDescription => 'Yoğun bir ağda kesintisiz kalmak için sesin telsizin ne kadar gerisinde kalabileceği. Daha kısası daha anlıktır ama özellikle Wi-Fi üzerinden daha sık kesilir.';
	@override String get receiveAudioDelay40 => 'Kısa, en fazla 40 ms (kablolu ağ)';
	@override String get receiveAudioDelay100 => 'Orta, en fazla 100 ms';
	@override String get receiveAudioDelay250 => 'Uzun, en fazla 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'En uzun, en fazla 500 ms';
	@override String get microphone => 'Mikrofon';
	@override String get microphoneDefault => 'Sistemin varsayılan girişi';
	@override String get channelNotInUse => 'kullanılmıyor';
	@override String get channelHeldByUnknown => 'başka bir program kullanıyor';
	@override String get flexNoSlices => 'Bu telsiz hiç slice bildirmedi — SmartSDR\'ın çalıştığını ve bu istemcinin abone olabildiğini kontrol edin';
	@override String get spectrumUnsupported => 'Bu telsiz CAT üzerinden spektrum göndermiyor';
	@override String get spectrumRequiresBaud => '115200 bps CAT gerektirir';
	@override String get spectrumNoRadio => 'Bağlı telsiz yok';
	@override String get spectrumWaiting => 'Telsizin spektrumu bekleniyor…';
	@override String get spectrumUnavailable => 'Spektrum görüntüsü kullanılamıyor';
	@override String get spectrumScopeUnavailable => 'Bu SDR kullanılamıyor';
	@override String spectrumScopeFollows({required Object radio}) => 'Bu SDR, ${radio} telsizini takip ediyor';
	@override String get spectrumFlexNoSlice => 'Flex\'te bu telsizin bandını gösterecek boş slice yok';
	@override String get spectrumFlexNotConnected => 'Flex bağlı değil';
	@override String get spectrumFlexRefused => 'Flex bu telsizin bandını göstermek için slice açmadı';
	@override String get spectrumFlexSliceDisconnected => 'Flex\'teki slice\'lardan birinin bağlantısı kesik';
	@override String get spectrumFlexOwnSlice => 'Bu telsiz, kendi skobu olan Flex slice\'larından biri';
	@override String get spectrumNoDaxChannel => 'Bu telsizdeki tüm DAX IQ kanalları kullanımda';
	@override String get spectrumNoPanadapter => 'Bu slice\'ın telsizde bir panadaptörü yok';
	@override String spectrumStreamRefused({required Object code}) => 'Telsiz bir DAX IQ akışını reddetti (hata ${code})';
	@override String get spectrumNoUdp => 'Telsizin spektrum verisi bu cihaza ulaşamıyor';
	@override String get spectrumTciNoIq => 'TCI sunucusundan IQ gelmiyor. Thetis bunu 2.10.3.13 sürümünden itibaren gönderiyor.';
	@override String get spectrumK4Unavailable => 'K4\'ün LAN spektrumu alınamıyor. Yeniden deneniyor…';
	@override String get spectrumK4RemoteUnavailable => 'K4\'ün uzak spektrumu alınamıyor';
	@override String get spectrumScopeRefused => 'Telsiz skop komutlarını reddetti';
	@override String get spectrumOutOfRange => 'Telsizin skobu, gösterebileceği aralığın dışına ayarlanmış';
	@override String get spectrumBandUnsupported => 'Telsizin skobu bu bantta gösterilemiyor';
	@override String spectrumCropped({required Object why}) => 'Daha geniş bir taramadan kırpıldı. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Bu telsizin ${max} dar taraması zaten çalışıyor';
	@override String get spectrumNoSweepToSpare => 'Telsizin ayırabileceği başka tarama yok';
	@override String get spectrumSweepFailed => 'Bu dar tarama çalışmayı durdurdu';
	@override String get civScopeAdjust => 'Bant skobunu otomatik ayarla';
	@override String get civScopeAdjustApp => 'Bant skobunu bu uygulama ayarlasın';
	@override String get civScopeAdjustRadio => 'Telsizin bant skobu ayarlarını olduğu gibi kullan';
	@override String get spectrumSdrNoRadio => 'Bağlı telsizin frekansı bekleniyor…';
	@override String get spectrumSdrNotConnected => 'SDR bağlı değil';
	@override String get spectrumSdrNoIf => 'Bu SDR\'ın ayarlarında telsizin IF frekansını ayarlayın';
	@override String get spectrumSdrUnreachable => 'SDR telsizin bulunduğu frekansa ayarlanamıyor ya da başka bir program onu başka bir frekansa ayarlamış';
	@override String get spectrumSdrServerClosed => 'SDR sunucusuyla bağlantı kesildi. Sunucu meşgul olabilir, bağlı bir alıcısı olmayabilir ya da erişilemiyor olabilir';
	@override String get sdrTuning => 'Anten girişi';
	@override String get sdrTuningDescription => 'Alıcının sinyali nereden aldığı. Kendi anteninde telsizi takip edecek şekilde kendi frekansını ayarlar; telsizin IF çıkışında IF frekansında kalır.';
	@override String get sdrTuningIndependent => 'Kendi anteni';
	@override String get sdrTuningIfTap => 'Telsizin IF çıkışı';
	@override String get sdrIfHz => 'IF frekansı (Hz)';
	@override String get sdrIfHzDescription => 'Yalnızca IF çıkışı için: telsizin IF\'te durduğu frekans, örneğin bir FT-817\'de 68330000.';
	@override String get sdrIfInverted => 'IF ters çevrilmiş';
	@override String get sdrGainDb => 'Kazanç (dB)';
	@override String get sdrGainDbDescription => 'Alıcının otomatik kazancı için boş bırakın.';
	@override String get sdrOffsetHz => 'Frekans ofseti (Hz)';
	@override String get sdrOffsetHzDescription => 'Bir upconverter için alıcıya gönderilen her frekansa eklenir: Ham It Up için 125000000.';
	@override String get sdrPpm => 'Frekans düzeltmesi (ppm)';
	@override String get rtlDirectSampling => 'Doğrudan örnekleme';
	@override String get rtlDirectSamplingDescription => 'Upconverter\'sız bir RTL-SDR V3\'te HF için. RTL-SDR V4 HF\'e upconverter olmadan ulaşır.';
	@override String get rtlDirectSamplingOff => 'Kapalı';
	@override String get rtlDirectSamplingI => 'I kolu';
	@override String get rtlDirectSamplingQ => 'Q kolu';
	@override String get rtlTcpNotAServer => 'Bu bir rtl_tcp sunucusu değil';
	@override String get rtlTcpNotes => 'Bu, dongle\'ın takılı olduğu bilgisayarda **kendi çalıştırdığınız bir rtl_tcp sunucusuna** bağlanır.\n\n- **Başlatmak için** `rtl_tcp -a 0.0.0.0` kullanın, böylece diğer makineler ona ulaşabilir; aynı makinede yalnızca `rtl_tcp` yeterlidir.\n- **Port**, `-p` ile başlatmadıysanız 1234\'tür.\n- **Aynı anda tek program:** rtl_tcp tek bir istemciye hizmet verir. Uygulama yalnızca bir spektrum görüntüsü açıkken bağlanır ve görüntü kapandıktan birkaç saniye sonra bağlantıyı bırakır.\n- **Android\'de** *SDR driver* uygulaması aynı sunucuyu telefonda çalıştırır.';
	@override String get rspTcpNotes => 'Bu, RSP\'nin takılı olduğu ve SDRplay API\'sinin yüklü olduğu bilgisayarda **kendi çalıştırdığınız bir rsp_tcp sunucusuna** bağlanır.\n\n- **Başlatmak için** `rsp_tcp -a 0.0.0.0` kullanın.\n- **Port**, `-p` ile başlatmadıysanız 1234\'tür.\n- **Aynı anda tek program:** sunucu tek bir istemci kabul eder. Uygulama yalnızca bir spektrum görüntüsü açıkken bağlanır.';
	@override String get spyServerNoDevice => 'SpyServer\'a bağlı bir alıcı yok';
	@override String get spyServerNotAServer => 'Bu bir SpyServer değil ya da bu uygulamanın iletişim kurabildiği bir sürüm değil';
	@override String get spyServerGarbled => 'SpyServer\'ın akışı okunamadı';
	@override String get spyServerNoSpectrum => 'SpyServer spektrum göndermiyor';
	@override String get spyServerGain => 'Kazanç adımı';
	@override String get spyServerGainDescription => '0\'dan alıcının en yüksek adımına kadar. Sunucunun kendi kazancını korumak için boş bırakın. Bunu yalnızca sunucuya ilk bağlanan program değiştirebilir.';
	@override String get sdrUsbSerial => 'Seri numarası';
	@override String get sdrUsbSerialDescription => 'Birden fazla alıcı takılıyken hangisinin kullanılacağı. Bulunan ilk alıcıyı kullanmak için boş bırakın.';
	@override String get sdrUsbGain => 'Kazanç adımı';
	@override String get sdrUsbGainDescription => '0 ile 21 arası. Alıcının otomatik kazancı için boş bırakın.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Alıcı açılamadı: ${why}';
	@override String get sdrUsbUnavailable => 'Uygulamanın bu build\'i USB\'deki alıcıları kullanamaz';
	@override String get sdrUsbSdrplayMissing => 'SDRplay API\'si yüklü değil. Bu bilgisayar için SDRplay\'in yazılımını yükleyin, ardından tekrar deneyin';
	@override String get sdrUsbSdrplayOnMac => 'Mac\'te SDRplay alıcısı rsp_tcp üzerinden bağlanır: onu ağ üzerinden SDRplay olarak ekleyin';
	@override String get sdrUsbLost => 'Alıcı durdu. Hâlâ takılı mı?';
	@override String get sdrUsbNotes => 'Bu, alıcıyı arada başka bir yazılım olmadan bu bilgisayarın USB\'si üzerinden açar.\n\n- **Aynı anda yalnızca bir program kullanabilir.** Önce SDR#, SDR++ veya SpyServer\'ı kapatın.\n- **Windows\'ta** alıcı bulunamazsa WinUSB sürücüsü gerekir: bunu Zadig ile ya da SDR# ile gelen sürücü yükleyicisiyle yükleyin.\n- **Linux\'ta** alıcının root olmadan açılabilmesi için bir udev kuralı gerekir, örneğin `/etc/udev/rules.d/52-airspy.rules` içinde:\n  Airspy R2 veya Mini için `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"`, Airspy HF+ için `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"`. Ardından alıcıyı çıkarıp yeniden takın.';
	@override String get sdrUsbSdrplayNotes => 'Bu, SDRplay alıcısını SDRplay\'in Windows ve Linux için kendi yazılımıyla gelen **SDRplay API\'si** üzerinden açar: önce o yazılımı yükleyin.\n\n- **Aynı anda yalnızca bir program kullanabilir.** Önce SDRuno, SDRconnect veya SDR++\'ı kapatın.\n- **Mac\'te** alıcıyı bunun yerine `rsp_tcp` üzerinden bağlayın ve ağ üzerinden SDRplay olarak ekleyin.\n- RSPduo, ilk tuner\'ı üzerinden tek bir alıcı olarak kullanılır.';
	@override String get spyServerNotes => 'Bu, alıcının takılı olduğu bilgisayarda çalışan **Airspy SpyServer\'ına** ya da herkese açık bir SpyServer\'a bağlanır.\n\n- **Port**, sunucunun `spyserver.config` dosyası aksini söylemedikçe 5555\'tir.\n- **Spektrumu sunucu hesaplar** ve saniyede birkaç on kilobayt gönderir, bu yüzden internet üzerinden de çalışır.\n- **Alıcının frekansını yalnızca ilk bağlanan program değiştirebilir.** Başka bir program bağlıyken ekran yalnızca alıcının zaten ayarlı olduğu frekansı gösterir.\n- **Bağlanıp hemen kopuyorsa,** sunucu dolu ya da sunucuya bağlı bir alıcı yok.';
	@override String get n3fjpNoRig => 'N3FJP\'de telsiz arayüzü ayarlanmamış, bu yüzden bu, bir telsizi değil N3FJP\'ye yazılanları izler';
	@override String get winkeyerKeyPort => 'Anahtarlama çıkışı';
	@override String get winkeyerKeyPortDescription => 'Telsizinizin keyer\'ın iki çıkış jakından hangisine takılı olduğu.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Keyer\'ın PTT\'sini kullan';
	@override String get winkeyerPttDescription => 'Bir amplifikatör veya bunu gerektiren bir telsiz için aynı jaktaki PTT hattını anahtarlar. Maniple jakından anahtarlanan bir telsiz için kapalı bırakın.';
	@override String get winkeyerNoAnswer => 'Bu portta hiçbir WinKeyer yanıt vermedi';
	@override String get winkeyerStoppedAnswering => 'WinKeyer gönderim sırasında yanıt vermeyi bıraktı; mesaj iptal edildi';
	@override String get icomControlPort => 'Kontrol portu (UDP)';
	@override String get icomControlPortDescription => 'Telsizin Control Port (UDP) değeri — ağ ayarlarında değiştirilmediyse veya başka bir porta yönlendirilmediyse 50001.';
	@override String get icomSerialPort => 'Seri port (UDP)';
	@override String get icomSerialPortDescription => 'Telsizin Serial Port (UDP) değeri — ağ ayarlarında değiştirilmediyse veya başka bir porta yönlendirilmediyse 50002.';
	@override String get icomPortsDiffer => 'Kontrol ve seri portları farklı olmalı';
	@override String get radioUser => 'Telsiz kullanıcı adı';
	@override String get radioPass => 'Telsiz şifresi';
	@override String get radioLoginDescription => 'Telsizin Network → Remote girişi, WiFi şifreniz değil.';
	@override String get radioUserRequired => 'Telsizin uzaktan kontrol kullanıcı adı gerekli';
	@override String get connectFailedBridgeClosed => 'Köprü bağlantıyı hemen kapattı. İstasyondaki başka bir program telsizin portunu tutuyor olabilir: bir log programı, WSJT-X ya da rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Köprü bağlantıyı hemen kapattı ve şunu söyledi: “${said}”.';
	@override String get connectFailedBusy => 'Cihaz kullanımda';
	@override String get connectFailedDenied => 'Erişim reddedildi';
	@override String get connectFailedDevice => 'Cihaz bulunamadı';
	@override String get connectFailedUnsupported => 'Hiçbir sürücü bu USB adaptörünün çipini tanımıyor. Hangi çip olduğunu biliyorsanız Gelişmiş Ayarlar\'daki USB çip sürücüsü bölümünden seçin.';
	@override String get connectFailedLines => 'RTS/DTR ayarlandığı gibi tutulamadı, bu yüzden port kapatıldı. Başka bir program donanım el sıkışmasını açık bırakmış olabilir — kabloyu çıkarıp yeniden takın.';
	@override String get connectFailedNetwork => 'Telsiz ağda bulunamıyor. Adresini, açık ve erişilebilir olduğunu kontrol edin.';
	@override String connectFailedListenPort({required Object port}) => 'Bu cihazdaki ${port} portu zaten kullanımda. Bu portu dinleyen başka ne varsa kapatın ya da portu değiştirin.';
	@override String connectFailedListen({required Object port}) => '${port} portu dinlenemedi. 1024 ile 65535 arasında bir port seçin.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => '${port} portu dinlenemedi: ${detail}';
	@override String get gpsdNoDevice => 'gpsd\'de GPS alıcısı yok';
	@override String gpsdSaid({required Object message}) => 'gpsd reddetti: ${message}';
	@override String get gpsWaiting => 'NMEA verisi bekleniyor';
	@override String connectFailedReplyPort({required Object port}) => 'Bu cihazdaki ${port} portu zaten kullanımda ve yanıtlar oraya geliyor. Bu portu dinleyen başka ne varsa — başka bir PstRotator düğümü dahil — kapatın ya da portu değiştirin.';
	@override String get connectFailedTimeout => 'Telsiz zamanında yanıt vermedi. Açık ve erişilebilir olduğunu kontrol edin.';
	@override late final _Translations$settings$station$models$tr models = _Translations$settings$station$models$tr._(_root);
	@override late final _Translations$settings$station$transports$tr transports = _Translations$settings$station$transports$tr._(_root);
	@override String get troubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get ft891Troubleshooting => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Telsizde CAT RTS kapalı ya da RTS\'yi yüksek tut açık olmalı.** **CAT RTS** açıkken (FT-891 menüsü **05-08**) telsiz, RTS düşükken sessiz kalır — port açılırken bir kez yanıt verip sonra susabilir. Telsizin kendi USB portu seçildiğinde Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** açılır. Digirig, SignaLink veya çoğu ev yapımı kabloda RTS, PTT\'dir ve onu yüksek tutmak vericinizi anahtarlar: bunun yerine telsizde CAT RTS\'yi kapatın.\n- **Hız eşleşmeli**: telsizin CAT RATE ayarıyla (menü **05-06**). Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez, asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get yaesuBinaryTroubleshooting => 'Bu telsiz Yaesu\'nun eski beş baytlık CAT protokolünü konuşur ve bir şey ters gittiğinde hiç yanıt vermez. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Kablo seviyeleri dönüştürmeli.** Arkadaki CAT jakı ne RS-232 ne de USB\'dir; CT-62 ya da eşdeğer bir adaptör gerekir. Düz bir ses ya da veri kablosu CAT için çalışmaz.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsüyle (FT-817\'de **#14**, FT-857 ya da FT-897\'de **#19**). Eşleşmezse telsiz hiçbir şey döndürmez, asla hata vermez.\n- **Bu portta hiçbir şeyin RTS ya da DTR\'yi yükseltmesine izin vermeyin.** Bu telsizler için çoğu kabloda bu hatlar PTT ve anahtarlamadır. DTR\'den beslenen eski bir arayüz istisnadır: onun için Gelişmiş Ayarlar altındaki **DTR\'yi yüksek tut** seçeneğini açın.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu sürücü Yaesu\'nun yayımladığı CAT tablosundan yazıldı ve bu telsizlerden birinde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get tenTecTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get tenTecEagleTroubleshooting => '- **Arkadaki USB-B portu CAT bağlantısıdır.** Telsiz bir USB seri port olarak görünür; Windows\'ta Ten-Tec\'in USB to UART sürücüsü gerekir, bu sürücü Aygıt Yöneticisi\'nde "USB to UART (COMx)" olarak görünür.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar, Ten-Tec\'in firmware güncelleyicisi de öyle.\n- **Filtre genişliğini uygulamadan ayarlamak, telsiz kapatılıp yeniden açılana kadar BW düğmesini devre dışı bırakır.** Telsiz bu şekilde çalışır.\n\nBu sürücü Ten-Tec\'in programcı referans kılavuzundan yazıldı. Kısmen çalışıyorsa, telsizin menüsündeki firmware sürümüyle birlikte bildirmeniz faydalı olur.';
	@override String get tenTecOrionTroubleshooting => '- **SERIAL DATA portuna düz bağlantılı bir DB-9 seri kablo kullanın**, null-modem kablo değil.\n- **Bu seçenek RTS\'yi yüksek tutar**, çünkü Orion el sıkışma için RTS ve CTS kullanır. Digirig gibi PTT\'yi RTS\'den anahtarlayan bir arayüzde Gelişmiş Ayarlar altındaki RTS\'yi yüksek tut seçeneğini kapatın, yoksa uygulama bağlanır bağlanmaz telsiz göndermeye başlar.\n- **Uygulamadan CW göndermek için telsizin dahili keyer\'ı açık olmalı.** Kapalıyken telsiz uygulamanın gönderdiğini yok sayar.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu sürücü Ten-Tec\'in programcı referans kılavuzundan yazıldı ve bir Orion\'da denenmedi. Kısmen çalışıyorsa, telsizin menüsündeki firmware sürümüyle birlikte bildirmeniz faydalı olur.';
	@override String get tenTecNoCw => 'Bu telsizin firmware\'i uygulamadan CW almıyor. Ten-Tec bunu Orion firmware 1.366\'da ekledi.';
	@override String get tenTecKeyerOff => 'Telsizin dahili keyer\'ı kapalı, bu yüzden uygulamadan gönderilen CW\'yi yok sayıyor. Keyer\'ı telsizin menüsünden açın.';
	@override String get guohetecTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get guohetecTroubleshooting => 'Q900\'ün iki CAT protokolü vardır ve bu seçenek FT-817 taklidi yerine telsizin kendi protokolünü kullanır. Burada FT-817\'yi değil, **Guohetec Q900**\'ü seçin — taklit daha az komut destekler ve telsiz hangisini kullandığını söylemez.\n\n- **USB-C kablosu CAT bağlantısıdır** ve ses kartını da bağlar. Bu bağlantıda hız önemli değildir; port hangi değere ayarlanırsa ayarlansın bunu yok sayar.\n- **Bu portta hiçbir şeyin RTS ya da DTR\'yi yükseltmesine izin vermeyin.** Seri kabloda bu hatlar PTT ve anahtarlamadır.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **İkinci nesil bir telsiz birinci nesilden farklı davranır.** Menu\'ye uzun basın, ardından About\'a girin: HW 2.0 ikinci nesildir.\n\nBu sürücü üreticinin yayımladığı protokolden yazıldı ve bu telsizlerden birinde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get thetisTroubleshootingTitle => 'Telsiz bağlanmıyorsa ya da bağlanıyor ama takip etmiyorsa';
	@override String get thetisTroubleshooting => 'Bu, telsizin kendisine değil, telsizi çalıştıran program olan **Thetis**\'e bağlanır: ANAN\'ın kendi CAT\'i yoktur.\n\n- **Thetis\'in CAT sunucusu çalışıyor olmalı.** Thetis\'te Setup → Serial/Network/Midi CAT → Network altında **Server Running** kutusunu işaretleyin. Bu, TCI sunucusu değildir; o ayrı bir şeydir.\n- **Port**, orada değiştirmediyseniz 13013\'tür.\n- **Başka bir bilgisayardan** bağlanmak için Thetis\'in sunucusu 127.0.0.1 yerine ağ adresini dinlemeli ve güvenlik duvarı porta izin vermelidir.\n- **Nominal güç**, drive tam açıkken verilen çıkış gücüdür: çoğu ANAN\'da 100 W, 8000DLE\'de 200 W, 10E\'de 10 W. Uygulama gücü bunun yüzdesi olarak ayarlar.\n- **CW mesajları Thetis\'in CWX keyer\'ı üzerinden gönderilir.** Bir mesaj gönderilmezse Thetis\'te CWX penceresini açıp tekrar deneyin.\n\nBu seçenek Thetis\'in yayımlanmış CAT referansından yazıldı ve bir telsizde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get tciTroubleshootingTitle => 'Telsiz bağlanmıyorsa ya da bağlanıyor ama takip etmiyorsa';
	@override String get thetisTciTroubleshooting => 'Bu, telsizin kendisine değil, telsizi çalıştıran program olan **Thetis**\'e **TCI** üzerinden bağlanır: ANAN\'ın kendi CAT\'i yoktur. Thetis\'in **TCI sunucusu** çalışıyor olmalı; bu sunucu Thetis\'in Setup bölümünde, TCP/IP CAT sunucusundan ayrı olarak ayarlanır. Bant skobu için Thetis 2.10.3.13 veya sonrası gerekir.';
	@override String get expertSdrTciTroubleshooting => 'Bu, telsizi çalıştıran program olan **ExpertSDR3**\'e **TCI** üzerinden bağlanır. ExpertSDR3\'ün **TCI sunucusu** ayarlarından açılmalıdır.';
	@override String get tciTroubleshooting => '- **Port**, orada değiştirmediyseniz 50001\'dir. ExpertSDR2 40001\'i kullanıyordu.\n- **Başka bir bilgisayardan** bağlanmak için sunucu 127.0.0.1 yerine ağ adresini dinlemeli ve güvenlik duvarı porta izin vermelidir.\n- **Nominal güç**, drive tam açıkken verilen çıkış gücüdür. Uygulama gücü bunun yüzdesi olarak ayarlar.\n\nBu seçenek TCI spesifikasyonundan yazıldı ve bir telsizde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get yaesuTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get yaesuTroubleshooting => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **CAT RTS telsizde kapalı (OFF) olmalı.** Açıkken telsiz, uygulamanın düşük tuttuğu bir el sıkışma hattını bekler. Digirig, SignaLink veya çoğu ev yapımı kabloda aynı hat PTT\'dir; onu yükseltmek vericinizi anahtarlar. Telsizin kendi USB portunda alternatif, Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** seçeneğidir. Bu ayarın yeri modele göre değişir (FT-891\'de menü **05-08**).\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **Modlar FT-891\'in tablosunu izler.** Yaesu serisinin çoğu buna uyar; ancak modlarını farklı numaralandıran bir telsizde bu modlar yanlış gösterilir ve yanlış ayarlanır. Frekans bundan etkilenmez.';
	@override String get ftdx3000Troubleshooting => '**Telsizin USB portu üzerinden CAT için Menü 037 CAT SELECT, USB olmalı**; RS232C\'ye ayarlıysa CAT arkadaki jaktadır.\n\nBu seçenek yayımlanmış CAT belgelerine göre yazıldı ve bir FTDX3000\'de denenmedi. Yarım yamalak çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get yaesuRs232Troubleshooting => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **CAT jakı RS-232\'dir.** USB-seri adaptör ve düz bağlantılı (straight-through) bir DB-9 kablosu gerekir — null-modem kablosu hatları çaprazlar ve telsiz hiçbir şey almaz.\n- **CAT RTS telsizde kapalı (OFF) olmalı.** Açıkken telsiz, Gelişmiş Ayarlar altında **RTS\'yi yüksek tut** açık değilse uygulamanın düşük tuttuğu bir el sıkışma hattını bekler.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu seçenek yayımlanmış CAT belgelerine göre yazıldı ve bu telsizlerden birinde denenmedi. Yarım yamalak çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get yaesuUsbTroubleshooting => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Telsizin iki USB portundan ilkini kullanın.** CAT normalde ilkindedir (Windows\'ta **Enhanced** COM portu); ikincisi (**Standard**) PTT ve anahtarlama içindir. Seçici, ikisini ayırt edebildiği her durumda ilkini gösterir.\n- **Telsizde CAT RTS kapalı ya da RTS\'yi yüksek tut açık olmalı.** Telsizin **CAT RTS** menüsü açıkken telsiz, RTS düşük olduğu sürece sessiz kalır — port açılırken bir kez yanıt verip sonra susabilir. Telsizin kendi USB portu seçildiğinde Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** açılır. Digirig, SignaLink veya çoğu ev yapımı kabloda RTS, PTT\'dir ve onu yüksek tutmak vericinizi anahtarlar: bunun yerine telsizde CAT RTS\'yi kapatın.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.';
	@override String get k4SerialNotes => 'K4\'ü arkadaki USB-B (PC) soketinden bağlayın. CAT için USB-PC1 veya USB-PC2 kullanılabilir; kullanılmayan bir port seçin ve telsizdeki Serial USB-PCn: Baud Rate ayarını ona göre eşleştirin. Bu uygulama 38400 değerini önceden doldurur; gerekirse değiştirin. Başka bir uygulama diğer portu veya Ethernet\'i kullanmalıdır.\n\nBu bağlantı telsizi ve keyer\'larını kontrol eder; bu uygulamaya ses göndermez.';
	@override String get k4TcpNotes => 'K4\'ün Ethernet soketini yerel ağınıza bağlayın. Ana makine adını veya IP adresini ve CAT portu olarak 9200\'ü girin. Bir panadaptör veya şelale görünürken bu uygulama aynı ana makineyi sabit 9201 portunda kullanır; CAT portunu değiştirmek spektrum portunu değiştirmez.\n\nSpektrum ana alıcıyı gösterir. Yakınlaştırma, referans ayarı ve hız kontrolleri yalnızca bu uygulamanın görüntüsünü etkiler. Ses akışı desteklenmez.';
	@override String get k4PowerTimeout => 'Telsiz çıkış aralığını onaylamadığı için K4 gücü değiştirilmedi. Tekrar deneyin.';
	@override String get k4RemoteNotes => 'K4\'ünüzde uzaktan erişimi etkinleştirin ve ağ şifresini girin. Main ve Sub, telsiz kontrolü ve spektrum için tek bir şifreli bağlantıyı paylaşır. Varsayılan port 9204\'tür; uzaktan bağlanırken yönlendirdiğiniz portu girin.\n\nSes çalma ve mikrofon akışı desteklenmez.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'K4\'ün Sub alıcısı kapalı';
	@override String get k4RemotePasswordRequired => 'Güvenli bağlanmak için K4\'ün ağ şifresini girin.';
	@override String get k4RemoteHandshakeFailed => 'K4 güvenli bir bağlantı kuramadı. Ağ şifresini ve uzaktan erişim ayarlarını kontrol edin.';
	@override String get k4RemoteUnreachable => 'K4\'ün güvenli bağlantısına ulaşılamadı. Adresini, portunu ve uzaktan erişim ayarlarını kontrol edin.';
	@override String get k4PowerRange => 'K4 gücü 0,1–110 W olmalıdır; transverter miliwatt çıkışı etkinken 0,0001–0,01 W.';
	@override String get k3CwVoxOff => 'CW için VOX kapalı, bu yüzden telsiz yalnızca yan ton (sidetone) verir. Havaya çıkmak için telsizdeki VOX düğmesine kısaca basın.';
	@override String get elecraftTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get elecraftTroubleshooting => 'Elecraft telsizler Kenwood CAT konuşur; hem KX2 hem KX3 bu şekilde denendi — her iki yönde VFO, mod değiştirme ve CW sıfır vuruşu (zero-beat) çalışıyor.\n\nTelsiz yanıt vermiyorsa sebep neredeyse her zaman şunlardan biridir:\n\n- **Hız eşleşmeli**: telsizin menüsünde **RS232** altında ayarlanan hızla aynı olmalı. Bu telsizler fabrikadan 38400 ile gelir. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\n**Frekans doğru ama mod yanlışsa** bize bildirin. KX2 ve KX3 seçenekleri modu, telsizin durum yanıtındaki bir konumdan okur; bu konumu gördüğümüz telsizlere göre belirledik. Modu başka bir yere koyan bir firmware\'i ancak bir rapor sayesinde öğrenebiliriz.\n\nK3 hakkında henüz hiçbir rapor gelmedi; kullanıyorsanız ne olduğunu lütfen bize bildirin. K4\'ün kendi seçeneği vardır.';
	@override String get lab599TroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get lab599Troubleshooting => 'TX-500 serisi Kenwood CAT konuşur. Frekans ve mod bir LiNK500MP üzerinden denendi; güç ve göstergeler Lab599\'un CAT referansına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\n- **Hız eşleşmeli**: telsizin CAT ayarıyla aynı olmalı; değiştirmediyseniz 9600\'dür. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Telsizde CAT protokolünü seçin.** TS-2000 frekans, mod ve gücü kapsar. LAB599 ise ayrıca uygulamanın telsizi DIG\'e geçirmesine, DIG\'de gönderim yaptığını görmesine ve besleme voltajını okumasına izin verir.\n- **LiNK500MP üzerinden** bağlanırken CAT kontrolünü arayüze devretmek için VFO düğmesini yaklaşık üç saniye basılı tutun.\n- **LiNK500MP\'nin modunu bağlantıya göre ayarlayın**: Bluetooth için Mode 3, Bluetooth LE için Mode 4. Başka bir modda Bluetooth LE taraması onu bulamaz.\n- **Bluetooth üzerinden** LiNK500MP iki seri port olarak eşleşir ve yalnızca biri CAT taşır. Telsiz sessiz kalırsa diğerini seçin.';
	@override String get lab599TroubleshootingIos => 'TX-500 serisi Kenwood CAT konuşur. Frekans ve mod bir LiNK500MP üzerinden denendi; güç ve göstergeler Lab599\'un CAT referansına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\n- **Taramadan önce LiNK500MP\'yi Mode 4\'e**, yani Bluetooth LE moduna alın. Başka bir modda iPhone veya iPad onu bulamaz.\n- **CAT kontrolünü LiNK500MP\'ye devredin**: telsizin VFO düğmesini yaklaşık üç saniye basılı tutun.\n- **Telsizde CAT protokolünü seçin.** TS-2000 frekans, mod ve gücü kapsar. LAB599 ise ayrıca uygulamanın telsizi DIG\'e geçirmesine, DIG\'de gönderim yaptığını görmesine ve besleme voltajını okumasına izin verir.';
	@override String get rgoTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get rgoTroubleshooting => 'RGO ONE, firmware 1.11 veya sonrasında (sizinkini menü 37 gösterir) USB portu üzerinden Kenwood CAT konuşur. Frekans, mod, gönderim, güç, S-metre ve CW anahtarlama telsiz üzerinde denendi.\n\n- **USB portunu kullanın.** Seri port olarak görünür ve her hızda yanıt verir: menü 22 yalnızca arkadaki TTL CAT portunun hızını ayarlar.\n- **RTS\'yi yüksek tut ve DTR\'yi yüksek tut kapalı kalsın** (Gelişmiş Ayarlar altında). Menü 32 ve 33 açıkken telsiz CW\'yi DTR ile anahtarlar ve RTS ile gönderime geçer.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.';
	@override String get kenwoodTroubleshootingTitle => 'Telsiz bağlanıyor ama frekans göstermiyorsa';
	@override String get kenwoodTroubleshooting => 'Bu sürücü Kenwood TS-590SG ve TS-480, QRP Labs QMX ve QCX-mini ile Elecraft KX2 ve KX3 üzerinde doğrulandı. Serinin geri kalanı yayımlanmış CAT referanslarına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\nTelsiz yanıt vermiyorsa sebep neredeyse her zaman şunlardan biridir:\n\n- **Hız eşleşmeli**: telsizin CAT menüsündeki hızla aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **Bazı telsizlerde CAT\'in menüden etkinleştirilmesi gerekir**; bu yapılmadan hiç yanıt vermezler.\n- **Kenwood telsizler RTS bekler**: CAT portları onu el sıkışma için kullanır, bu yüzden RTS\'yi yüksek tut (Gelişmiş Ayarlar altında) açık olmalı. Bu ayar varsayılan olarak açık gelmeden önce kurulmuş bir bağlantıda kapalı olabilir. Digirig veya PTT\'yi RTS ile anahtarlayan başka bir kabloda bu ayarı kapatın, yoksa telsiz gönderime geçer.\n\n**Birçok SDR ön ucu aynı protokolü konuşur**, bu yüzden bu seçenek onlar için de denemeye değer; Elecraft telsizler ayrı olarak, Elecraft altında listelenir. Frekans doğru ama mod yanlış ya da eksikse, seri boyunca farklılık gösteren tek kısım budur — uygulama modu telsizden çıkarır, olmazsa doğrudan sorar; bu yüzden mod yalnızca biraz gecikmeli gelebilir.';
	@override String get statusConnected => 'Bağlı';
	@override String get statusLost => 'Bağlantı kesildi';
	@override String get notConfigured => 'Yapılandırılmadı';
	@override String get currentConfiguration => 'Mevcut Yapılandırma';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Mesajlar araya girmek yerine sıraya alınır';
	@override String get so2rQueueMessagesDescription => 'İki telsiz kullanırken bir telsizin mesajı, diğeri gönderim yaparken onu kesmek yerine bekler.';
	@override String get so2rSwitch => 'SO2R Switch';
	@override String so2rSwitchBuiltIn({required Object radio}) => '${radio} içinde yerleşik';
	@override String get so2rSwitchComputer => 'Bu Bilgisayar';
	@override String get so2rSwitchSettings => 'SO2R switch ayarları';
	@override String get so2rStereo => 'Stereo: Telsiz A solda, Telsiz B sağda';
	@override String get so2rListenWhileTransmitting => 'Gönderim sırasında diğer telsizi dinle';
	@override String get noRadioBSelected => 'Telsiz B seçilmedi';
	@override String get radioMode => 'Telsiz Modu';
	@override String get keyerNotSupported => 'Mevcut telsiz desteklemiyor';
	@override String get catControlPreferences => 'CAT Kontrol Tercihleri';
	@override String get chooseTransceiver => 'Telsiz seç';
	@override String get configurationSection => 'Daha fazla ayrıntı';
	@override String get noTransceiverSelected => 'Telsiz seçilmedi';
	@override String makeMainVfo({required Object name}) => 'Ana VFO için ${name} kullan';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		zero: 'Telsiz yok',
		one: '${count} telsiz',
		other: '${count} telsiz',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} anten',
		other: '${count} anten',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} diğer cihaz',
		other: '${count} diğer cihaz',
	);
	@override String get equipmentInventory => 'Ekipman Envanteri';
	@override String get equipmentInUse => 'Telsiz Kontrolleri';
	@override String get noTransceiver => 'Yok';
	@override String get peerRadioNotAvailable => 'Mevcut değil';
	@override String peerRadioOnDevice({required Object device}) => '${device} üzerinde';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} başka bir cihazda';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Bu telsiz ${device} cihazına bağlı. Bağlantısı ve ayarları o cihazda yapılandırılır.';
	@override String get antennaInUse => 'Kullanılan Anten';
	@override String get loggedKey => 'Kullanılan Maniple';
	@override String get chooseLocationSource => 'Konumun nereden alınacağını seçin';
	@override String locationFromThis({required Object name}) => 'Konumu ${name} kaynağından al';
	@override late final _Translations$settings$station$systemLocation$tr systemLocation = _Translations$settings$station$systemLocation$tr._(_root);
	@override String get scopeInUse => 'Spektrum Kaynağı';
	@override String get scopeRadiosOwn => 'Telsizin kendi skobu';
	@override String get split => 'Split';
	@override String get splitSwap => 'A/B Değiştir';
	@override String get splitCopy => 'A\'yı B\'ye Kopyala';
	@override String get splitMode => 'Mod';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX A\'da, TX ve frekans ayarı B\'de)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX ve frekans ayarı A\'da, TX B\'de)';
	@override String get secondReceiver => 'İkinci Alıcı';
	@override String get secondReceiverFollows => 'İkinci Alıcının İzlediği';
	@override String get secondReceiverFollowsNothing => 'Hiçbiri, kendi başına ayarlanır';
	@override String get secondReceiverFollowsReceive => 'Alış frekansı';
	@override String get secondReceiverFollowsTransmit => 'Gönderim frekansı';
	@override String get keyInUse => 'CW Anahtarlama';
	@override String get phoneKeying => 'Telefon Anahtarlama';
	@override String get phoneKeyingNone => 'Yok';
	@override String phoneKeyingRadio({required Object radio}) => '${radio} içindeki hafızalar';
	@override String get phoneKeyingComputer => 'Bu bilgisayardaki ses';
	@override String get phoneKeyingComputerWords => 'Bu bilgisayardaki ses ve sözcükler';
	@override String get phoneKeyingOff => 'Telefon anahtarlama kapalı';
	@override String get computerVoiceSettings => 'Bilgisayar Sesi';
	@override String get cwKeyingOptions => 'CW Anahtarlama Seçenekleri';
	@override String get noneSelected => 'Yok';
	@override String get moreSettings => 'Diğer Ayarlar';
	@override String get icomCivTroubleshootingTitle => 'Aynı telsiz için iki seri port görünüyorsa';
	@override String get icomCivTroubleshooting => 'IC-705 dahil birçok Icom telsizi aynı anda **iki** USB seri port sunar (Icom bunlara Port A ve Port B der) ve ikisi de varsayılan olarak CI-V\'ye ayarlıdır. Ne bu uygulama ne de işletim sisteminiz bunları bundan öte ayırt edebilir: aynı USB üretici/ürün kimliği iki kez görünür, burada bazen `#2` ekiyle işaretlenir. **Doğru olan genellikle Port A\'dır** — normalde işletim sisteminizin veya tarayıcınızın listelediği ilk port; bu uygulama iki portu ayırt edebildiğinde onu önerilen olarak işaretler. Komutlar gidiyor ama telsiz hiç yanıt vermiyorsa sonra diğer portu deneyin.';
	@override String get civAddressTroubleshootingTitle => 'Telsiz hiç yanıt vermiyorsa';
	@override String get civAddressTroubleshooting => '- **CI-V adresi eşleşmeli**: telsizin menüsündekiyle aynı olmalı. Bu seçenek, modelin fabrika adresini önceden doldurur; ancak bir CI-V veri yolunu paylaşan bir telsizde değiştirilen şey tam da bu adrestir. Yanlış adrese gönderilen bir çerçeve sessizce yok sayılır; bu da tıpatıp ölü bir kablo gibi görünür.\n- **Hız eşleşmeli**: telsizin CI-V BAUD RATE ayarıyla (USB\'de CI-V USB Baud Rate) aynı olmalı. Telsizi burada gösterilen sayıya ayarlayın, **Auto\'ya değil**. Auto\'dayken IC-7300 dahil bazı telsizler bağlanır ve bir dakika kadar sonra yanıt vermeyi bırakır.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-V adresi eşleşmeli**: telsizin menüsündekiyle aynı olmalı. Bu seçenek, modelin fabrika adresini önceden doldurur; ancak bir CI-V veri yolunu paylaşan bir telsizde değiştirilen şey tam da bu adrestir. Yanlış adrese gönderilen bir çerçeve sessizce yok sayılır; bu da tıpatıp ölü bir kablo gibi görünür.\n${speed}\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.';
	@override String get icomUsbSpeedFollows => '- **Ayarlanacak bir hız yok.** USB üzerinden bu telsiz bilgisayarın kullandığı hızda konuşur; bu seçenek her zaman skobun ihtiyaç duyduğu hız olan 115200\'ü kullanır.';
	@override String get ic7610UsbSpeed => '- **CI-V USB Baud Rate\'i 115200\'e ayarlayın**; skop buna ihtiyaç duyduğu için bu seçenek her zaman bu hızı kullanır — **Auto değil**. Başka bir hıza ayarlı telsiz sessizlikle yanıt verir.';
	@override String get civTransceiveTitle => 'Uygulama telsizi geç izliyorsa';
	@override String get civTransceive => 'Uygulama, telsizde yapılan bir frekans veya mod değişikliğini göstermek için birkaç saniye bekliyorsa telsizin **CI-V Transceive** ayarını açın (güncel modellerin çoğunda SET > Connectors > CI-V altında). Açıkken telsiz her değişikliği olduğu anda bildirir. Kapalıyken uygulama değişikliği ancak bir sonraki sorduğunda, birkaç saniyede bir görür.';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2**, burada önceden doldurulan `94` yerine `B6` adresiyle gelir — bunun yerine IC-7300 MK2 seçeneğini seçin.';
	@override String get ic705PortNote => '\n- **IC-705**, ikisi de telsizin adını taşıyan iki USB seri port sunar. CI-V bunların **ilkindedir**; seçici, ikisini ayırt edebildiği her durumda onu gösterir.';
	@override String get ic7760PortNote => '\n- **IC-7760**, sunduğu iki USB seri porttan **Port A** üzerinde CI-V konuşur.';
	@override String get x6100PortNote => '\n- **X6100**, CI-V\'yi **DEV** portunda konuşur — sunduğu iki seri porttan ikincisi ve seçicinin gösterdiği port.';
	@override String get rigctldTroubleshootingTitle => 'Uygulama bağlanamıyorsa';
	@override String get rigctldTroubleshooting => 'Bu, telsize doğrudan değil, **kendiniz çalıştırdığınız bir rigctld servisine** bağlanır — telsizle Hamlib\'in arka ucu konuşur ve yüzlerce modeli destekler.\n\n- **Servis zaten çalışıyor olmalı**, ör. `rigctld -m 1035 -r /dev/ttyUSB0`. Telsizinizin model numarasını `rigctl -l` ile bulun.\n- **Başka bir makineden** bağlanmak için servisi `-T 0.0.0.0` ile başlatın: varsayılan olarak rigctld yalnızca çalıştığı makineden gelen bağlantıları kabul eder.\n- Servisi `-t` ile başlatmadıysanız **port** 4532\'dir.\n- Bağlandıktan sonra frekansın görünmemesi genellikle servisin kendisinin telsize ulaşamadığı anlamına gelir. Servisin çalıştığı makinede `rigctl -m 2 f` ile test edin.';
	@override String get flrigTroubleshootingTitle => 'Uygulama bağlanamıyorsa';
	@override String get flrigTroubleshooting => 'Bu, telsize doğrudan değil, **kendiniz çalıştırdığınız bir flrig programına** bağlanır — telsizle flrig konuşur ve çoğu marka ve modeli destekler.\n\n- **flrig zaten çalışıyor olmalı**, telsizi yapılandırılmış ve bağlı olarak.\n- **Port**, flrig yapılandırmasında (Config → Setup → Server) değiştirmediyseniz 12345\'tir.\n- **Başka bir bilgisayardan** bağlanıyorsanız flrig sunucusuna erişilebildiğinden emin olun. Tüm arayüzleri dinler, ancak güvenlik duvarınız aynı fikirde olmayabilir.\n- Bağlandıktan sonra frekans görünmüyorsa, genellikle flrig\'in kendisi telsize ulaşamıyordur. flrig ekranının telsizin frekans düğmesini takip ettiğini kontrol edin.';
	@override String get hrdTroubleshootingTitle => 'Uygulama bağlanamıyorsa';
	@override String get hrdTroubleshooting => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan Ham Radio Deluxe Rig Control\'e** bağlanır — telsizle HRD konuşur.\n\n- **Rig Control zaten çalışıyor olmalı** ve telsize bağlı olmalı.\n- **IP sunucusu etkin olmalı.** Rig Control diğer programlarla yalnızca onun üzerinden konuşur.\n- **Port**, IP sunucusunun ayarlarında değiştirmediyseniz 7809\'dur.\n- **Başka bir bilgisayardan** bağlanıyorsanız güvenlik duvarınızın bağlantıya izin verdiğinden emin olun.\n\nBu seçenek, HRD protokolünün yayımlanmış açıklamalarına dayanarak yazıldı ve HRD ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get n3fjpTroubleshootingTitle => 'Uygulama bağlanamıyorsa';
	@override String get n3fjpTroubleshooting => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan bir N3FJP log programına** bağlanır — telsizle N3FJP konuşur.\n\n- **Programın API\'si açık olmalı**: Settings → Application Program Interface altında **TCP API Enabled** seçeneğini işaretleyin.\n- **Port**, orada değiştirmediyseniz 1100\'dür.\n- Telsizi takip etmek veya frekansını ayarlamak için **N3FJP\'de bir telsiz arayüzü kurulu olmalı**. Arayüz yoksa yalnızca giriş penceresine yazılanları bildirir.\n- N3FJP yalnızca bant, mod ve frekans bildirir: güç ve gönderim durumu bildirmez.\n\nBu seçenek, N3FJP\'nin yayımlanmış API\'sine dayanarak yazıldı ve N3FJP ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get commanderTroubleshootingTitle => 'Uygulama bağlanamıyorsa';
	@override String get commanderTroubleshooting => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan DXLab Commander\'a** bağlanır — telsizle Commander konuşur.\n\n- **Commander zaten çalışıyor olmalı** ve telsize bağlı olmalı.\n- **Ağ hizmeti açık olmalı**: Commander\'ın Configuration penceresindeki Radio panelinde bulunan **Net Serv** düğmesi.\n- **Port** 52002\'dir: Net Serv\'in **Base Port** değeriyle (değiştirmediyseniz 52000) başlayan bloğun üçüncü portu.\n- **Başka bir bilgisayardan** bağlanıyorsanız güvenlik duvarınızın bağlantıya izin verdiğinden emin olun.\n\nBu seçenek, Commander\'ın yayımlanmış TCP mesajlarına dayanarak yazıldı ve Commander ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.';
	@override String get ic705TroubleshootingTitle => 'Telsiz hiç yanıt vermiyorsa';
	@override String get ic705Troubleshooting => 'Telsizin **tek** bir uzaktan kontrol oturumu vardır. Giriş yok sayılıyorsa, o oturumu neredeyse her zaman başka bir şey kullanıyordur.\n\n- **Diğer istemcileri kapatın.** Aynı telsize bağlı wfview veya RS-BA1 o tek oturumu tutar ve bu sürede buradaki giriş yok sayılır.\n- **Telsizin ağ ayarlarını kontrol edin.** WLAN açık olmalı, telsiz aynı ağda olmalı ve uzaktan kontrol (Network) işlevi etkin olmalı.\n- **Portlar eşleşmeli**: telsizin Control Port ve Serial Port (UDP) değerleriyle ya da onlara yönlendirilen portlarla. Yanlış port, kapalı bir telsiz gibi sessizlikle karşılanır.\n- Takılı kalırsa **telsizin WLAN\'ını kapatıp açın**. Bu, telsizde takılı kalmış bir oturumu güvenilir şekilde temizler.\n\n**Yanlış şifre açıkça reddedilir**, sessizlikle karşılanmaz. "Reddedildi" mesajı yerine buraya geldiyseniz sorun şifrede değildir.';
	@override String get icomLanTroubleshooting => 'Telsizin **tek** bir uzaktan kontrol oturumu vardır. Giriş yok sayılıyorsa, o oturumu neredeyse her zaman başka bir şey kullanıyordur.\n\n- **Diğer istemcileri kapatın.** Aynı telsize bağlı wfview, RS-BA1 veya Icom\'un Remote Utility\'si o tek oturumu tutar ve bu sürede buradaki giriş yok sayılır.\n- **Telsizin ağ ayarlarını kontrol edin.** LAN portu bu cihazla aynı ağa bağlı olmalı, **Network Control** açık olmalı ve kullanıcı adı ile şifre telsizde bir ağ kullanıcısı olarak tanımlı olmalı.\n- **Portlar eşleşmeli**: telsizin Control Port ve Serial Port (UDP) değerleriyle ya da onlara yönlendirilen portlarla. Yanlış port, kapalı bir telsiz gibi sessizlikle karşılanır.\n- **Bağlanıyor ama hiç yanıt vermiyorsa**, buradaki CI-V adresi telsizin CI-V ADDRESS menüsündekiyle eşleşmeli. Bu seçenek, modelin fabrika adresini önceden doldurur.\n- Takılı kalırsa **telsizi kapatıp açın**.';
	@override String get statusStale => 'Yanıt vermiyor';
	@override String get statusDisconnected => 'Bağlı değil';
	@override String get statusConnecting => 'Bağlanıyor…';
	@override String get statusDisconnecting => 'Bağlantı kesiliyor…';
	@override String get statusError => 'Bağlantı başarısız';
	@override String get currentRadioSettings => 'Mevcut telsiz ayarları';
	@override String get antennaBands => 'Bantlar';
	@override String get antennaType => 'Anten türü';
	@override String get antennaTypeRequired => 'Bir anten türü seçin';
	@override late final _Translations$settings$station$antennaTypes$tr antennaTypes = _Translations$settings$station$antennaTypes$tr._(_root);
	@override String get keyType => 'Maniple türü';
	@override String get keyTypeRequired => 'Bir maniple türü seçin';
	@override late final _Translations$settings$station$keyTypes$tr keyTypes = _Translations$settings$station$keyTypes$tr._(_root);
	@override String get softwareIntermediaries => 'Aracı Yazılımlar';
	@override String get otherBrands => 'Diğer Markalar';
	@override String get otherEquipment => 'Diğer Ekipmanlar (Antenler, Manipleler vb.)';
	@override String get developmentTools => 'Geliştirme Araçları';
	@override String get newAntenna => 'Yeni Anten';
	@override String get newKey => 'Yeni Maniple';
	@override String get newKeyer => 'WinKeyer (K1EL veya uyumlu)';
	@override String get newMidiController => 'MIDI Kontrolcüsü';
	@override String get newGpsReceiver => 'GPS Alıcısı (USB, Seri veya Ağ)';
	@override String get newGpsd => 'gpsd (GPS Daemon)';
	@override late final _Translations$settings$station$midi$tr midi = _Translations$settings$station$midi$tr._(_root);
	@override String keyViaRadio({required Object radio}) => '${radio} içindeki CAT Keyer';
	@override String keyOnDevice({required Object device}) => '${device} üzerindeki maniple';
	@override String get trackStationInfo => 'Her QSO İçin İstasyon Bilgisini Kaydet';
	@override String get includeStationInfoInAdif => 'ADIF dışa aktarımlarına dahil et';
	@override String get whatToTrack => 'Neler kaydedilsin?';
	@override String get trackFieldRig => 'Telsiz';
	@override String get trackFieldPower => 'Güç';
	@override String get watts => 'Watt';
	@override String get trackFieldAntenna => 'Anten';
	@override String get trackFieldKey => 'CW Maniplesi';
	@override String get placeholderConnectDelay => 'Bağlantı gecikmesi (ms)';
	@override String get placeholderConnectDelayDescription => 'Simüle edilen el sıkışmanın ne kadar sürdüğü. Boş veya 0 ise hemen bağlanır.';
	@override String get placeholderDropAfter => 'Bağlantıyı kesme süresi (saniye)';
	@override String get placeholderDropAfterDescription => 'Yeniden bağlanma yolunu denemek için bağlantıyı kendiliğinden kapatır. Boş veya 0 ise bağlantı hiç kesilmez.';
	@override String get placeholderFailConnect => 'Bağlantı her zaman başarısız olsun';
	@override String get placeholderConnectFailure => 'Bu ekipmana bağlantıyı reddetmesi söylendi';
	@override String get placeholderFreq => 'Frekans (kHz)';
	@override String get placeholderFreqDescription => 'Bu telsizin başlangıç frekansı. Sonrasında uygulama onu nereye ayarlarsa onu bildirir.';
	@override String get placeholderMode => 'Mod';
	@override String get placeholderModeDescription => 'Bu telsizin başlangıç modu, ör. USB, CW, FT8.';
	@override String get placeholderPower => 'Güç (watt)';
	@override String get placeholderPurpose => 'Loglama için hangi telsizi kullandığınızı takip etmek amacıyla bu telsizi kullanın';
	@override String get placeholderReplyDelay => 'Yanıt gecikmesi (ms)';
	@override String get placeholderReplyDelayDescription => 'Bu telsizin bir değişikliği bildirmesinin ne kadar sürdüğü. Boş veya 0 ise hemen yanıtlar.';
	@override String get cwKeyerField => 'CAT CW keyer';
	@override String get cwKeyerFieldDescription => 'Bu telsizin CAT üzerinden metinden CW gönderip göndermediği. Uygulamanın tanımadığı bir telsiz için kapalı.';
	@override String get voiceMemories => 'Ses hafızaları';
	@override String get voiceMemoriesDescription => 'Telsizin CAT üzerinden kaç ses hafızası çalabildiği. Hiç yoksa 0.';
	@override String get voiceMemoriesInvalid => '0 veya daha büyük bir tam sayı';
	@override String get provides => 'Sağladıkları';
	@override String get providesScope => 'Bant Skobu';
	@override String get providesKeyer => 'CW Keyer';
	@override String get providesVoice => 'Sesli Keyer';
	@override String get providesSwitch => 'Anten Switch';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Ses Mikseri';
	@override String get providesSo2rController => 'SO2R Kontrolcü';
	@override String get providesAntenna => 'Anten';
	@override String get providesKey => 'CW Maniplesi';
	@override String get yaesuMeterCapture => 'Gösterge değerlerini yakala';
	@override String get yaesuBinaryMeterCaptureDescription => 'Gönderim sırasında telsizin çıkış gücü göstergesini ve yüksek SWR bayrağını okur, ham değerleri loga yazar. Yaesu\'nun yayımlamadığı ölçeği oluşturmak içindir — değerler göstergelerde görüntülenmez.';
	@override String get kenwoodMeterCaptureDescription => 'Alım sırasında telsizin S-metresini, gönderim sırasında ise güç, SWR, COMP ve ALC göstergelerini okur ve ham değerleri loga yazar. Kenwood\'un yayımlamadığı ölçekleri oluşturmak içindir.';
	@override String get yaesuMeterCaptureDescription => 'Gönderim sırasında telsizin PO, SWR ve ALC göstergelerini okur, ham değerleri loga yazar. Yaesu\'nun yayımlamadığı ölçeği oluşturmak içindir — değerler göstergelerde görüntülenmez.';
	@override String get telemetryInterval => 'Gösterge okuma aralığı (ms)';
	@override String get telemetryIntervalDescription => 'Telsiz gönderim yaparken göstergelerinin ne sıklıkla okunacağı. Bu bağlantının kaldırabileceği en hızlı değer için boş bırakın, en fazla 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => '${min} ile ${max} arasında tam sayı milisaniye';
	@override String get pollInterval => 'Boşta sorgulama aralığı (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Frekans ve mod değişmezken telsize bunların ne sıklıkla sorulacağı. ${fallback} ms için boş bırakın.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => '${min} ile ${max} arasında tam sayı milisaniye';
	@override String get ratedPower => 'Nominal güç (W)';
	@override String get ratedPowerDescription => 'Bu telsizin tam sürüşte verdiği güç. SDR programı gücü bunun bir oranı olarak ayarlar. 100 W için boş bırakın.';
	@override String ratedPowerInvalid({required Object max}) => '1 ile ${max} arasında tam sayı watt';
	@override String get advancedSettings => 'Gelişmiş Ayarlar';
	@override String get placeholderSwr => 'SWR değeri';
	@override String get placeholderSwrDescription => 'Bu telsizin gönderim sırasında SWR göstergesinde bildirdiği değer. 1,8\'in üzerinde panel uyarır.';
	@override String get placeholderSwrInvalid => '1 veya daha büyük bir sayı';
	@override String get keyerNone => 'Yok';
	@override String get cwDialect => 'CW anahtarlama lehçesi';
	@override String get cwDialectDescription => 'Bu telsizin KY komutunun hangi biçimini kullandığı. Yok, CAT üzerinden CW anahtarlama olmadığı anlamına gelir.';
	@override String get cwDialectKenwood => 'Kenwood (KY, 24 karaktere tamamlanmış)';
	@override String get cwDialectElecraft => 'Elecraft (KY metni)';
	@override String get voiceDialect => 'Sesli keyer lehçesi';
	@override String get voiceDialectDescription => 'Bu telsizin ses hafızalarını CAT üzerinden nasıl çaldığı. Yok, CAT üzerinden ses hafızası olmadığı anlamına gelir. Lehçe seçili olup sayı girilmemişse lehçenin varsayılan sayısı geçerli olur.';
	@override String get voiceDialectPb => 'Kenwood (PB, TS-590 tarzı)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB ve DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (tuş basışları)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S, KDVR3 ile (tuş basışları)';
	@override String get placeholderDiagnostic => 'Simüle';
	@override String get placeholderWholeNumberInvalid => '0 veya daha büyük bir tam sayı olmalı';
	@override String get placeholderFreqInvalid => 'kHz cinsinden, sıfırdan büyük bir frekans olmalı';
	@override String get placeholderModeInvalid => 'Bir mod adı olmalı, ör. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenler';
	@override String get simulatedSwitchRadios => 'Telsiz portları';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => '${min} ile ${max} arasında bir tam sayı';
	@override String get switchLayout => 'Düzen';
	@override String get switchLayoutDescription => 'Telsizlerinizin switch\'in hangi tarafına takılı olduğu.';
	@override String get switchLayoutRequired => 'Switch\'in nasıl bağlandığını seçin';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Switch "${command}" komutunu reddetti (hata ${code})';
	@override String get switchBusyTransmitting => 'Bu port gönderim yapıyor — anten değiştirilmedi';
	@override String get switchNoAntenna => 'Yok';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} Anten, ${radios} Telsiz';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} Anten, 1 Telsiz';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 Anten, ${radios} Telsiz';
	@override String get switchCommonPort => 'Ortak';
	@override String get dcnAddress => 'Cihaz adresi';
	@override String get dcnAddressDescription => 'Modülün DIP switch\'lerinde ayarlanan adres. Koaksiyel röle modülü fabrikadan 2 olarak çıkar.';
	@override String get dcnAddressRequired => '1 ile 99 arasında bir cihaz adresi olmalı';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'bant verisini izler';
	@override String get switchPortTransmittingHint => 'gönderim yapıyor — şu anda değiştirilemez';
	@override String get switchCurrentStateHeader => 'Mevcut Durum';
	@override String get switchCurrentStateDescription => 'Her telsiz portunun şu anda hangi antende olduğu. Değişiklikler hemen geçerli olur.';
	@override String get switchWiringHeader => 'Kablolama';
	@override String get switchWiringDescription => 'Her anten portuna bildiğiniz bir ad verin ve hangi anteninizin ona bağlı olduğunu seçin.';
	@override String get switchPortNamePlaceholder => 'Verdiğiniz ad';
	@override String get switchPortAntenna => 'Anten';
	@override String get switchPortInhibitedHint => 'gönderim engellendi';
	@override String get rotatorAxes => 'Eksenler';
	@override String get rotatorAxesDescription => 'Rotorun yalnızca azimutta mı, yoksa elevasyonda da mı (G-5500 veya benzeri) döndüğü.';
	@override String get rotatorAxesAzimuth => 'Yalnızca azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut ve elevasyon';
	@override String get rotatorAzimuthOffset => 'Azimut ofseti';
	@override String get rotatorAzimuthOffsetDescription => 'Kontrolcünün sıfırı gerçek kuzey değilse, okuduğu değere eklenecek derece. Dönüşler buna göre düzeltilir.';
	@override String get rotatorElevationOffset => 'Elevasyon ofseti';
	@override String get rotatorAzimuthMin => 'En düşük azimut';
	@override String get rotatorAzimuthMax => 'En yüksek azimut';
	@override String get rotatorAzimuthMaxDescription => 'Kontrolcünün kendi derecesiyle. Bindirmeli (overlap) bir rotor için 360\'ın üzerinde; rotor o zaman kısa yoldan döner.';
	@override String get rotatorElevationMin => 'En düşük elevasyon';
	@override String get rotatorElevationMax => 'En yüksek elevasyon';
	@override String get rotatorElevationMaxDescription => 'Kontrolcünün kendi derecesiyle. Ters dönebilen (flip) bir rotor için 90\'ın üzerinde.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => '${min} ile ${max} arasında tam derece';
	@override String get rotatorLimitsInvalid => 'En düşük sınır en yüksek sınırın altında olmalı';
	@override String get rotatorPollInterval => 'Sorgulama aralığı (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Rotora nereye baktığının ne sıklıkla sorulacağı. ${fallback} ms için boş bırakın.';
	@override String get rotatorAxesRequired => 'Rotorun hangi eksenlerde döndüğünü seçin';
	@override String get rotatorRefused => 'Kontrolcü bir komutu reddetti. GS-232 moduna ayarlı olduğunu kontrol edin.';
	@override String get buddihexStuck => 'Direk, en son gönderildiği yere varmadan dönmeyi bıraktı. Önünde bir engel olup olmadığını kontrol edin, ardından bu uyarıyı temizlemek için onu bulunduğu yerden 5°\'den fazla döndürün.';
	@override String get buddihexCompassMissing => 'Rotor kontrolcüsü pusulasını bulamıyor. Pusulanın kontrolcü kartına olan kablolamasını kontrol edin.';
	@override String get buddihexCompassNotReady => 'Rotorun pusulası henüz hazır değil. Bu durum düzelmezse kontrolcüyü kapatıp açın.';
	@override String get buddihexCompassCalibration => 'Rotorun pusulası, kontrolcü başlarken kalibrasyon kontrolünden geçemedi. Yeniden kontrol etmek için kontrolcüyü kapatıp açın.';
	@override String get buddihexFault => 'Rotor kontrolcüsü pusulasında bir arıza bildiriyor.';
	@override String get buddihexTroubleshooting => 'BuddiHex rotor kontrolcüsü WiFi üzerinden, 4210 numaralı UDP portunda yanıt verir:\n\n- **Kendi WiFi ağında**, yani kurulana kadar oluşturduğu ağda (ESP- ve altı harf ve rakamla adlandırılır), adresi 192.168.4.1\'dir. Önce bu cihazda o ağa katılın.\n- **Sizin WiFi ağınızda**, kontrolcünün web sayfasında ağınızı girdikten sonra, yönlendiricinizin ona verdiği adresi kullanın: yönlendiricinin cihaz listesinde kontrolcü ESP- ve aynı altı harf ve rakamla görünür.\n- **Her açılıştan sonra yönünü kalibre edin**: anteni gerçek kuzeye çevirin, ardından kontrolcünün web sayfasında Calibrate North\'a basın. Kapatıldığında kalibrasyonu unutur ve o zamana kadar pusulanın manyetik yönünü bildirir.\n- **Mac, iPhone veya iPad\'de** Ham2K Power Logger\'ın Yerel Ağ erişimine ihtiyacı vardır (Ayarlar → Gizlilik ve Güvenlik → Yerel Ağ).';
	@override String rotctldRefused({required Object code}) => 'rotctld komutu reddetti (Hamlib hatası ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld rotorun nereye baktığını okuyamadı (Hamlib hatası ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld bu yönü rotorun sınırları dışında olduğu için reddetti (Hamlib hatası ${code}). rotctld\'nin hangi sınırlarla başlatıldığını kontrol edin.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld rotordan yanıt alamadı (Hamlib hatası ${code}). Rotorun, rotctld\'nin çalıştığı bilgisayara olan bağlantısını kontrol edin.';
	@override String get rotctldUnreadable => 'Bu portta bir şey yanıt veriyor, ancak rotctld gibi değil. Sunucu adresini ve portu kontrol edin.';
	@override String get rotctldTroubleshooting => 'Bu, rotora doğrudan değil, **kendiniz çalıştırdığınız bir rotctld servisine** bağlanır — kontrolcüyle Hamlib\'in arka ucu konuşur ve çoğu kontrolcüyü destekler.\n\n- **Servis zaten çalışıyor olmalı**, ör. bir GS-232A için `rotctld -m 601 -r /dev/ttyUSB0`. Kontrolcünüzün model numarasını `rotctl -l` ile bulun.\n- **Başka bir bilgisayardan** bağlanıyorsanız o bilgisayarın güvenlik duvarında 4533 portuna izin verin. rotctld, `-T` ile başlatılmadıkça her adresi dinler.\n- **Port**, servisi `-t` ile başlatmadıysanız 4533\'tür.\n- **PstRotator** da yanıt verir; tracker olarak **Gpredict** seçili ve Tracking açık olmalıdır.\n- Dönüşler yalnızca rotctld\'nin uyguladığı sınırlara kadar gider; bu sınırları kendisi bildirir — başlatırken `-C min_az=…,max_az=…` ile ayarlayın. Buradaki ofsetler, sıfırı gerçek kuzey olmayan kontrolcüler içindir.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} cihaz',
		other: '${count} cihaz',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Uydular aranıyor';
	@override String gpsSearchingWith({required Object satellites}) => 'Aranıyor · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} uydu',
		other: '${count} uydu',
	);
	@override String get everywareUser => 'Kullanıcı';
	@override String get everywareUserDescription => 'Yalnızca sunucu giriş istediğinde. Aksi halde boş bırakın.';
	@override String get everywarePassword => 'Şifre';
	@override String get everywareNeedsLogin => 'Bu sunucu kullanıcı adı ve şifre istiyor.';
	@override String get everywareLoginRefused => 'Sunucu bu kullanıcı adını ve şifreyi reddetti.';
	@override String get everywareServerOffline => 'Önce Everyware sunucusuna bağlanın.';
	@override String get everywareRotorUnreachable => 'Sunucu bu rotorun kontrolcüsüne ulaşamıyor.';
	@override String get everywareDeviceGone => 'Sunucuda artık bu cihaz yok.';
	@override String get everywareNoDirectionOpen => 'Tüm yönler başka bir switch tarafından kilitlenmiş.';
	@override String everywarePositionLocked({required Object position}) => '${position} başka bir switch tarafından kilitlenmiş.';
	@override String get everywareDevicesHeader => 'Cihazlar';
	@override String get everywareDevicesDescription => 'Açılan her biri, bu listede ve her panelde ayrı bir ekipman olur. Birini kapatmak onu kaldırır.';
	@override String get everywareDevicesDisconnected => 'Bu sunucunun rotorlarını ve switch\'lerini görmek için bağlanın.';
	@override String get everywareDevicesLastSeen => 'Bağlı değil: bunlar, son bağlantıda sunucuda olanlar.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Switch';
	@override String get everywareKindMap => 'Yön switch\'i';
	@override String get everywareKindBand => 'Bant switch\'i';
	@override String get everywareKindBank => 'Açma/kapama switch bankası, henüz desteklenmiyor';
	@override String get everywareKindStack => 'Stack, henüz desteklenmiyor';
	@override String get everywareFollowHeader => 'Otomatik Geçiş';
	@override String get everywareFollowRadio => 'Takip edilen';
	@override String get everywareFollowRadioA => 'Telsiz A';
	@override String get everywareFollowRadioB => 'Telsiz B (SO2R)';
	@override String get everywareFollowBand => 'Telsizin bandını takip et';
	@override String get everywareFollowBandDescription => 'Ana telsizin frekansı her değiştiğinde onu kapsayan pozisyonu seçer. İstasyonu paylaşan diğerleri de geçişi görür.';
	@override String get everywareFollowBearing => 'Çalışılan istasyona yönlendir';
	@override String get everywareFollowBearingDescription => 'Çağrı alanındaki istasyon her değiştiğinde ona en yakın yönü seçer. İstasyonu paylaşan diğerleri de geçişi görür.';
	@override String get everywareTroubleshooting => 'Bu, bir **GH Everyware sunucusuna** bağlanır; bu program bir istasyonun Green Heron rotorlarını ve switch\'lerini ağ üzerinden paylaşır.\n\n- **Port**, sunucu başka bir portta kurulmadıysa 17220\'dir. İstasyonun ağının dışından bağlanırken yönlendirici bu portu sunucunun bilgisayarına aktarmalıdır.\n- **Kullanıcı ve şifre** yalnızca sunucuda kullanıcı doğrulaması açıksa gerekir. Aksi halde ikisini de boş bırakın.\n- **Sunucu sınırlı sayıda istemci kabul eder**, aksi ayarlanmadıysa dört. Dolduğunda başka bir istemciyi kapatıp yeniden bağlanın.\n- Bağlandıktan sonra **Cihazlar** altında istediğiniz rotorları ve switch\'leri işaretleyin. Her biri bu listede ve her panelde ayrı bir ekipman olur.\n- **İstasyonu başka operatörler de paylaşıyor olabilir.** Burada bir rotoru döndürmek veya anten değiştirmek onu herkes için değiştirir.';
	@override String get pstRotatorTroubleshooting => 'PstRotator yalnızca bunun için ayarlandıktan sonra yanıt verir, aksi halde hiçbir şey söylemez:\n\n- PstRotator\'ın Setup menüsünden **UDP Control\'ü açın**.\n- **Portu eşleştirin**: Communication → UDP Control Port, değiştirilmediyse 12000. PstRotator bir üst porttan (12001) yanıt verir; o port bu cihazda boş olmalı.\n- **PstRotator\'ı kontrolcüsüne bağlayın.** Bağlanmadan UDP üzerinden hiçbir şey yanıtlamaz.\n- PstRotator\'ı çalıştıran PC\'de ve yanıtları dinleyen bu cihazda **güvenlik duvarından geçmesine izin verin**.\n- **Mac, iPhone veya iPad\'de** Ham2K Power Logger\'ın Yerel Ağ erişimine ihtiyacı vardır (Ayarlar → Gizlilik ve Güvenlik → Yerel Ağ).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Mevcut Durum: ${position}';
	@override String get rotatorDisconnected => 'bağlı değil';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevasyon';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Kontrolcünün konumunu bildirmesi bekleniyor…';
	@override String get rotatorNotResponding => 'yanıt vermiyor';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Bu rotorun sınırlarının izin verdiği ölçüde ${heading} yönüne dönülüyor';
	@override String get rotatorTargetAzimuth => 'Azimuta dön';
	@override String get rotatorTargetAzimuthShort => 'Az\'a dön';
	@override String get rotatorTargetElevation => 'Elevasyona dön';
	@override String get rotatorTargetElevationShort => 'El\'e dön';
	@override String get rotatorAzimuthInvalid => '0 ile 360 arasında olmalı';
	@override String get rotatorElevationInvalid => '0 ile 180 arasında olmalı';
	@override String get rotatorTurn => 'Döndür';
	@override String get rotatorStop => 'Durdur';
	@override String get amplifierDisconnected => 'Bağlı değil';
	@override String get amplifierOperate => 'Çalışma';
	@override String get amplifierStandby => 'Bekleme';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Düşük';
	@override String get amplifierLevelMid => 'Orta';
	@override String get amplifierLevelHigh => 'Yüksek';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'bant yok';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Kapalı veya yanıt vermiyor';
	@override String get amplifierWaiting => 'Amplifikatörün durumunu bildirmesi bekleniyor…';
	@override String get amplifierHeldOn => 'Bu bilgisayar tarafından açık tutuluyor. Bu sürdükçe kendi güç anahtarı onu kapatamaz: Gücü Kapat\'ı kullanın.';
	@override String get amplifierKeyOperate => 'Çalışma';
	@override String get amplifierKeyStandby => 'Bekleme';
	@override String get amplifierKeyTune => 'Tune';
	@override String get amplifierKeyAntenna => 'Anten';
	@override String get amplifierKeyInput => 'Giriş';
	@override String get amplifierKeyLevel => 'Güç Seviyesi';
	@override String get amplifierKeyBandDown => 'Bant Aşağı';
	@override String get amplifierKeyBandUp => 'Bant Yukarı';
	@override String get amplifierPowerOn => 'Gücü Aç';
	@override String get amplifierPowerOff => 'Gücü Kapat';
	@override String get amplifierPowerUnsupported => 'Bu bağlantı amplifikatörü açamaz. Bunun için bir bilgisayarda amplifikatörün kendi portunun DTR hattı gerekir.';
	@override String get amplifierPowerFailed => 'Port DTR hattını değiştirmedi.';
	@override String get amplifierPowerDisconnected => 'Bağlı değil, bu yüzden amplifikatöre hiçbir şey gönderilmedi.';
	@override late final _Translations$settings$station$amplifierWarnings$tr amplifierWarnings = _Translations$settings$station$amplifierWarnings$tr._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$tr amplifierAlarms = _Translations$settings$station$amplifierAlarms$tr._(_root);
	@override String get configUnreadable => 'Bu telsizin kayıtlı ayarları okunamadı. Ayarlarını açıp yeniden girin ya da kaldırıp tekrar ekleyin.';
	@override String get serialUnavailableHere => 'iPhone veya iPad\'de seri portlar kullanılamaz. Bu telsizi Bluetooth veya ağ üzerinden bağlayın.';
	@override String get transportUnavailableHere => 'Bu telsizin bağlantısı bu cihazda kullanılamıyor.';
	@override String get autoConnectHeld => 'Bu uygulama bu telsize son bağlandığında yanıt vermeyi bıraktı, bu yüzden bu kez kendiliğinden bağlanmadı. Tekrar denemek için Bağlan\'a basın.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$tr extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Çevrimdışı Veri';
	@override String get noFiles => 'Veri dosyası yok';
	@override String get noFilesDescription => 'Çevrimdışı verilerini buraya indirmek için aktivite veya sorgu uzantılarını etkinleştirin.';
	@override String get refresh => 'Yenile';
	@override String get refreshing => 'Yenileniyor…';
	@override String get updateAll => 'Tümünü Güncelle';
	@override String get updatingAll => 'Tüm veri dosyaları güncelleniyor…';
	@override String get neverDownloaded => 'Hiç indirilmedi';
	@override String get updatedJustNow => 'Az önce güncellendi';
	@override String updatedDaysAgo({required Object days}) => '${days}g önce güncellendi';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => '${days}g ${hours}sa önce güncellendi';
	@override String updatedHoursAgo({required Object hours}) => '${hours}sa önce güncellendi';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => '${hours}sa ${minutes}dk önce güncellendi';
	@override String updatedMinutesAgo({required Object minutes}) => '${minutes}dk önce güncellendi';
	@override String lastDownloadRefused({required Object existing, required Object imported}) => 'Son indirmede ${existing} kayıttan yalnızca ${imported} tanesi vardı ve kullanılmadı. Kabul etmek için yenileyin.';
	@override String get extensionsSection => 'Uzantılar';
}

// Path: settings.profiles
class _Translations$settings$profiles$tr extends Translations$settings$profiles$en {
	_Translations$settings$profiles$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Ayarlanmadı';
	@override String get personalInfo => 'Kişisel Bilgiler';
	@override String get personalInfoNote => 'Bu bilgiler, gönderimler için gerektiğinde oluşturulan loglara eklenebilir';
	@override String get name => 'Ad';
	@override String get email => 'E-posta';
	@override String get club => 'Kulüp';
	@override String get arrlSection => 'ARRL Bölümü';
	@override String get racSection => 'RAC Bölümü';
	@override String get section => 'Bölüm';
}

// Path: settings.search
class _Translations$settings$search$tr extends Translations$settings$search$en {
	_Translations$settings$search$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Temizle';
	@override String get hint => 'Tercihlerde ara';
}

// Path: settings.developer
class _Translations$settings$developer$tr extends Translations$settings$developer$en {
	_Translations$settings$developer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Geliştirici uyarılarını, hata ayıklama loglarını ve araçlarını etkinleştir.';
	@override String get experiments => 'Denemeler';
	@override String get showIdleMetrics => 'Boşta kalma ölçümlerini göster';
	@override String get showIdleMetricsDescription => 'Uzantı motorunun son bir saniyede ne kadar boşta kaldığını durum çubuğunda göster. 10 ve 60 saniyelik ortalamalar için dokunun.';
	@override String idleMetricsReadout({required Object percent}) => '%${percent} boşta';
	@override String get idleMetricsAverages => 'Boşta ort.:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}sn %${percent}';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} etkin',
		other: '${count} etkin',
	);
	@override String get patchTrack => 'Kod Yaması Kanalı';
	@override String get patchTrackDescription => 'Bu cihazın internet üzerinden takip ettiği kod yaması halkası. Daha cesur halkalar düzeltmeleri daha erken ama daha az test edilmiş olarak alır. Kod yamaları bir sonraki yeniden başlatmada uygulanır.';
	@override String get trackStable => 'Kararlı';
	@override String get trackUnstable => 'Kararsız';
	@override String get trackBleeding => 'Deneysel';
	@override String checkingTrack({required Object track}) => '"${track}" kanalında kod yaması kontrol ediliyor…';
	@override String get patchDownloaded => 'Kod yaması indirildi — uygulamak için uygulamayı yeniden başlatın.';
	@override String noNewPatch({required Object track}) => '"${track}" kanalında yeni kod yaması yok.';
	@override String get noPatchInstalled => 'Yüklü kod yaması yok — yayımlanan build çalışıyor.';
	@override String runningPatch({required Object patch}) => '#${patch} numaralı kod yaması çalışıyor.';
	@override String get deepLinks => 'Derin bağlantılar';
	@override String get registerUrlSchemes => 'URL şemalarını kaydet';
	@override String get registerUrlSchemesDescription => 'com.ham2k:// bağlantılarının uygulamanın bu kopyasını açmasına izin ver';
	@override String get registerUrlSchemesDone => 'Bu kopya artık com.ham2k:// bağlantılarını açıyor';
	@override String registerUrlSchemesFailed({required Object error}) => 'Kaydedilemedi: ${error}';
	@override String get diagnostics => 'Tanılama';
	@override String get importExport => 'İçe / Dışa Aktarma';
	@override String get systemInformation => 'Sistem Bilgisi';
	@override String get appVersion => 'Uygulama Sürümü';
	@override String get dataFolder => 'Veri Klasörü';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Başlatıldı';
	@override String get loading => '(yükleniyor…)';
	@override String get panelLoadFailed => 'Bu ayar paneli yüklenemedi.';
	@override String get extDevServer => 'Uzantı Geliştirme Sunucusu';
	@override String get extensionSettings => 'Uzantı Ayarları';
	@override String get extDevServerDescription => 'Uzantıları ağınızdaki bir geliştirme sunucusundan yükleyin ve kaydettikçe yeniden yükleyin.';
	@override String get extDevServerAddress => 'Sunucu adresi';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Bağlan';
	@override String get extDevServerDisconnect => 'Bağlantıyı Kes';
	@override String get extDevServerConnecting => 'Bağlanıyor…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} uzantı sunuluyor: ${keys}',
		other: '${count} uzantı sunuluyor: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Bağlı değil';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Son yeniden yükleme: ${key}, ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} uzantı derlenemiyor',
		other: '${count} uzantı derlenemiyor',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Sunucudan yüklenmedi: ${reasons}';
	@override String get extDevLink => 'Bu bilgisayardaki geliştirici araçları';
	@override String extDevLinkListening({required Object port}) => 'Bir uzantının klasöründe çalıştırılan h2kext-dev, onu yüklemek için buraya başvurur (port ${port}).';
	@override String get extDevLinkStarting => 'Geliştirici araçlarını dinlemeye hazırlanılıyor…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${ports} portlarının hepsi kullanımda.';
	@override String extDevLinkPortTaken({required Object port}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${port} portu kullanımda.';
	@override String extDevLinkFailed({required Object error}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => '${tool} aracından bir uzantı çalıştırılsın mı?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool}, ${keys} uzantısını ${dir} klasöründen yüklemek ve siz kaydettikçe yeniden yüklemek istiyor.';
	@override String get extDevLinkWarning => 'Uygulama kapanana kadar, yüklü bir uzantının yapabileceği her şeyi yapabilir halde çalışır. Yalnızca kendiniz başlattıysanız izin verin.';
	@override String get extDevLinkAllow => 'İzin Ver';
	@override String get extDevLinkDeny => 'İzin Verme';
	@override String get catalog => 'Uzantı Kataloğu';
	@override String get catalogSearchTracks => 'Katalog Arama Kanalları';
	@override String get catalogSearchStable => 'Yalnızca Kararlı';
	@override String get catalogSearchUnstable => 'Kararsız veya daha iyisi';
	@override String get catalogSearchBleeding => 'Deneysel veya daha iyisi';
}

// Path: settings.about
class _Translations$settings$about$tr extends Translations$settings$about$en {
	_Translations$settings$about$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Bildirimler & Mesajlar';
	@override String get noticesDescription => 'Duyurular ve durum mesajları';
	@override String get releaseNotes => 'Sürüm Notları';
	@override String get copiedVersion => 'Sürüm ayrıntıları panoya kopyalandı';
	@override String get credits => 'Katkılar';
	@override String get creditsDescription => 'Bu uygulamayı yapan kişiler';
}

// Path: settings.credits
class _Translations$settings$credits$tr extends Translations$settings$credits$en {
	_Translations$settings$credits$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Katkılar';
	@override String createdBy({required Object callsign}) => '${callsign} tarafından oluşturuldu';
	@override String openSource({required Object app}) => '${app} Açık Kaynaktır';
	@override String get checkOutCode => 'Kodu inceleyin ve GitHub\'a katkıda bulunun!';
	@override String get teamPoLo => 'PoLo Ekibi';
	@override String get creator => 'Yaratıcı & Baş Geliştirici';
	@override String get developer => 'Geliştirici';
	@override String get leadSupport => 'Lider Destek & Dökümantasyon';
	@override String get moreContributors => 'Daha fazla katkıda bulunan';
	@override String codeContributor({required Object contributions}) => 'Kod Katkıda Bulunan: ${contributions}';
	@override String get documentation => 'Dökümantasyon';
}

// Path: settings.panels
class _Translations$settings$panels$tr extends Translations$settings$panels$en {
	_Translations$settings$panels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Uygulama Tercihleri';
	@override String get settingsDescription => 'Uygulamanın istediğiniz gibi çalışmasını sağlayın';
	@override String get commonSettings => 'Genel Tercihler';
	@override String get syncDescription => 'Loglarınızı yedekleyin ve cihazlar arasında senkronize edin';
	@override String get accountsDescription => 'Hizmet kimlik bilgileri, çevrimdışı veri ve daha fazlası';
	@override String get extensions => 'Uzantılar & Özellikler';
	@override String get extensionsDescription => 'Aktiviteler, Yarışmalar, Gösterge Panelleri ve daha fazla özellik';
	@override String get profilesDescription => 'Operatör çağrı işareti ve istasyon profili';
	@override String get stationProfiles => 'İstasyon Profilleri';
	@override String get developerSettings => 'Geliştirici Ayarları';
	@override String get developerSettingsDescription => 'Hata ayıklama ve geliştirme araçları';
	@override String get about => 'Hakkında';
	@override String get aboutDescription => 'Sürüm, katkılar ve yasal bilgiler';
	@override String get unavailableTitle => 'Bazı ayarlar kullanılamıyor';
	@override String get unavailableText => 'Uzantı çalışma ortamı başlatılamadı, bu yüzden uzantıların eklediği ayarlar eksik.';
	@override String get station => 'İstasyon Yapılandırması';
	@override String get stationDescription => 'CAT kontrolü ve diğer seçenekler';
	@override String get peers => 'Diğer Cihazlar';
	@override String get peersDescription => 'Yakındaki diğer cihazlara bağlanın';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$tr extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 hane (FN31pr)';
	@override String get eight => '8 hane (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$tr extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 hane';
	@override String get eight => '8 hane';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$tr extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Mevcut Telsiz';
	@override String radioForPosition({required Object position}) => 'Pozisyon ${position} İçin Telsiz';
	@override String get currentRadioPhrase => 'yapılandırılmış ana telsiz';
	@override String radioForPositionPhrase({required Object position}) => '${position} pozisyonu için seçilen telsiz';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$tr extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get light => 'Bu tema her zaman Açık Modda';
	@override String get dark => 'Bu tema her zaman Koyu Modda';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$tr extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kısayol Seti';
	@override String get title => 'Klavye Kısayolu Setleri';
	@override String get manage => 'Kısayol Setlerini Yönet…';
	@override String get appDefaults => 'Uygulama Varsayılanları';
	@override String get carriedName => 'Kısayollarım';
	@override String get appDefaultsLocked => 'Uygulama Varsayılanları, uygulamanın kendi tuşlarıdır. Değiştirmek için Kısayol Setlerini Yönet… içinde Uygulama Varsayılanları\'nı çoğaltın ve kopyasını kullanın.';
	@override String get fileLabel => 'Ham2K klavye kısayolları';
	@override String get fileStem => 'Klavye Kısayolları';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$tr extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Komut penceresini aç';
	@override String get toggleTheme => 'Açık ve koyu tema arasında geçiş yap';
	@override String get toggleLanguage => 'İngilizce ve İspanyolca arasında geçiş yap';
	@override String get fontScaleUp => 'Daha büyük yazı';
	@override String get fontScaleDown => 'Daha küçük yazı';
	@override String get fontScaleReset => 'Normal yazı boyutu';
	@override String get densityLooser => 'Daha ferah düzen';
	@override String get densityDenser => 'Daha sık düzen';
	@override String get densityAuto => 'Otomatik düzen yoğunluğu';
	@override String get find => 'Logda bul';
	@override String keyerMessage({required Object n}) => '${n} numaralı mesajı gönder';
	@override String get keyboardMode => 'Klavye modunu aç veya kapat';
	@override String get stopKeying => 'Göndermeyi durdur';
	@override String get toggleStyle => 'Run ve S&P arasında geçiş yap';
	@override String get ptt => 'Bas-konuş (PTT)';
	@override String get so2rStereo => 'SO2R: iki telsizi birden veya yalnızca odaktakini dinle';
	@override String get wipe => 'Loglanmakta olan teması temizle';
	@override String get nextSuggestion => 'Sonraki önerilen çağrı';
	@override String get previousSuggestion => 'Önceki önerilen çağrı';
	@override String get vfoFineUp => 'VFO\'yu bir ince adım yukarı';
	@override String get vfoFineDown => 'VFO\'yu bir ince adım aşağı';
	@override String get vfoCoarseUp => 'VFO\'yu bir kaba adım yukarı';
	@override String get vfoCoarseDown => 'VFO\'yu bir kaba adım aşağı';
	@override String get spotsNext => 'Bantta yukarıdaki sonraki spot';
	@override String get spotsPrevious => 'Bantta aşağıdaki sonraki spot';
	@override String get spotsNextMult => 'Bantta yukarıdaki sonraki yeni çarpan';
	@override String get spotsPreviousMult => 'Bantta aşağıdaki sonraki yeni çarpan';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$tr extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Çağrı işareti yazma';
	@override String get escape => 'Göndermeyi durdur, bir adım geri çık veya kapat';
	@override String get enter => 'Teması logla';
	@override String get space => 'Sonraki alan';
	@override String get tab => 'Sonraki veya önceki alan';
	@override String get arrows => 'Alanlar, kontroller ve log arasında dolaş';
	@override String get walk => 'Logda sayfa sayfa ilerle ya da başına veya sonuna git';
	@override String get undo => 'Bir temizlemeyi veya silmeyi geri al';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$tr extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Kısayol Ekle';
	@override String get listening => 'Kısayol için tuşlara basın…';
	@override String get listeningHint => 'Esc dinlemeyi durdurur';
	@override String get addMidi => 'MIDI Kontrolü Ekle';
	@override String get listeningMidi => 'MIDI kontrolcünüzde bir düğmeye basın…';
	@override String get midiNoController => 'Bağlı MIDI kontrolcü yok. İstasyon Yapılandırması\'ndan bir tane ekleyin.';
	@override String midiMappedInController({required Object controller}) => 'Bu kontrol ${controller} kontrolcüsünün kendi ayarlarında atanmış; bu ayarlar kısayola göre önceliklidir.';
	@override String get midiAlready => 'Bu kontrol zaten burada.';
	@override String midiMoves({required Object command}) => 'Bu kontrol ${command} komutunu çalıştırıyordu; kaydetmek onu buraya taşır.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Ekle';
	@override String refusedFixed({required Object keys}) => '${keys} loglama alanlarına veya bir pencereye aittir ve değiştirilemez.';
	@override String refusedCallsign({required Object keys}) => '${keys} çağrı işaretlerini yazmak için kullanılır. Onunla birlikte Cmd, Ctrl veya Alt tuşunu basılı tutun.';
	@override String reserved({required Object keys}) => 'Sistem, ${keys} kısayolunu uygulama görmeden önce alabilir.';
	@override String callField({required Object keys}) => '${keys}, zaman komutları ve bant etiketleri için çağrı alanına da yazılır. Atanırsa orada kısayol önceliklidir.';
	@override String already({required Object keys}) => '${keys} zaten bu komutun tuşlarından biri.';
	@override String takeIt({required Object keys, required Object command}) => '${keys} kısayolunu “${command}” komutundan al';
	@override String get resetDefault => 'Varsayılana Sıfırla';
	@override String get remove => 'Kaldır';
	@override String get commandLabel => 'Komut';
	@override String get commandHint => 'Geçerli bir komut ya da ";" ile ayrılmış birden fazla komut girin';
	@override String get removeCommand => 'Komutu Kaldır';
	@override String commandUnknown({required Object text}) => '“${text}” hiçbir komutla eşleşmiyor';
	@override String get noShortcuts => 'Henüz tuş yok';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$tr extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Kısayolları İçe Aktar';
	@override String writtenOn({required Object platform}) => '${platform} üzerinde yazılmış.';
	@override String get writtenOnUnknown => 'Dosya hangi klavyede yazıldığını belirtmiyor.';
	@override String get translate => 'Bu tuşların her biri bu klavyede hangi tuş olmalı?';
	@override String get leaveOut => 'O kısayolları dışarıda bırak';
	@override String unknown({required Object commands}) => 'Bu sürümde bilinmediği için dışarıda bırakıldı: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Kısayol olmadığı için dışarıda bırakıldı: ${chords}';
	@override String refusedChords({required Object chords}) => 'Uygulamanın kendine ayırdığı tuşlar olduğu için dışarıda bırakıldı: ${chords}';
	@override String conflicts({required Object keys}) => 'İçe aktarmadan sonra birden fazla komuta atanmış: ${keys}';
	@override String get importAction => 'İçe Aktar';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$tr extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$tr extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$tr extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Cihazlarınız uzaktayken üyeler ${title} operasyonunu sakladı';
	@override String get keptAny => 'Cihazlarınız uzaktayken üyeler paylaşılan operasyonlarınızdan birini sakladı';
	@override String get review => 'İncele';
	@override String get title => 'Üyelerin sakladıkları';
	@override String get body => 'Cihazlarınız uzaktayken üyelerin cihazları bu paylaşılan operasyonu sakladı. Sakladıkları her şeyle birlikte loglarınıza eklemek için kabul edin.';
	@override String station({required Object call}) => 'İstasyon: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} temas',
		other: '${count} temas',
	);
	@override String members({required Object calls}) => 'Saklayanlar: ${calls}';
	@override String get accept => 'Kabul et';
	@override String get unreadable => 'Üyelerin sakladıkları okunamadı. Daha sonra tekrar deneyin';
	@override String get gone => 'Bu operasyon için bekleyen bir şey artık yok';
	@override String get notTaken => 'Bu operasyon loglarınıza eklenemedi';
	@override String get noRecord => 'Üyeler temasları sakladı ama operasyonun kendisini saklamadı. Senkronize olduklarında tekrar deneyin';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$tr extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} sona erdi. Loglarınızda bir kopyası saklansın mı?';
	@override String get offerAny => 'Paylaşılan bir operasyon sona erdi. Loglarınızda bir kopyası saklansın mı?';
	@override String get keep => 'Kopya sakla';
	@override String get noThanks => 'Hayır, teşekkürler';
	@override String notKept({required Object title}) => '${title} için kopya saklanamadı. Tekrar denensin mi?';
	@override String get untitled => 'paylaşılan bir operasyon';
	@override String purgedEnded({required Object title}) => '${title} bu cihazdan kaldırıldı: paylaşımı sona erdi';
	@override String purgedRemoved({required Object title}) => '${title} bu cihazdan kaldırıldı: operasyondan çıkarıldınız';
	@override String purgedLeft({required Object title}) => '${title} bu cihazdan kaldırıldı: operasyondan ayrıldınız';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$tr extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Değişiklik kaydedilmedi';
	@override String get sharingEnded => 'Bu paylaşılan operasyon sona erdi. Hâlâ okuyabilirsiniz ama değiştiremezsiniz';
	@override String get notAdmitted => 'Bu cihaz şu anda bu paylaşılan operasyona katılmıyor, bu yüzden onu değiştiremez';
	@override String get noMaker => 'Bu paylaşılan operasyona loglamak için senkronizasyon açık ve hesabınıza bağlı olmalı';
	@override String get viewOnly => 'Bu paylaşılan operasyonu görüntüleyebilirsiniz ama ona loglayamazsınız';
	@override String get notOwnContact => 'Bu paylaşılan operasyonda yalnızca bu cihazın logladığı temasları değiştirebilirsiniz';
	@override String get needsManage => 'Bunu yalnızca bu paylaşılan operasyonun sahibi veya bir yöneticisi değiştirebilir';
	@override String get needsOwner => 'Bunu yalnızca bu paylaşılan operasyonun sahibi değiştirebilir';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$tr extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} için';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$tr extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Havadaki';
	@override String get onTheAir => 'yılınız';
	@override String counting({required Object percent}) => 'Frekansa ayarlanıyor… %${percent}';
	@override String get error => 'Logunuz okunamadı';
	@override String notEnough({required Object year, required Object count}) => 'Wrapped için ${year} yılında ${count} QSO gerekiyor';
	@override String get swipe => 'Yılınızı açmak için yukarı kaydırın!';
	@override String get swipeDesktop => 'Yılınızı açmak için aşağı kaydırın!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$tr extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Bu yıl logladığınız';
	@override String get qsos => 'QSO';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} operasyonda',
		other: '${fmtCount} operasyonda',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} günde',
		other: '${fmtCount} farklı günde',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'bir saatten fazla havada',
		other: '${fmtCount} saatten fazla havada',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'bir dakikadan fazla havada',
		other: '${fmtCount} dakikadan fazla havada',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} dakika',
		other: '${fmtCount} dakika',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} saat',
		other: '${fmtCount} saat',
	);
	@override String every({required Object every}) => 'Bu da ${every} başına bir QSO demek,';
	@override String get allYear => 'tüm yıl boyunca.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$tr extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Kadrandaki eviniz';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSO',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} CW QSO ile',
		other: '${fmtCount} CW QSO ile',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} telefon QSO\'su ile',
		other: '${fmtCount} telefon QSO\'su ile',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} dijital QSO ile',
		other: '${fmtCount} dijital QSO ile',
	);
	@override String get cwPersona => 'bir CW ustasısınız';
	@override String get phonePersona => 'eterin sesisiniz';
	@override String get dataPersona => 'bir dijital sihirbazsınız';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$tr extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Sahaya çıkıp aktive ettiğiniz';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} tamamlanmış ${program} aktivasyonunda',
		other: '${fmtCount} tamamlanmış ${program} aktivasyonunda',
	);
	@override String get favorite => 'En sevdiğiniz yer';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} aktivasyon',
		other: '${fmtCount} aktivasyon',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$tr extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Öbür taraftan avladığınız';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} ${program} QSO\'sunda',
		other: '${fmtCount} ${program} QSO\'sunda',
	);
	@override String get favorite => 'Hep geri döndüğünüz';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$tr extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'park',
		other: 'park',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'zirve',
		other: 'zirve',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'doğa koruma alanı',
		other: 'doğa koruma alanı',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'zirve',
		other: 'zirve',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'sığınak',
		other: 'sığınak',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'deniz feneri',
		other: 'deniz feneri',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'deniz feneri',
		other: 'deniz feneri',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'kale',
		other: 'kale',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'kale',
		other: 'kale',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'kale',
		other: 'kale',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'göl',
		other: 'göl',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'silo',
		other: 'silo',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'kule',
		other: 'kule',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'değirmen',
		other: 'değirmen',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'yer',
		other: 'yer',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'gmina',
		other: 'gmina',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'referans',
		other: 'referans',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$tr extends Translations$wrapped$people$en {
	_Translations$wrapped$people$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Çalıştığınız';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'farklı istasyon',
		other: 'farklı istasyon',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} tanesiyle yalnızca bir kez';
	@override String get bestie => 'Havadaki en yakın dostunuz';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Birlikte ${fmtCount} QSO',
		other: 'Birlikte ${fmtCount} QSO',
	);
	@override String get regulars => 'Hızlı aramanızdaki diğerleri';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$tr extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Sinyallerinizin ulaştığı';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'DXCC varlığı',
		other: 'DXCC varlığı',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} kıtada',
		other: '${fmtCount} kıtada',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} tanesi logunuzda yeni';
	@override String andMore({required Object fmtCount}) => 've ${fmtCount} daha';
	@override String get mostWorked => 'En çok çalışılan';
}

// Path: wrapped.map
class _Translations$wrapped$map$tr extends Translations$wrapped$map$en {
	_Translations$wrapped$map$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'QSO\'larınızın düştüğü';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'grid karesi',
		other: 'grid karesi',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${fmtCount} Maidenhead alanında',
		other: '${fmtCount} Maidenhead alanında',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 've ${fmtCount} grid karesinden çalıştınız',
		other: 've ${fmtCount} grid karesinden çalıştınız',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$tr extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Sinyallerinizin kat ettiği';
	@override String get km => 'kilometre';
	@override String get miles => 'mil';
	@override String moon({required Object fmtCount}) => 'Bu, Ay\'a ${fmtCount} yolculuk demek';
	@override String laps({required Object fmtCount}) => 'Bu, Dünya\'nın çevresinde ${fmtCount} tur demek';
	@override String partLap({required Object percent}) => 'Bu, Dünya\'nın çevresinin %${percent} kadarı demek';
	@override String get longest => 'En uzun QSO\'nuzun ulaştığı';
}

// Path: wrapped.time
class _Translations$wrapped$time$tr extends Translations$wrapped$time$en {
	_Translations$wrapped$time$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Çalışma saatleriniz diyor ki';
	@override String get nightOwl => 'Gece Kuşu';
	@override String get nightOwlLine => 'Bantlar karanlıktan sonra daha iyi';
	@override String get earlyBird => 'Şafak Devriyesi';
	@override String get earlyBirdLine => 'Kahvaltıdan önce havada';
	@override String get lunchBreak => 'Öğle Arası Operatörü';
	@override String get lunchBreakLine => 'Bir elde sandviç, diğerinde mikrofon';
	@override String get weekendWarrior => 'Hafta Sonu Savaşçısı';
	@override String get weekendWarriorLine => 'Cumartesi ve pazar günleri telsize ait';
	@override String get anytime => 'Her An Operatörü';
	@override String get anytimeLine => 'Telsiz için her saat iyi bir saat';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'En iyi saat: ${fmtCount} QSO, ${date} saat ${time}',
		other: 'En iyi saat: ${fmtCount} QSO, ${date} saat ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'En yoğun gün: ${date}, ${fmtCount} QSO',
		other: 'En yoğun gün: ${date}, ${fmtCount} QSO',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$tr extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Çalıştığınız çağrı işaretlerinin bittiği harfler';
	@override String get kickerAll => 'Her harfle biten çağrı işaretleri,';
	@override String get aToZ => 'A\'dan Z\'ye';
	@override String ofLetters({required Object total}) => '${total} harf içinden';
	@override String get all => 'Hiçbiri eksik değil.';
	@override String missing({required Object letters}) => 'Hâlâ eksik: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Bulunacak ${fmtCount} harf daha var';
	@override String get nextYear => 'Gelecek yıl için bir hedef';
}

// Path: wrapped.support
class _Translations$wrapped$support$tr extends Translations$wrapped$support$en {
	_Translations$wrapped$support$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'İçtenlikle';
	@override String get thankYou => 'Teşekkür Ederiz';
	@override String get trusting => 'tüm bu QSO\'lar için Ham2K\'ye güvendiğiniz için!';
	@override String isSupporter({required Object year}) => 've ${year} destekçisi olduğunuz için teşekkürler!';
	@override String get moreHelp => 'Ama bu projeyi sürdürmek için her zaman daha fazla yardıma ihtiyacımız var.';
	@override String get isSubscriber => 've abone olduğunuz için teşekkürler!';
	@override String badgeToo({required Object year}) => '${year} rozetini de ister misiniz?';
	@override String lastChance({required Object year}) => '${year} rozetini almak için son şansınız';
	@override String get openSource => 'Bu uygulama ücretsiz ve açık kaynaklıdır.';
	@override String get relyOnYou => 'Bu projeyi sürdürmek için sizin gibi kullanıcıların desteğine güveniyoruz!';
	@override String get sharingHelps => 'Bugün değil mi? Wrapped\'inizi paylaşmak da yardımcı olur.';
	@override String become({required Object year}) => '${year} Destekçisi Ol';
	@override String get contributeMore => 'Daha fazla katkı sağla';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$tr extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Geri dönüp bakma zamanı';
	@override String text({required Object year}) => '${year} yılınıza';
	@override String get go => 'Hadi başlayalım!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$tr extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get description => 'Amatör telsizde geçen yılınız!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$tr extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bu logdaki ${n} QSO okunamadı',
		other: 'Bu logdaki ${n} QSO okunamadı',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bu logdaki ${n} QSO okunamadı, dışa aktarma onu dışarıda bırakır',
		other: 'Bu logdaki ${n} QSO okunamadı, dışa aktarma onları dışarıda bırakır',
	);
	@override String get details => 'Ayrıntılar…';
	@override String get title => 'Okunamayan QSO\'lar';
	@override String get intro => 'Bu QSO\'lar bu cihazda saklanıyor, ancak verileri hasarlı olduğu için log onları dışarıda bırakıyor. Bir destek isteğiyle göndermek için ayrıntıları kopyalayın.';
	@override String notJson({required Object detail}) => 'Geçerli JSON değil: ${detail}';
	@override String notAnObject({required Object detail}) => 'QSO kaydı değil: veri JSON ${detail}';
	@override String operation({required Object title}) => 'Operasyon: ${title}';
	@override String get unknownOperation => 'Operasyon bu cihazda bulunamadı';
	@override String get operationLookupFailed => 'Operasyon sorgulanamadı';
	@override String storedData({required Object count}) => 'Saklanan veri (${count} karakter)';
	@override String get copied => 'Ayrıntılar panoya kopyalandı';
	@override String get notCopied => 'Ayrıntılar kopyalanamadı';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$tr extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'İstasyon Çağrı İşaretleri';
	@override String get groupBy => 'Gruplama';
	@override String get period => 'Zaman Aralığı';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$tr extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Gruplanmamış';
	@override String get date => 'Tarih';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Bilinmeyen kıta';
	@override String get unknownEntity => 'Bilinmeyen varlık';
	@override String get unknownDate => 'Tarihsiz';
}

// Path: home.logs.period
class _Translations$home$logs$period$tr extends Translations$home$logs$period$en {
	_Translations$home$logs$period$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Bu ay';
	@override String get last3Months => 'Son 3 ay';
	@override String get thisYear => 'Bu yıl';
	@override String get lastYear => 'Geçen yıl';
	@override String get allTime => 'Tüm zamanlar';
	@override String get custom => 'Özel aralık';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$tr extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => '${span} içinde';
	@override String get custom => 'Özel Aralık';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$tr extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get date => 'Tarih';
	@override String get time => 'Zaman';
	@override String get freq => 'Frekans';
	@override String get mode => 'Mod';
	@override String get call => 'Çağrı';
	@override String get name => 'Ad';
	@override String get station => 'İstasyon';
	@override String get band => 'Bant';
	@override String get sent => 'Gönderildi';
	@override String get rcvd => 'Alındı';
	@override String get grid => 'Grid';
	@override String get state => 'Eyalet';
	@override String get country => 'Ülke';
	@override String get refs => 'Referanslar';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$tr extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'İçe Aktarmalar';
	@override String get adif => 'ADIF içe aktar…';
	@override String get adifDescription => 'Bir ADIF dosyasındaki temasları loglarınıza ekleyin';
	@override String get pullSection => 'Hizmetlerden Çek';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'En son ${date} tarihinde çekildi';
	@override String get neverPulled => 'Hiç çekilmedi: ilk çekme her şeyi getirir';
	@override String get pullEverything => 'Her şeyi çek';
	@override String pulling({required Object service}) => '${service} hizmetinden çekiliyor…';
	@override String pullFailed({required Object service, required Object error}) => '${service} hizmetinden çekilemedi: ${error}';
	@override String get pullsUnavailable => 'Hizmetler şu anda kullanılamıyor';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$tr extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL kartı';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$tr extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSO Logu';
	@override String get qsosDescription => 'Seçilen çağrı işaretinin tüm operasyonlardaki QSO\'ları.';
	@override String get info => 'Bilgi';
	@override String get infoDescription => 'Toplam QSO sayısı veya seçilen QSO\'nun çağrı işareti sorgusu.';
	@override String get map => 'Harita';
	@override String get mapDescription => 'Seçilen QSO\'nun konumu.';
}

// Path: home.logs.import
class _Translations$home$logs$import$tr extends Translations$home$logs$import$en {
	_Translations$home$logs$import$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Çağrı işareti: ${calls}',
		other: 'Çağrı işaretleri: ${calls}',
	);
	@override String get noStationCall => 'İstasyon Çağrı İşareti Yok';
	@override String date({required Object date}) => 'Tarih: ${date}';
	@override String dateRange({required Object range}) => 'Tarih aralığı: ${range}';
	@override String get skippedOne => '1 kayıt okunamadı';
	@override String skippedOther({required Object count}) => '${count} kayıt okunamadı';
	@override String get readingTitle => 'ADIF dosyası okunuyor…';
	@override String get parsingTitle => 'Kayıtlar ayrıştırılıyor…';
	@override String get comparingTitle => 'Önceki içe aktarmalarla karşılaştırılıyor…';
	@override String get checkingTitle => 'Çift kayıtlar kontrol ediliyor…';
	@override String get importingTitle => 'QSO\'lar içe aktarılıyor…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi kontrol edildi';
	@override String parsingDetail({required Object total, required Object done}) => '${total} Kb\'den ${done} Kb';
	@override String comparingDetail({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi karşılaştırıldı';
	@override String importingDetail({required Object total, required Object imported}) => '${total} kayıttan ${imported} tanesi içe aktarıldı';
}

// Path: home.logs.review
class _Translations$home$logs$review$tr extends Translations$home$logs$review$en {
	_Translations$home$logs$review$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'İnceleme Setleri';
	@override String get title => 'İnceleme';
	@override String get column => 'Sorun';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'İncelenecek ${n} QSO',
		other: 'İncelenecek ${n} QSO',
	);
	@override String get pin => 'Sonrası için sakla';
	@override String get unpin => 'Saklamayı bırak';
	@override String get dismissAll => 'Tümünü yok say';
	@override String get close => 'Loga dön';
	@override String get dismiss => 'Yok say';
	@override String get restore => 'Geri getir';
	@override String get edited => 'Sonradan düzenlendi';
	@override String get empty => 'Burada incelenecek bir şey kalmadı';
	@override String get gone => 'Bu inceleme seti artık yok';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$tr extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Varsayılan';
	@override String untitledName({required Object number}) => 'Düzen ${number}';
	@override String switcherLabel({required Object name}) => 'Düzen: ${name}';
	@override String get menuNew => 'Yeni…';
	@override String get menuExport => 'Dışa Aktar…';
	@override String get menuImport => 'İçe Aktar…';
	@override String get menuTitle => 'Düzenler';
	@override String get newTitle => 'Yeni Düzen';
	@override String get editTitle => 'Düzeni Düzenle';
	@override String get edit => 'Düzenle';
	@override String get duplicateCurrent => 'Geçerli düzeni çoğalt';
	@override String get startFromDefault => 'Varsayılan düzenden başla';
	@override String get nameLabel => 'Ad';
	@override String get descriptionLabel => 'Açıklama';
	@override String get create => 'Oluştur';
	@override String leaveEditTitle({required Object name}) => '"${name}" düzenindeki değişiklikler kaydedilsin mi?';
	@override String get leaveEditBody => 'Bu düzende kaydetmediğiniz değişiklikler var.';
	@override String get discard => 'At';
	@override String get deleteTitle => 'Bu düzen silinsin mi?';
	@override String deleteBody({required Object name}) => '"${name}" düzenini silmek istediğinizden emin misiniz?';
	@override String get exportTitle => 'Düzeni Dışa Aktar';
	@override String get exportPick => 'Dışa aktarılacak paneller';
	@override String get tabSet => 'Sekme Grubu';
	@override String get exportAction => 'Dışa Aktar';
	@override String exported({required Object location}) => 'Düzen ${location} konumuna kaydedildi';
	@override String exportFailed({required Object error}) => 'Düzen dışa aktarılamadı: ${error}';
	@override String get importTitle => 'Düzeni İçe Aktar';
	@override String importFromOtherView({required Object view}) => '${view} görünümü için yapılmış: yalnızca o görünümde bulunan paneller dışarıda bırakıldı.';
	@override String get viewHome => 'Ana Sayfa';
	@override String get viewOperation => 'Operasyon';
	@override String get viewLogs => 'Loglar';
	@override String get viewChase => 'Avlama';
	@override String get importAsNew => 'Yeni bir düzen olarak';
	@override String get importReplace => 'Bu düzenin yerine';
	@override String get importAdd => 'Bu düzene eklenerek';
	@override String get importAddHint => 'Paneller sağda yeni bir sütuna gelir.';
	@override String get importPick => 'İçe aktarılacak paneller';
	@override String get importReplaceSettings => 'Burada zaten kurulu panellerin ayarlarını değiştir';
	@override String get importAction => 'İçe Aktar';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} bu uygulamanın okuyabildiği bir düzen değil: ${problem}';
	@override String problemNotYaml({required Object line}) => 'metin geçerli YAML değil (satır ${line})';
	@override String get problemNotLayoutFile => 'bir Ham2K düzen dosyası değil';
	@override String get problemNewerVersion => 'uygulamanın daha yeni bir sürümüyle yazılmış';
	@override String get problemNoArrangement => 'hiç yerleşim içermiyor';
	@override String get problemMalformed => 'bir kısmı düzen biçimine uymuyor';
	@override String get problemTooLarge => 'çok büyük';
	@override String importPickerFailed({required Object error}) => 'Dosya açılamadı: ${error}';
	@override String importFailed({required Object error}) => 'Düzen içe aktarılamadı: ${error}';
	@override String duplicateFailed({required Object error}) => 'Düzen kopyalanamadı: ${error}';
	@override String get importNothing => 'Hiç panel seçilmedi, bu yüzden hiçbir şey içe aktarılmadı.';
	@override String importSkipped({required Object panels}) => 'Dışarıda bırakıldı: ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels} tutuldu: küçük ekran yerleşimi onsuz olamaz.';
	@override String get notOffered => 'Bu görünümde mevcut değil';
	@override String get alreadyPlaced => 'Zaten bu düzende';
	@override String needsExtension({required Object name}) => '${name} gerekir';
	@override String get listRecoveredTitle => 'Düzen adları okunamadı';
	@override String get listRecoveredBody => 'Bu görünümün düzen listesi okunamadı. Tüm düzenler hâlâ burada, adları yerine numaralandırılmış.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$tr extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Log ve giriş alanları';
	@override String get infoDescription => 'Çalışılan istasyon hakkında bildiklerimiz';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Otomatik';
	@override String get infoThemeGray => 'Gri';
	@override String get infoThemeMuted => 'Soluk';
	@override String get infoThemeContrast => 'Kontrast';
	@override String get infoThemeTeal => 'Petrol mavisi';
	@override String get infoChecklistStyle => 'Kontrol Listesi Stili';
	@override String get infoHighlightPending => 'Bekleyenleri vurgula';
	@override String get infoHighlightWorked => 'Çalışılanları vurgula';
	@override String get spotsDescription => 'DX cluster\'lardan ve aktivite programlarından gelen spotlar';
	@override String get mapDescription => 'Temasların nerede olduğu';
	@override String get summariesDescription => 'Operasyonun istatistikleri ve puanları, seçtiğiniz bölümler ve sırayla';
	@override String get summariesSections => 'Bölümler ve Sıra';
	@override String get summariesDays => 'Her gün';
	@override String get summariesReset => 'Listeyi sıfırla';
	@override String get summariesAllHidden => 'Tüm bölümler gizli. Gösterilecekleri bu panelin ayarlarından seçin.';
	@override String get clockDescription => 'Herhangi bir saat diliminde bir saat kadranı';
	@override String get clockFace => 'Kadran';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analog';
	@override String get clockZone => 'Saat Dilimi';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Bu cihaz';
	@override String get clockShowSeconds => 'Saniyeleri göster';
	@override String get weatherDescription => 'Çalıştığınız yerde şu anki ve önümüzdeki sekiz saatin hava koşulları';
	@override String get weatherUseOperationLocation => 'Operasyonun konumunu kullan';
	@override String get weatherLocation => 'Konum';
	@override String get weatherLocationDescription => 'Bir grid karesi (FN31pr) veya enlem,boylam. \'Operasyonun konumunu kullan\' işaretliyken yok sayılır.';
	@override String get weatherNoLocation => 'Konum ayarlanmadı. Bu panele ayarlarından bir konum verin veya onu konumu olan bir operasyonun içine yerleştirin.';
	@override String weatherBadLocation({required Object location}) => '${location} konumu okunamadı. FN31pr gibi bir grid karesi veya 42.36,-71.06 kullanın.';
	@override String get weatherUnreachable => 'Open-Meteo\'ya ulaşılamadı — ağ yok mu? Birazdan tekrar denenecek.';
	@override String get weatherUnreadable => 'Open-Meteo yanıt verdi, ancak okunabilir bir şeyle değil. Birazdan tekrar denenecek.';
	@override String weatherGusts({required Object speed}) => 'hamle ${speed}';
	@override String get panelAgeNow => 'az önce';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} dk önce',
		other: '${count} dk önce',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${count} sa önce',
		other: '${count} sa önce',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$tr weatherConditions = _Translations$operation$layout$panels$weatherConditions$tr._(_root);
	@override String get websiteDescription => 'Seçtiğiniz bir web sayfası, bir bölmede';
	@override String get websiteUrl => 'Adres';
	@override String get websiteRefresh => 'Yenile';
	@override String get websiteRefreshNever => 'Hiçbir zaman';
	@override String get websiteRefresh1 => 'Her dakika';
	@override String get websiteRefresh5 => 'Her 5 dakikada bir';
	@override String get websiteRefresh15 => 'Her 15 dakikada bir';
	@override String get websiteTitle => 'Panel Adı';
	@override String get websiteRefreshNow => 'Şimdi Yenile';
	@override String get websiteNoUrl => 'Henüz adres yok. Bir sayfa seçmek için bu panelin ayarlarını açın.';
	@override String get websiteBadUrl => 'Bu bir web adresine benzemiyor. https:// ile başlaması gerekir';
	@override String get websiteNotHttps => 'Burada yalnızca https:// adresleri gösterilebilir.';
	@override String get websiteUnsupported => 'Bu sistemde web sayfaları bir panelde gösterilemez.';
	@override String get websiteOpenExternally => 'Tarayıcıda Aç';
	@override String websiteLoadFailed({required Object reason}) => 'Sayfa yüklenemedi: ${reason}';
	@override String websiteBack({required Object site}) => '${site} sitesine dön';
	@override String get remoteScreenDescription => 'Diğer cihazlarınızdan birinin paylaştığı bir ekran, uygulama veya pencere.';
	@override String get remoteScreenTarget => 'Ekran';
	@override String get remoteScreenChoose => 'Bir ekran seçin…';
	@override String get remoteScreenPickerTitle => 'Paylaşılan Ekranlar';
	@override String get remoteScreenPickerEmpty => 'Cihazlarınızın hiçbiri ekran paylaşmıyor. Görmek istediğiniz cihazda Ayarlar → Diğer Cihazlar altında Ekranları ve pencereleri paylaş seçeneğini açın.';
	@override String get remoteScreenUnset => 'Ekran seçilmedi. Diğer cihazlarınızın paylaştığı bir ekranı seçmek için bu panelin ayarlarını açın.';
	@override String get remoteScreenConnecting => 'Bağlanıyor…';
	@override String get remoteScreenPeerAway => 'Bu cihaz şu anda bağlı değil.';
	@override String get remoteScreenNotOffered => 'Bu cihaz bu ekranı paylaşmayı durdurdu.';
	@override String get remoteScreenNoListener => 'Bu cihaz bağlantı kabul edemiyor — güvenlik duvarını kontrol edin.';
	@override String get remoteScreenNoLan => 'Ekranlar Bluetooth üzerinden değil, yalnızca yerel ağ üzerinden paylaşılır.';
	@override String get remoteScreenRefused => 'Bu cihaz bu ekranı paylaşmayı reddetti.';
	@override String get remoteScreenAdjust => 'Görünümü Ayarla';
	@override String get remoteScreenDetail => 'Ayrıntı';
	@override String get remoteScreenDetailStandard => 'Standart';
	@override String get remoteScreenDetailHigh => 'Yüksek';
	@override String get remoteScreenDetailMaximum => 'Maksimum';
	@override String get remoteScreenAdjustDone => 'Tamam';
	@override String get remoteScreenZoomIn => 'Yakınlaştır';
	@override String get remoteScreenZoomOut => 'Uzaklaştır';
	@override String get remoteScreenStopped => 'Bu ekran veya pencere artık gösterilmiyor.';
	@override String get remoteScreenCaptureFailed => 'Bu cihaz o ekranı yakalayamadı — Ekran Kaydı izni gerekebilir.';
	@override String get remoteScreenNoAnswer => 'Bu cihaz yanıt vermedi. Ekran paylaşımı açık olmayabilir.';
	@override String get remoteScreenNoMedia => 'Görüntü için bağlantı açılamadı. Bu cihazdaki güvenlik duvarını kontrol edin.';
	@override String get remoteScreenWrongAddress => 'Görüntü bağlantısı başka bir ağ adresinden geldiği için o cihaz bağlantıyı reddetti. Bu cihaz birden fazla ağa bağlıysa yalnızca birini kullanın.';
	@override String get solarDescription => 'Güneş ve jeomanyetik koşullar, bant bant yayılım ile';
	@override String get solarUnreachable => 'hamqsl.com\'a ulaşılamadı — ağ yok mu? Birazdan tekrar denenecek.';
	@override String get solarUnreadable => 'hamqsl.com yanıt verdi, ancak kullanabileceğimiz bir veriyle değil. Birazdan tekrar denenecek.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Gündüz';
	@override String get solarBandNight => 'Gece';
	@override String get solarBandGood => 'İyi';
	@override String get solarBandFair => 'Orta';
	@override String get solarBandPoor => 'Zayıf';
	@override String solarSources({required Object primary, required Object secondary}) => 'Kaynaklar: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Bağlantı zorlanıyor — kareler atlanıyor.';
	@override String get remoteScreenStalled => 'Kareler ulaşmıyor — bu bağlantı çok yavaş olabilir.';
	@override String get radioDescription => 'Bir telsizin ön paneli — CAT kontrolüyle frekans, mod ve güç';
	@override String get radioStyle => 'Stil';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Modern';
	@override String get radioRadio => 'Telsiz';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — atanmış telsiz yok';
	@override String get radioNoRadio => 'Gösterilecek telsiz yok. Bu panelin ayarlarından birini seçin veya İstasyon Yapılandırması altında bir tane ekleyin.';
	@override String get radioNotConfigured => 'Bu telsiz henüz yapılandırılmadı. Portunu veya adresini İstasyon Yapılandırması altında seçin.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Telsiz bağlı değil';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Bu telsize bağlan';
	@override String get radioDisconnect => 'Bu telsizin bağlantısını kes';
	@override String get radioStopConnecting => 'Bu telsize bağlanmayı durdur';
	@override String get radioStale => 'VERİ YOK';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'yüksek SWR';
	@override String get rotatorNoRotator => 'Gösterilecek rotor yok. Bu panelin ayarlarından birini seçin veya İstasyon Yapılandırması altında bir tane ekleyin.';
	@override String get rotatorNoLocation => 'Haritayı ortalamak için konum yok. Bu panelin ayarlarından bir konum belirleyin.';
	@override String get rotatorDisconnected => 'bağlı değil';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'yanıt vermiyor';
	@override String get rotatorResetView => 'Haritanın tamamını yeniden göster';
	@override String get mapResetView => 'Panelin kendi görünümüne dön';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'K';
	@override String get rotatorEast => 'D';
	@override String get rotatorSouth => 'G';
	@override String get rotatorWest => 'B';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$tr extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sıkıştırılmış dosya adlarını kullan';
	@override String get descriptionOn => 'Yükleme araçları için kısa adlar kullanılıyor, ör. N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Okunabilir adlar kullanılıyor, ör. 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$tr extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gizli bilgileri dahil et';
	@override String get descriptionOn => 'Adlar, adresler, e-postalar, grid kareleri ve notlar dahil ediliyor';
	@override String get descriptionOff => 'Adlar, adresler, e-postalar, grid kareleri ve notlar dışarıda bırakılıyor';
	@override String get note => 'Tam ADIF Dışa Aktarımı her zaman her şeyi içerir';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$tr extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Önce bir e-posta adresi ekleyin';
	@override String get needsEmailBody => 'Ham2K File Stash dosyalarınızı LoFi hesabınızdaki e-posta adresine gönderir ve stash.ham2k.net adresinde bu adresle giriş yaparsınız. Hesabınızda henüz onaylanmış bir adres yok — Ayarlar › Bulut Senkronizasyonu bölümünden ekleyin.';
	@override String get openSyncSettings => 'Bulut Senkronizasyonunu Aç';
	@override String get replaceTitle => 'Son stash değiştirilecek';
	@override String replaceBody({required Object name}) => '“${name}” öğesini 6 saatten kısa bir süre önce gönderdiniz ve henüz indirilmedi. Ücretsiz hesaplar aynı anda bir stash tutar, bu yüzden şimdi göndermek onun yerini alır.';
	@override String get replaceConfirm => 'Yine de Gönder';
	@override String get failedTitle => 'Ham2K File Stash\'e gönderilemedi';
	@override String get sentTitle => 'Ham2K File Stash\'e gönderildi';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Herhangi bir tarayıcıdan **[stash.ham2k.net](https://stash.ham2k.net)** adresini ziyaret ederek bu dosyayı alabilirsiniz.',
		other: 'Herhangi bir tarayıcıdan **[stash.ham2k.net](https://stash.ham2k.net)** adresini ziyaret ederek bu dosyaları alabilirsiniz.',
	);
	@override String get mayHaveArrived => 'Stash\'ten yanıt yok — dosya yine de ulaşmış olabilir. Tekrar göndermeden önce stash.ham2k.net adresini kontrol edin';
	@override String get notSent => 'gönderilmedi';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Bu dosya ulaşmadı:',
		other: 'Bu ${n} dosya ulaşmadı:',
	);
	@override String get emailOffer => 'Ya da kolaylık olması için size doğrudan bağlantı içeren bir e-posta gönderebiliriz.';
	@override String get emailMe => 'Bana Bağlantıyı E-postayla Gönder';
	@override String get emailSent => 'Size indirme bağlantısını e-postayla gönderdik.';
	@override String emailFailed({required Object error}) => 'E-posta gönderilemedi: ${error}';
	@override String get freeTier => 'Ücretsiz hesaplar aynı anda yalnızca bir stash tutabilir. Aboneler istedikleri kadar tutabilir.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} dosya Ham2K File Stash\'e gönderildi (stash.ham2k.net)',
		other: '${n} dosya Ham2K File Stash\'e gönderildi (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$tr extends Translations$operation$export$push$en {
	_Translations$operation$export$push$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Senkronize Et & Hizmetlere Gönder';
	@override String get pushOnlyTitle => 'Hizmetlere Gönder';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Gönderilecek ${n} QSO',
		other: 'Gönderilecek ${n} QSO',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: 'Kaldırılacak ${n}',
		other: 'Kaldırılacak ${n}',
	);
	@override String toSendTo({required num count, required Object destination, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${destination} hizmetine gönderilecek ${n} QSO',
		other: '${destination} hizmetine gönderilecek ${n} QSO',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO gönderildi',
		other: '${n} QSO\'nun tümü gönderildi',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO ${destination} hizmetine gönderildi',
		other: '${n} QSO\'nun tümü ${destination} hizmetine gönderildi',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} QSO gönderildi',
		other: '${n} QSO gönderildi',
	);
	@override String get nothingToSend => 'Gönderilecek bir şey yok';
	@override String get done => 'Tamamlandı';
	@override String pending({required Object count}) => '${count} bekliyor';
	@override String completed({required Object count}) => '${count} tamamlandı';
	@override String get button => 'Gönder';
	@override String buttonFor({required Object name}) => 'Gönder: ${name}';
	@override String progress({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi gönderiliyor…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count,
		one: '${n} başarısız: ${error}',
		other: '${n} başarısız, ilki: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Gönderme başarısız: ${error}';
	@override String get timedOut => 'Hizmet yanıt vermekte çok geç kaldı, bu yüzden gönderme durdu. Tamamlamak için yeniden gönderin.';
	@override String loadFailed({required Object error}) => 'Hizmetler kontrol edilemedi: ${error}';
	@override String get checkFailed => 'Kontrol edilemedi';
	@override String get review => 'İncele';
	@override String reviewFor({required Object name}) => '${name} hizmetinin kabul etmediği QSO\'ları incele';
	@override String get reviewNotKept => 'Beklenmeyen nedenlerle hataların ve diğer sorunların inceleme listesi hazırlanamadı. Bir kez daha denemek için yeniden gönderin.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$tr extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Asya';
	@override String get eu => 'Avrupa';
	@override String get na => 'Kuzey Amerika';
	@override String get oc => 'Okyanusya';
	@override String get sa => 'Güney Amerika';
	@override String get an => 'Antarktika';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$tr extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotları Filtrele';
	@override String get band => 'Bant';
	@override String get mode => 'Mod';
	@override String get age => 'Süre';
	@override String get sources => 'Kaynaklar';
	@override String get continent => 'Kıta';
	@override String get sorting => 'Sıralama';
	@override String get sortByTime => 'Spot Zamanına Göre';
	@override String get sortByFrequency => 'Frekansa Göre';
	@override String get sortByWanted => 'En Çok Aranan';
	@override String get groupByBand => 'Banda Göre Grupla';
	@override String get groupCallsWithNotes => 'Notlu Çağrıları Grupla';
	@override String get alertingOnly => 'Yalnızca Uyarılı Spotlar';
	@override String get sourceNoReply => 'Yanıt yok';
	@override String get sourceError => 'Hata';
	@override String get sourceLocal => 'Burada girilen';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$tr extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loglama paneli meşgul';
	@override String get editingBody => 'Loglanmış bir teması düzenliyorsunuz. Bunun yerine bu spotu loglamak mı, yoksa geri dönüp düzenlemeyi bitirmek mi istersiniz?';
	@override String get composingBody => 'Bir temas girmeye başladınız. Bunun yerine bu spotu loglamak mı, yoksa geri dönüp yazdığınızı bitirmek mi istersiniz?';
	@override String get goBack => 'Geri dön';
	@override String get clearAndLog => 'Temizle ve spotu logla';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$tr extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sol El Modu';
	@override String get descriptionOn => 'Solak kullanıcılar için düzen kullanılıyor';
	@override String get descriptionOff => 'Sağlak kullanıcılar için düzen kullanılıyor';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$tr extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ülke Bayrakları';
	@override String get dx => 'Yalnızca DX QSO\'ları için göster';
	@override String get all => 'Tüm QSO\'lar için bayrak göster';
	@override String get none => 'Hiç bayrak gösterme';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$tr extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Yalnızca DX QSO\'ları için bayraklar gösteriliyor';
	@override String get all => 'Tüm QSO\'lar için bayraklar gösteriliyor';
	@override String get none => 'Hiçbir bayrak gösterilmiyor';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$tr extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operatör Öner';
	@override String get descriptionOn => 'Operasyon farklı bir istasyon çağrı işaretiyle yapıldığında çağrı işaretiniz operatör olarak öneriliyor';
	@override String get descriptionOff => 'Siz doldurmadıkça operatör boş bırakılıyor';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$tr extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yönü Göster';
	@override String get descriptionOn => 'İstasyona tahmini yön gösteriliyor';
	@override String get descriptionOff => 'Yön bilgisi gösterilmiyor';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$tr extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ters yönü de göster';
	@override String get descriptionOn => 'İstasyondan yön de "45° / 225°" şeklinde gösteriliyor';
	@override String get descriptionOff => 'Yalnızca istasyona yön gösteriliyor';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$tr extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loglama alanlarının yerini değiştir';
	@override String get oursFirst => 'Önce bizimkiler';
	@override String get theirsFirst => 'Önce onlarınkiler';
	@override String get byStyle => 'Run / S&P durumuna göre';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$tr extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Her zaman önce bizim alanlarımız gösteriliyor';
	@override String get theirsFirst => 'Her zaman önce onların alanları gösteriliyor';
	@override String get byStyle => 'S&P yaparken önce onların alanları gösteriliyor';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$tr extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Run / S&P çalışma stillerini takip et';
	@override String get never => 'Hiçbir zaman';
	@override String get keyer => 'Keyer kullanırken';
	@override String get always => 'Her zaman';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$tr extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get never => 'Run mı yoksa S&P mi yaptığınız takip edilmiyor';
	@override String get keyer => 'Bir operasyonda keyer ile bir mesaj gönderdiğinizde veya Run ya da S&P\'yi kendiniz seçtiğinizde takip ediliyor';
	@override String get always => 'Run mı yoksa S&P mi yaptığınız takip ediliyor ve her temasa kaydediliyor';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$tr extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Run/S&P göstergesini her zaman göster';
	@override String get descriptionOn => 'Run veya S&P yaparken gösteriliyor';
	@override String get descriptionOff => 'Yalnızca run yaparken gösteriliyor';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$tr extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alanlarda Otomatik İlerleme';
	@override String get description => 'Değerin tamamı girildiğinde otomatik olarak ilerle, yalnızca bazı alanlarda (* ile işaretli)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$tr extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Varsayılan rapor — Telefon';
	@override String get description => 'SSB, FM veya AM\'de gönderilen ya da alınan rapor boş bırakıldığında kullanılır';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$tr extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Varsayılan rapor — CW ve veri';
	@override String get description => 'CW, RTTY ve diğer veri modlarında gönderilen ya da alınan rapor boş bırakıldığında kullanılır';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$tr extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Varsayılan rapor — FT8 ve zayıf sinyal modları';
	@override String get description => 'FT8, FT4, JS8, Q65 ve JT modlarında gönderilen ya da alınan rapor boş bırakıldığında kullanılır';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$tr extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sayılar Satırı';
	@override String get description => 'Loglama sırasında klavyenin üstünde bir sayı tuşları satırı göster';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$tr extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Eğik çizgi ve nokta tuşu';
	@override String get description => 'Bağlama göre bir tuş ekler: çağrı işaretleri için “/”, sayılar için “.”';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$tr extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tuşa basınca titreşim';
	@override String get description => 'Bir sayı tuşuna dokunduğunuzda dokunsal geri bildirim';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$tr extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Devre Dışı';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$tr extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'giriş yapmak için operatör çağrı işareti yok';
	@override String get connectFailed => 'sunucuya ulaşılamadı';
	@override String get needsPassword => 'sunucu şifre istiyor, ancak kayıtlı şifre yok';
	@override String get loginFailed => 'sunucu girişi kabul etmedi';
	@override String get disconnected => 'sunucu bağlantıyı kapattı';
	@override String get timeout => 'sunucu yanıt vermedi';
	@override String get off => 'Cluster\'a bağlan kapalı';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$tr extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$tr extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'PTT\'yi Klavyeyle Kontrol Et';
	@override late final _Translations$settings$radio$pttKey$modes$tr modes = _Translations$settings$radio$pttKey$modes$tr._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$tr descriptions = _Translations$settings$radio$pttKey$descriptions$tr._(_root);
	@override String get key => 'PTT Tuşu';
	@override String get pill => 'TX';
	@override String get transmitting => 'Gönderimde';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$tr extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Akıllı VFO Yuvarlama';
	@override String get descriptionOn => 'Düğmeyi çevirmeyi bıraktığınızda frekans makul bir adıma yuvarlanıyor. Yalnızca ses modlarında.';
	@override String get descriptionOff => 'Frekans tam olarak ayarladığınız yerde bırakılıyor.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$tr extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Akıllı Yuvarlama: Bekleme süresi';
	@override String get description => 'Frekans yuvarlanmadan önce düğmenin ne kadar süre durması gerektiği. Kısa olursa anında hissedilir; uzun olursa yavaş bir harekete yer bırakır.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$tr extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Akıllı Yuvarlama: Uzun hareket';
	@override String get description => 'En az bu kadar hareket ederseniz, ne kadar yavaş bitirirseniz bitirin frekans tam bir kHz\'e yuvarlanır.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$tr extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Akıllı Yuvarlama: En küçük hareket';
	@override String get description => 'Bundan daha az hareket ederseniz frekans yuvarlanmaz, böylece hassas ayar olduğu gibi kalır.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$tr extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Akıllı Yuvarlama: En yavaş hareket';
	@override String get description => 'Düğmeyi bundan daha yavaş çevirirseniz, uzun bir hareket olmadıkça frekans yuvarlanmaz.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$tr extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Kapalı';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter mesaj gönderir';
	@override String get off => 'Kapalı';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter Mesaj Gönderir: ${state}. Değiştirmek için dokunun.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$tr extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keyer hızı';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$tr extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'CW Keyer Mesajları';
	@override String get notSupported => 'Bu telsiz CW anahtarlamayı desteklemiyor';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Mesaj ${n}';
	@override String get labelField => 'Etiket';
	@override String labelKey({required Object n}) => 'F${n} etiketi';
	@override String get details => 'Ayrıntılar';
	@override String get empty => '(boş)';
	@override String get sets => 'Mesaj Seti';
	@override String get setDefault => 'Varsayılan';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM Mesajları';
	@override String get setSaved => 'Mesajlarım';
	@override String get setsTitle => 'CW Mesaj Setleri';
	@override String get manageSets => 'CW Setlerini Yönet…';
	@override String get fileLabel => 'Ham2K CW mesaj seti';
	@override String get fileStem => 'CW Mesajları';
	@override String get repeat => 'Mesaj 1\'i Tekrarla';
	@override String get repeatShort => 'M1\'i Tekrarla';
	@override String get cooldown => 'Tekrar öncesi bekleme';
	@override String cooldownSeconds({required Object n}) => '${n} saniye';
	@override String get repeatWait => 'Tekrarlanıyor';
	@override String get keyboard => 'Göndermek için yazın';
	@override String get keyboardField => 'Göndermek için yazın';
	@override String get help => 'Yardım';
	@override String get helpTitle => 'CW Mesajları Yazma';
	@override String get helpIntro => 'Mesajlar aşağıdaki değerlerle şablonlar kullanabilir:';
	@override String get helpOpCall => 'Çağrı işaretiniz';
	@override String get helpQsoCall => 'Karşı tarafın çağrı işareti — bir // yığınında, loglanacak çağrı';
	@override String get helpQsoFullCall => 'Geçerli bir çağrı varsa karşı tarafın çağrı işareti; kısmi çağrıda boş';
	@override String get helpQsoPartial => 'Kısmi bir çağrı; tam ve geçerli bir çağrı varsa boş';
	@override String get helpQsoNextCall => 'Bir // yığınında, geçerli tam bir çağrı varsa sıradaki loglama için seçilecek çağrı';
	@override String get helpQsoNextPartial => 'Bir // yığınında, mevcut temas loglandıktan sonraki kısmi çağrı';
	@override String get helpQsoName => 'Karşı tarafın adı; yazıldığı gibi, yoksa sorgudan';
	@override String get helpQsoState => 'Karşı tarafın eyaleti; yazıldığı gibi, yoksa sorgudan';
	@override String get helpKeyerMsg => 'Başka bir mesajın içinde, gönderileceği haliyle Mesaj 1. 1\'den 8\'e kadar olan mesajlar için geçerlidir';
	@override String get helpQsoRst => 'Gönderdiğiniz rapor';
	@override String get helpQsoSerial => 'Seri numarası gönderilen bir yarışmada seri numaranız';
	@override String get helpPad => 'O kadar haneye sıfırla tamamlar: 7, 007 olarak gönderilir';
	@override String get helpCut => 'Kısaltılmış rakamlar, 0 için T ve 9 için N: 599, 5NN olarak gönderilir';
	@override String get helpCutDigits => 'Kısaltılacak rakamları tırnak içinde seçer — 0 T, 1 A, 5 E, 9 N olur';
	@override String get helpFullExample => 'Tam örnek:';
	@override String get helpExample => 'W1AW 5NN TT7 gönderir';
	@override String get helpEsmIntro => 'Enter Mesaj Gönderir açıkken Enter, N1MM\'deki gibi mesajları fonksiyon tuşlarına göre gönderir. ESM Mesajları seti şunlarla başlar:';
	@override String get helpEsmCq => 'Run modunda, çağrı alanı boşken Enter CQ çağırır';
	@override String get helpEsmExchange => 'Değişiminiz: Run modunda karşı tarafın çağrısından sonra, S&P\'de onlar cevap verdikten sonra';
	@override String get helpEsmThanks => 'Teşekkür, temas loglandıktan sonra: qso loglanan temas, next ise sıradaki temastır';
	@override String get helpEsmMyCall => 'S&P\'de, cevap verdiğiniz istasyona çağrınız';
	@override String get helpEsmHisCall => 'Run modunda, değişiminizden önce karşı tarafın çağrısı';
	@override String get helpEsmAgain => 'Değişimlerinden hiçbir şey alınamadığında tekrar sorar';
	@override String get helpEsmStackThanks => '// yığınları için önerilen F3: teşekkür eder, ardından yığındaki sıradaki istasyonu çağırıp değişiminizi gönderir ya da kısmi çağrıyı geri sorar (TU KR?); yığında kimse kalmadıysa yalnızca TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$tr extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Ses';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$tr extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Telefon Keyer Mesajları';
	@override String get notSupported => 'Bu telsiz Telefon mesajlarını desteklemiyor';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Mesaj ${n}';
	@override String messageTitle({required Object n}) => 'Ses hafızası ${n}';
	@override String get labelField => 'Etiket';
	@override String labelKey({required Object n}) => 'Ses hafızası ${n} etiketi';
	@override String durationSeconds({required Object n}) => '${n} sn';
	@override String get emptyOnRadio => 'Boş';
	@override String get notMeasured => 'Uzunluk bilinmiyor';
	@override String get recordButton => 'Kaydet';
	@override String get stopButton => 'Durdur';
	@override String get repeat => 'Mesaj 1\'i Tekrarla';
	@override String recordHelpTitle({required Object model}) => '${model} Notları:';
	@override String namedOnDevice({required Object device}) => 'Bu hafızalar ${device} cihazındaki telsizde. Adları ve uzunlukları o cihaza ait.';
	@override String get namedOnRadio => 'Telsizde kayıtlı; telsizin diğer istemcileri de onu orada görür.';
	@override String get recordHelpYaesuDvs => 'Telsizde [REC] göstergesini bekleyin, ardından PTT düğmesini basılı tutup mesajınızı kaydedin. İstenmeyen tıklamaları önlemek için PTT\'yi bırakmadan önce uygulamadaki Durdur düğmesine basarak kaydı bitirin.';
	@override String get recordHelpFt891 => '[REC] göstergesinin en az dört kez yanıp sönmesini bekleyin, ardından PTT düğmesini basılı tutup mesajınızı kaydedin. İstenmeyen tıklamaları önlemek için PTT\'yi bırakmadan önce uygulamadaki Durdur düğmesine basarak kaydı bitirin.';
	@override String get recordHelpK3 => 'MIC kazancını ses tepelerinde 5 ALC çubuğu gösterecek şekilde ayarlayın. REC\'e basın (asla PTT\'ye değil), ardından M1–M4\'ten birine basın, konuşun ve durdurmak için yine REC\'e basın. Telsizin iki bankası arasında geçiş yapmak için REC\'i basılı tutun.';
	@override String get pill => 'Ses';
	@override String play({required Object n}) => '${n} numaralı hafızayı oynat';
	@override String get stop => 'Durdur';
	@override String record({required Object n}) => '${n} numaralı hafızayı kaydet';
	@override String get stopRecording => 'Kaydı durdur';
	@override String get playing => 'Oynatılıyor…';
	@override String get recording => 'Kaydediliyor…';
	@override String recordingMemory({required Object label}) => '${label} kaydediliyor';
	@override String get doubtful => 'Telsiz bunu oynattı mı? Hemen boşta olduğunu bildirdi.';
	@override String get recordOnRadio => 'Hafızaları telsizin kendisinde kaydetmeniz gerekir.';
	@override String get sets => 'Mesaj Seti';
	@override String get soundFilesSet => 'Bu bilgisayardaki ses dosyaları';
	@override String get openFileButton => 'Dosya Aç';
	@override String deleteSetConfirm({required Object name}) => '${name} ve kayıtları silinsin mi? Bu işlem geri alınamaz.';
	@override String get setsTitle => 'Ses Mesajı Setleri';
	@override String get manageSets => 'Ses Setlerini Yönet…';
	@override String get fileLabel => 'Ham2K ses mesajı seti';
	@override String get fileStem => 'Ses Mesajları';
	@override String get output => 'Ses çıkışı';
	@override String outputFor({required Object radio}) => 'Telsiz ${radio} için ses çıkışı';
	@override String get input => 'Kayıt kaynağı';
	@override String get outputRadio => 'Ağ üzerinden telsize gönder';
	@override String get inputDefault => 'Sistem varsayılanı';
	@override String get pickDevice => 'Bir ses cihazı seçin';
	@override String deviceMissing({required Object name}) => '${name} (bağlı değil)';
	@override String get lead => 'TX başlangıç gecikmesi';
	@override String get tail => 'TX bitiş gecikmesi';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Dinle';
	@override String get notRecorded => 'Kaydedilmedi';
	@override String get unplayable => 'Bu dosya oynatılamıyor';
	@override String get problemNoOutput => 'Bir mesaj oynatmadan önce telsizi besleyen ses cihazını seçin.';
	@override String get problemOutputMissing => 'Telsizi besleyen ses cihazı bağlı değil.';
	@override String get problemInputMissing => 'Kayıt cihazı bağlı değil.';
	@override String get problemDeviceFailed => 'Ses cihazı açılamadı.';
	@override String get problemNotRecorded => 'Bu mesajın henüz kaydı yok.';
	@override String get problemRecordingSilent => 'Kayıt cihazı hiç ses almadı, bu yüzden mesaj olduğu gibi bırakıldı. Girişi ve uygulamanın mikrofonu kullanma izni olduğunu kontrol edin.';
	@override String get problemRadioAudioUnavailable => 'Telsiz şu anda uygulamadan ses almıyor. Bunun için telsize ağ bağlantısı gerekir.';
	@override String get problemSourceRefused => 'Telsiz gönderim sesini uygulamaya geçirmedi, bu yüzden mesaj durdu. Telsizi uygulamanın sesini gönderecek şekilde ayarlayın.';
	@override String get problemCannotKey => 'Bu telsiz CAT üzerinden anahtarlanamıyor, bu yüzden bilgisayar ona mesaj oynatamaz.';
	@override String get problemUnplayable => 'Bu mesajın dosyası uygulamanın oynatabildiği bir ses dosyası değil. WAV, FLAC veya MP3 dosyası kullanın ya da yeniden kaydedin.';
	@override String get problemRecordingFailed => 'Kayıt yarıda kesildi, bu yüzden mesaj olduğu gibi bırakıldı. Kayıt cihazının hâlâ bağlı olduğunu ve diskte yer olduğunu kontrol edin.';
	@override String get problemFileFailed => 'Kayıt mesajın yerine kaydedilemedi, bu yüzden mesaj olduğu gibi bırakıldı.';
	@override String problemWordsMissing({required Object words}) => 'Bu mesaj, kaydetmediğiniz sözcükleri gerektiriyor: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Bu mesajın şablonunda bir sorun var: ${error}';
	@override String get problemNoOperation => 'Kendi sözcüklerinizle söylenen mesajlar, söylenecek bir temasın olduğu bir operasyonda veya Avlama\'da oynatılır.';
	@override String get problemNothingSaid => 'Bu mesaj bu temas için hiçbir şey söylemiyor.';
	@override String get templateField => 'Kendi sözcüklerimle söyle';
	@override String get templateHelp => 'Kaydı oynatmak için boş bırakın. Aksi halde mesaj, her temas için doldurularak, kaydettiğiniz sözcüklerle ve şu değerlerle söylenir:';
	@override String get help => 'Yardım';
	@override String get helpTitle => 'Mesajları Kendi Sözcüklerinizle Söylemek';
	@override String get helpFullExample => 'Tam bir mesaj:';
	@override String get helpExample => 'Karşı tarafın çağrısı, raporu ve sizin “QSL?” kaydınız';
	@override String get playOnRadio => 'Telsizde Oynat';
	@override String get templateHelpCall => 'Onların çağrısı';
	@override String get templateHelpReport => 'Onlara verdiğiniz rapor';
	@override String get templateHelpMessage => 'Mesaj 2\'nin kaydı, kaydedildiği gibi oynatılır';
	@override String get voiced => 'Kendi sözcüklerinizle söylenir';
	@override String willSay({required Object words}) => 'Söylenecek: ${words}';
	@override String willSayMissing({required Object words}) => 'Henüz kaydedilmedi: ${words}';
	@override String get previewNoOperation => 'Ne söyleyeceğini görmek için bir operasyon açın.';
	@override String get wordsDescription => 'Çağrılar, sayılar ve daha fazlası için kendi sesinizi kullanın.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$tr extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sözcük Kayıtları';
	@override String get callField => 'Operatör için sözcükler';
	@override String get intro => 'Her sözcüğü veya sayıyı, bir çağrı işaretinde söylediğiniz gibi hızlıca art arda üç kez kaydedin. Daha uzun ifadeler yalnızca bir kez kaydedilir. En fazla beşe kadar ek okuma kaydedebilirsiniz; mesajlar bunları karıştırır, böylece hiçbir zaman iki kez aynı duyulmaz.';
	@override String get recordAnother => 'Bir Tane Daha Kaydet';
	@override String reading({required Object n}) => 'Kayıt ${n}';
	@override String takeOpening({required Object n}) => 'İlk tekrar ${n}';
	@override String takeMiddle({required Object n}) => 'Orta tekrar ${n}';
	@override String takeClosing({required Object n}) => 'Son tekrar ${n}';
	@override String get deleteReading => 'Kaydı sil';
	@override String deleteReadingTitle({required Object word}) => '“${word}” sözcüğünün bu kaydı silinsin mi?';
	@override String get recordAll => 'Tümünü Kaydet';
	@override String get deleteAll => 'Tümünü Sil';
	@override String deleteAllTitle({required Object call}) => '${call} için tüm kayıtlar silinsin mi?';
	@override String get recordAllIntro => 'Her birini havada söylediğiniz gibi okuyun, sonra durun. Söylediğiniz her sözcük ayrı ayrı geri oynatılır: kabul edip sonrakine geçin ya da yeniden kaydedin.';
	@override String recordAllSet({required Object n, required Object total, required Object missing}) => 'Set ${n}: ${total} kayıttan ${missing} tanesi daha kaydedilecek';
	@override String get recordAllDone => 'Her sözcüğün her tekrarından beşi de kaydedildi.';
	@override String get reRecord => 'Yeniden kaydet (Backspace)';
	@override String get acceptNext => 'Sonraki (Boşluk)';
	@override String get recordSpace => 'Kaydet (Boşluk)';
	@override String get stopSpace => 'Durdur (Boşluk)';
	@override String get skip => 'Atla';
	@override String get splitWordCount => 'İçindeki her sözcük bulunamadı. Biraz daha net bir şekilde tekrar okuyun.';
	@override String recordingOne({required Object word}) => '“${word} ${word} ${word}” deyin, sonra Durdur\'a basın.';
	@override String recordingOnce({required Object words}) => '“${words}” deyin, sonra Durdur\'a basın.';
	@override String get notRecorded => 'Kaydedilmedi';
	@override String get addPhrase => 'İfade Ekle';
	@override String get phraseField => 'İfade, bir mesajda yazdığınız gibi';
	@override String get deletePhrase => 'İfadeyi sil';
	@override String get tryField => 'Söylemeyi dene';
	@override String get pauseLetters => 'Harfler arası duraklama';
	@override String get pauseWords => 'Sözcükler arası duraklama';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Hız';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Gelişmiş Ayarlar';
	@override String get splitSilent => 'Kayıtta hiçbir şey duyulmadı.';
	@override String get splitNotThreeTakes => 'Üç tekrar bulunamadı. Sözcüğü art arda üç kez söyleyip tekrar deneyin.';
	@override String get splitLineCount => 'Okumada her sözcük bulunamadı. Her birini, sözcükler arasında bir nefes alarak üç kez okuyun.';
	@override String get splitLinesTooClose => 'Sözcükler birbirinden ayırt edilemedi. Sözcükler arasında daha uzun bir nefes bırakın.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$tr extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotlarda Sıfır Vuruştan Kaçın';
	@override String get descriptionOn => 'Bağlı bir telsiz varken CW spotunun birkaç Hz yanına ayarlanıyor; böylece ona cevap veren herkes aynı notadan çağırmıyor.';
	@override String get descriptionOff => 'Tam olarak spotlanan frekansa ayarlanıyor.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$tr extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sıfır Vuruş: Kaçınma aralığı';
	@override String get description => 'Spotlanan frekansın her iki yanında ne kadar uzağa ayarlanacağı. Kayma hiçbir zaman sıfıra yakın olmaz — o yine sıfır vuruş olurdu.';
}

// Path: settings.map.style
class _Translations$settings$map$style$tr extends Translations$settings$map$style$en {
	_Translations$settings$map$style$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Harita Stili';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$tr extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Çağrı İşaretlerini Göster';
	@override String get description => 'Her temas, bandının renginde, çağrı işaretini taşıyan bir etiket olarak gösterilir';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$tr extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Grayline\'ı Göster';
	@override String get description => 'Dünya\'nın gece tarafını gölgeler, alacakaranlığı geçişli olarak gösterir';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$tr extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Harita Hareketleri';
	@override String get zoomLine => 'Mevcut QSO çizgisine yakınlaştır';
	@override String get zoomLocation => 'Mevcut QSO konumuna yakınlaştır';
	@override String get centerLine => 'Mevcut QSO çizgisini ortala';
	@override String get centerLocation => 'Mevcut QSO konumunu ortala';
	@override String get none => 'Harita görünümünü değiştirme';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$tr extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Harita Çerçeveleme';
	@override String get allQsos => 'Tüm QSO\'ları gösterecek şekilde çerçevele';
	@override String get country => 'Ülkemize sığacak şekilde çerçevele';
	@override String get continent => 'Kıtamıza sığacak şekilde çerçevele';
	@override String get world => 'Tüm dünyayı çerçevele';
	@override String get none => 'Harita görünümünü değiştirme';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$tr extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Otomatik';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$tr extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Uygulama kullanım verilerini paylaş';
	@override String get descriptionOn => 'Uygulamayı geliştirmemize yardımcı olmak için kullanım, yapılandırma, çökme ve performans verileri paylaşılıyor';
	@override String get descriptionOff => 'Uygulama kullanım verileri gizli tutuluyor.\nHam2K ekibi çökme ya da diğer sorunları tespit edemez.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$tr extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operasyon verilerini paylaş';
	@override String get descriptionOn => 'Bazı operasyon verileri herkese açık olarak ve diğer kullanıcılarla paylaşılıyor';
	@override String get descriptionOff => 'Operasyon verileri gizli tutuluyor';
}

// Path: settings.station.models
class _Translations$settings$station$models$tr extends Translations$settings$station$models$en {
	_Translations$settings$station$models$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Genel';
	@override String get icomGeneric => 'Icom - Genel';
	@override String get kenwoodGeneric => 'Kenwood - Genel';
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
	@override String get elecraftGeneric => 'Elecraft - Genel';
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
	@override String get rigctld => 'rigctld ile kontrol edilen telsiz';
	@override String get rigctldNodeName => 'Telsizim (rigctld ile)';
	@override String get flrig => 'flrig ile kontrol edilen telsiz';
	@override String get flrigNodeName => 'Telsizim (flrig ile)';
	@override String get hrd => 'Ham Radio Deluxe® ile kontrol edilen telsiz';
	@override String get hrdNodeName => 'Telsizim (HRD ile)';
	@override String get n3fjp => 'N3FJP ile kontrol edilen telsiz';
	@override String get n3fjpNodeName => 'Telsizim (N3FJP ile)';
	@override String get commander => 'DXLab Commander ile kontrol edilen telsiz';
	@override String get commanderNodeName => 'Telsizim (Commander ile)';
	@override String get antenna => 'Anten';
	@override String get key => 'CW Maniplesi';
	@override String get midiController => 'MIDI Kontrolcüsü';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS Alıcısı';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Simüle Telsiz';
	@override String get placeholderRadioNodeName => 'Simüle Telsiz';
	@override String get simulatedRotator => 'Simüle Rotor';
	@override String get simulatedSwitch => 'Simüle Anten Switch\'i';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Koaksiyel Switch';
	@override String get gs232a => 'Yaesu GS-232A Rotor Arayüzü';
	@override String get pstRotator => 'PstRotator (UDP Kontrolü)';
	@override String get buddihex => 'BuddiHex Direk Rotoru (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everyware sunucusu';
	@override String get everywareRotor => 'Green Heron Everyware rotoru';
	@override String get everywareSwitch => 'Green Heron Everyware switch\'i';
	@override String get everywareDirectional => 'Green Heron Everyware yönlü switch\'i';
	@override String get otrsp => 'SO2R Switch\'i (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (herhangi bir alıcı)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$tr extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get network => 'Ağ/WiFi';
	@override String get networkListen => 'Ağ/WiFi (Gelen)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Güvenli Ağ/WiFi';
	@override String get usbSerial => 'USB Seri';
	@override String get wifi => 'Ağ/WiFi';
	@override String get bluetoothSerial => 'Bluetooth Seri';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'TCP Üzerinden Seri';
	@override String get placeholder => 'Yer Tutucu';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Everyware sunucusu üzerinden';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$tr extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Windows Konum Hizmetleri';
	@override String get macos => 'macOS Konum Hizmetleri';
	@override String get linux => 'Linux Konum Hizmetleri';
	@override String get browser => 'Tarayıcı Konumu';
	@override String get device => 'Cihaz Konumu';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$tr extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipol';
	@override String get vertical => 'Dikey';
	@override String get yagiBeam => 'Yagi / Beam';
	@override String get loop => 'Loop';
	@override String get longWire => 'Uzun Tel / EFHW';
	@override String get otherType => 'Diğer';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$tr extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Düz Maniple';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (mekanik yarı otomatik)';
	@override String get fullyAutomatic => 'Tam otomatik keyer';
	@override String get singlePaddle => 'Tek Kollu Paddle';
	@override String get dualPaddle => 'Çift Kollu Paddle';
	@override String get computerDriven => 'Bilgisayar Kontrollü';
	@override String get otherType => 'Diğer';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$tr extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get name => 'Ad';
	@override String get device => 'Cihaz';
	@override String get deviceNone => 'Bir cihaz seçin';
	@override String deviceMissing({required Object name}) => '${name} (bağlı değil)';
	@override String get statusConnected => 'Bağlı';
	@override String get statusWaiting => 'Bağlı değil — takın veya açın';
	@override String get statusNoDevice => 'Bu kontrolcünün hangi cihaz olduğunu seçin';
	@override String get statusUnavailable => 'MIDI bu cihazda kullanılamıyor';
	@override String statusFailed({required Object message}) => 'Açılamadı: ${message}';
	@override String get lastMessage => 'Son mesaj';
	@override String get lastNone => 'Ne gönderdiğini görmek için bir kontrolü hareket ettirin';
	@override String get notMapped => 'atanmamış';
	@override String shortcut({required Object command}) => '${command} kısayolu';
	@override String get sectionRadioA => 'Telsiz A';
	@override String get sectionRadioB => 'Telsiz B';
	@override String get radioBNeedsSo2r => 'Telsiz B kontrolleri yalnızca SO2R açıkken çalışır.';
	@override String get sectionKeying => 'Mesajlar';
	@override String get learn => 'Öğren';
	@override String get learning => 'Bir kontrolü hareket ettirin…';
	@override String get clear => 'Temizle';
	@override String get unmapped => '—';
	@override String get needsButton => 'Bir buton veya pad gerekli — başka birini deneyin';
	@override String get needsEncoder => 'CC gönderen bir döner düğme gerekli — başka birini deneyin';
	@override String get needsFader => 'Bir döner düğme veya sürgü gerekli — başka birini deneyin';
	@override String get coding => 'Kodlama';
	@override late final _Translations$settings$station$midi$codings$tr codings = _Translations$settings$station$midi$codings$tr._(_root);
	@override String get step => 'Adım';
	@override String get stepCw => 'CW adımı';
	@override String get pttHold => 'Basılı Tut';
	@override String get pttToggle => 'Aç/Kapat';
	@override String get pttMode => 'PTT modu';
	@override String settingsFor({required Object target}) => '${target} ayarları';
	@override late final _Translations$settings$station$midi$control$tr control = _Translations$settings$station$midi$control$tr._(_root);
	@override late final _Translations$settings$station$midi$targets$tr targets = _Translations$settings$station$midi$targets$tr._(_root);
	@override late final _Translations$settings$station$midi$ignored$tr ignored = _Translations$settings$station$midi$ignored$tr._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$tr extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Amplifikatör alarmı';
	@override String get noAntenna => 'Anten seçilmedi';
	@override String get antennaSwr => 'Yüksek anten SWR\'si';
	@override String get noBand => 'Geçerli bant yok';
	@override String get powerLimit => 'Güç sınırı aşıldı';
	@override String get overheating => 'Aşırı ısınma';
	@override String get tunerUnavailable => 'Tuner mevcut değil';
	@override String get tuningWithoutPower => 'Güç olmadan tune ediliyor';
	@override String get tunerBypassed => 'Tuner bypass edildi';
	@override String get heldByRemote => 'Uzaktan açık tutuluyor';
	@override String get combinerOverheating => 'Birleştirici aşırı ısınıyor';
	@override String get combinerFault => 'Birleştirici arızası';
	@override String get generic => 'Uyarı';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$tr extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR sınırın üzerinde';
	@override String get protection => 'Koruma devreye girdi';
	@override String get overdrive => 'Giriş aşırı sürüldü';
	@override String get overheating => 'Aşırı ısınma';
	@override String get combinerFault => 'Birleştirici arızası';
	@override String get generic => 'Devreye girdi';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$tr extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Bilinmiyor';
	@override String get sunny => 'Güneşli';
	@override String get clear => 'Açık';
	@override String get mainlySunny => 'Çoğunlukla Güneşli';
	@override String get mainlyClear => 'Çoğunlukla Açık';
	@override String get partlyCloudy => 'Parçalı Bulutlu';
	@override String get cloudy => 'Bulutlu';
	@override String get foggy => 'Sisli';
	@override String get rimeFog => 'Kırağılı Sis';
	@override String get lightDrizzle => 'Hafif Çisenti';
	@override String get drizzle => 'Çisenti';
	@override String get heavyDrizzle => 'Yoğun Çisenti';
	@override String get lightFreezingDrizzle => 'Hafif Donan Çisenti';
	@override String get freezingDrizzle => 'Donan Çisenti';
	@override String get lightRain => 'Hafif Yağmur';
	@override String get rain => 'Yağmur';
	@override String get heavyRain => 'Şiddetli Yağmur';
	@override String get lightFreezingRain => 'Hafif Donan Yağmur';
	@override String get freezingRain => 'Donan Yağmur';
	@override String get lightSnow => 'Hafif Kar';
	@override String get snow => 'Kar';
	@override String get heavySnow => 'Yoğun Kar';
	@override String get snowGrains => 'Kar Taneleri';
	@override String get lightShowers => 'Hafif Sağanak';
	@override String get showers => 'Sağanak';
	@override String get heavyShowers => 'Şiddetli Sağanak';
	@override String get lightSnowShowers => 'Hafif Kar Sağanağı';
	@override String get snowShowers => 'Kar Sağanağı';
	@override String get thunderstorm => 'Gök Gürültülü Fırtına';
	@override String get lightThunderstormsWithHail => 'Hafif Dolulu Fırtına';
	@override String get thunderstormWithHail => 'Dolulu Fırtına';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$tr extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Hayır';
	@override String get toggle => 'Aç/Kapat';
	@override String get hold => 'Basılı Tut';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$tr extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Klavye telsizi anahtarlamaz.';
	@override String get toggle => 'Telefon modlarında PTT tuşu telsizi anahtarlar, tekrar basıldığında bırakır. Bir dakika sonra kendiliğinden bırakır.';
	@override String get hold => 'Telefon modlarında telsiz, PTT tuşu basılı tutulduğu sürece en fazla bir dakika gönderme yapar.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$tr extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Göreli (otomatik)';
	@override String get twos => 'Göreli (ikiye tümleyen)';
	@override String get offset64 => 'Göreli (64 ofset)';
	@override String get sign => 'Göreli (işaret biti)';
	@override String get absolute => 'Mutlak düğme';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$tr extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · kanal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · kanal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · kanal ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$tr extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Kaba';
	@override String get vfoFine => 'VFO İnce';
	@override String get ptt => 'PTT';
	@override String get power => 'Güç';
	@override String get wpm => 'Keyer Hızı';
	@override String get bandUp => 'Bant Yukarı';
	@override String get bandDown => 'Bant Aşağı';
	@override String get modeNext => 'Sonraki Mod';
	@override String get passbandLow => 'Geçiş Bandı Alt Kenarı';
	@override String get passbandHigh => 'Geçiş Bandı Üst Kenarı';
	@override String get afGain => 'AF Kazancı';
	@override String get rfGain => 'RF Kazancı';
	@override String get mute => 'Sessiz';
	@override String message({required Object n}) => 'Mesaj ${n}';
	@override String get stop => 'Gönderimi Durdur';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$tr extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$tr._(TranslationsTr root) : this._root = root, super.internal(root);

	final TranslationsTr _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'telsiz yok';
	@override String get so2rOff => 'SO2R kapalı';
	@override String get dataMode => 'Dijital modda değil';
	@override String get noPtt => 'bu telsizde uygulamanın basabileceği bir PTT yok';
	@override String get notPhone => 'PTT\'ye yalnızca Telefon modlarında basılır';
	@override String get keyedElsewhere => 'PTT\'ye zaten başka yerden basılmış — dokunulmadı';
	@override String get unsupported => 'telsiz bunu bildirmiyor';
	@override String get noMovement => 'hareket yok';
	@override String get muteNeedsAf => 'bu telsiz sesi AF kazancıyla kısar — önce AF Kazancı kontrolünü bir kez hareket ettirin';
}

/// The flat map containing all translations for locale <tr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsTr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Kaydet',
			'common.ok' => 'Tamam',
			'common.cancel' => 'İptal',
			'common.delete' => 'Sil',
			'common.create' => 'Oluştur',
			'common.error' => 'Hata',
			'common.close' => 'Kapat',
			'common.done' => 'Tamamlandı',
			'common.revert' => 'Geri Al',
			'common.callsign' => 'Çağrı İşareti',
			'common.clear' => 'Temizle',
			'common.dismiss' => 'Kapat',
			'common.copyDetails' => 'Ayrıntıları kopyala',
			'common.expand' => 'Genişlet',
			'common.collapse' => 'Daralt',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} ve ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Ham2K Power Logger\'a hoş geldiniz!',
			'onboarding.welcomeBody' => 'İhtiyaçlarınıza daha iyi uyum sağlayabilmemiz için birkaç sorumuz var.',
			'onboarding.skip' => 'Atla',
			'onboarding.kContinue' => 'Devam',
			'onboarding.back' => 'Geri',
			'onboarding.next' => 'İleri',
			'onboarding.done' => 'Tamamlandı',
			'onboarding.callsignTitle' => 'Çağrı işaretiniz nedir?',
			'onboarding.callsignBody' => 'Bu uygulamadan yararlanabilmek için bir Amatör Telsiz Operatörü Lisansına ihtiyacınız var',
			'onboarding.callsignLabel' => 'Operatörün Çağrı İşareti',
			'onboarding.alreadyHaveAccount' => 'Zaten bir hesabınız var mı?',
			'onboarding.foundSiblingTitle' => 'Mevcut bir hesap bağlansın mı?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Bu cihazda ${app} bulduk. Bu uygulamayı aynı hesaba bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.',
			'onboarding.foundPoloBody' => 'Bu cihazda Ham2K Portable Logger\'ın eski bir sürümünü bulduk. Bu uygulamayı aynı hesaba bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.',
			'onboarding.foundSiblingsBody' => 'Bu cihazda başka Ham2K uygulamaları bulduk. Bu uygulamayı onların hesaplarından birine bağlayın, çağrı işaretiniz ve loglarınız buraya gelsin.',
			'onboarding.linkWithApp' => ({required Object app}) => '${app} ile bağla',
			'onboarding.linkWithPolo' => 'Eski sürümdeki hesapla bağla',
			'onboarding.setUpFresh' => 'Sıfırdan kur',
			'onboarding.activitiesTitle' => 'Favori Aktiviteler',
			'onboarding.activitiesBody' => 'Bu popüler aktivasyon programlarından herhangi biriyle ilgileniyor musunuz?',
			'onboarding.activitiesFooter' => '(Ayarlar\'da daha fazla seçenek bulabilirsiniz)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Bulut Senkronizasyonu',
			'onboarding.syncBody' => 'Ham2K Log Filer, loglarınızın bir yedeğini bulutta tutar ve onları Ham2K uygulamalarını kullandığınız tüm cihazlar arasında senkronize eder.',
			'onboarding.syncPricing' => 'Ücretsiz! Ama ücretli bir abonelik daha hızlı çalışmasını sağlar.',
			'onboarding.syncLabel' => 'Bulut Senkronizasyonunu Etkinleştir',
			'onboarding.syncOffWarning' => 'UYARI: bu, örneğin cihazınız çökerse veya kaybolursa operasyon verilerinizi kaybetme olasılığınızı artırır.',
			'onboarding.notNow' => 'Şimdi değil',
			'onboarding.consentTitle' => 'Veri & Gizlilik',
			'onboarding.consentUsageBody' => 'Uygulamayı daha iyi hale getirmemize yardımcı olmak için performans, çökme ve uygulama kullanım verilerini toplamak istiyoruz.',
			'onboarding.consentUsageLabel' => 'Uygulama kullanım verilerini paylaş',
			'onboarding.consentOperationBody' => 'Bazı özellikler operasyon verilerinizin diğer kullanıcılarla paylaşılmasını gerektirebilir. Dilediğiniz zaman bundan vazgeçebilirsiniz.',
			'onboarding.consentOperationLabel' => 'Operasyon Verilerini Paylaş',
			'onboarding.finishingSetupTitle' => 'Kurulum tamamlanıyor…',
			'onboarding.finishingSetup' => 'Referans verileri indiriliyor…',
			'startScreen.credits' => 'KI2D ve arkadaşlar tarafından',
			'testerOverlay.tape' => 'DİKKAT: YAPIM AŞAMASINDA',
			'testerOverlay.warningTitle' => 'Bu uygulama hâlâ geliştiriliyor',
			'testerOverlay.warningBody' => 'Çoğu özelliğin yüzeyi engebeli ve her yerde takılıp düşme tehlikesi var. Lütfen güncellemeleri düzenli olarak kontrol edin.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Build ${build} ile gelen yenilikler',
			'testerOverlay.thanks' => 'Bu uygulamayı geliştirmemize yardım etmek uğruna logunuzu riske attığınız için teşekkür ederiz!',
			'extensionsPanel.categoryActivity' => 'Aktiviteler',
			'extensionsPanel.categoryAward' => 'Ödüller',
			'extensionsPanel.categoryContest' => 'Yarışmalar',
			'extensionsPanel.categoryLookup' => 'Çağrı İşareti Sorguları',
			'extensionsPanel.categorySpots' => 'Spot Kaynakları',
			'extensionsPanel.categoryDashboard' => 'Gösterge Panelleri',
			'extensionsPanel.categoryIntegration' => 'Entegrasyonlar',
			'extensionsPanel.categoryOther' => 'Diğer Uzantılar',
			'extensionsPanel.searchHint' => 'Uzantılarda ara',
			'extensionsPanel.applying' => 'Uzantı değişiklikleri uygulanıyor, bu biraz zaman alabilir…',
			'extensionsPanel.noMatches' => 'Aramanızla eşleşen uzantı yok',
			'extensionsPanel.installFromFile' => 'Dosyadan yükle…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Sürüm ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Ekran görüntüsü ${n} / ${count}',
			'extensionsPanel.aboutSection' => 'Bu uzantı hakkında',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Önceki ekran görüntüsü',
			'extensionsPanel.nextScreenshot' => 'Sonraki ekran görüntüsü',
			'extensionsPanel.screenshotUnavailable' => 'Ekran görüntüsü yok',
			'extensionsPanel.canReach' => 'Bu uzantı şunlara erişebilir',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, canlı bir bağlantı üzerinden',
			'extensionsPanel.canHoldLocalConnection' => 'Yerel ağınızdaki cihazlar, canlı bir bağlantı üzerinden',
			'extensionsPanel.canHearProgram' => ({required Object program}) => 'Yerel ağınızdaki ${program}, gönderdiklerini dinlemek için',
			'extensionsPanel.canSendProgram' => ({required Object program}) => 'Yerel ağınızdaki ${program}, ona mesaj göndermek için',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => 'Yerel ağınızdaki ${program}, gönderdiklerini dinlemek ve ona mesaj göndermek için',
			'extensionsPanel.canUseLocation' => 'Konumunuz',
			'extensionsPanel.canReadRadio' => 'Telsiziniz, anten switch\'leriniz ve rotorlarınız, ayarlarını okumak için',
			'extensionsPanel.canControlRadio' => 'Telsiziniz, anten switch\'leriniz ve rotorlarınız, onları kontrol etmek ve gönderim yapmak için — frekans ayarı, güç, CW, ses hafızaları, PTT, antenler ve yönler',
			'extensionsPanel.canCommandRadioRaw' => 'Telsiziniz, ona kendi protokolünde herhangi bir komut göndermek için — gönderim yapanlar veya ayarlarını değiştirenler dahil',
			'extensionsPanel.canReadCluster' => 'DX cluster, sizin adınızla giriş yapılarak, gönderdiklerini okumak için',
			'extensionsPanel.canSpotCluster' => 'DX cluster, sizin adınızla giriş yapılarak, adınıza spot göndermek için',
			'extensionsPanel.canCommandCluster' => 'DX cluster, sizin adınızla giriş yapılarak, adınıza herhangi bir komut göndermek için',
			'extensionsPanel.canSetUserAgent' => 'Sunuculara kendini kendi adıyla tanıtma',
			'extensionsPanel.canChangeSettings' => 'Ayarlarınız, herhangi birini komutlarıyla veya kendi başına değiştirmek için; komutlarıyla geliştirici modunu ve deneyleri de',
			'extensionsPanel.canControlLayouts' => 'Düzenleriniz, aralarında geçiş yapmak, bir paneli öne getirmek ve kendi düzenlerini eklemek için',
			'extensionsPanel.canControlTheme' => 'Uygulamanın renkleri, çalıştığı sürece bir görünümde, düzende veya panelde sizinkilerin yerine kendi renklerini kullanmak için',
			'extensionsPanel.canDownloadAnyUrl' => 'Herhangi bir web adresinden, örneğin sizin verdiğiniz bir adresten, veri dosyaları',
			'extensionsPanel.canChangeDraft' => 'Logladığınız temas, siz yazarken çağrı dahil herhangi bir alanını değiştirmek için',
			'extensionsPanel.canCapture' => 'Yakalanan QSO\'larınız, diğer programların logladığı temasları eklemek ve o programlar gibi değiştirip silmek için; eklenen temaslar onları alan operasyona katılır',
			'extensionsPanel.noCapabilities' => 'Uygulama dışında hiçbir şey istemiyor.',
			'extensionsPanel.sandboxNote' => 'Uzantılar korumalı alanda çalışır: dosyalarınıza erişemez ve burada listelenenler dışında ağa çıkamaz.',
			'extensionsPanel.installAction' => 'Yükle',
			'extensionsPanel.updateAction' => 'Güncelle',
			'extensionsPanel.installFailed' => 'Bu uzantı yüklenemedi',
			'extensionsPanel.uninstallAction' => 'Kaldır',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '${name} kaldırılsın mı?',
			'extensionsPanel.uninstallBody' => 'Bu uzantı ve ayarları kaldırılacak. Loglarınıza dokunulmayacak.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} yüklendi',
			'extensionsPanel.installDownloading' => 'İndiriliyor…',
			'extensionsPanel.installWaiting' => 'Yükleme bekleniyor…',
			'extensionsPanel.installInstalling' => 'Yükleniyor…',
			'extensionsPanel.installAwaitingApproval' => 'Onayınız bekleniyor…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} zaten yükleniyor.',
			'extensionsPanel.updatedTo' => ({required Object version}) => '${version} sürümüne güncellendi',
			'extensionsPanel.installIncomplete' => ({required Object name}) => '${name} yüklemesi tamamlanmadı. Yeniden yüklenmesi gerekebilir.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => '${name} kaldırılamadı',
			'extensionsPanel.installedFrom' => ({required Object source}) => '${source} kaynağından indirildi',
			'extensionsPanel.secretsTitle' => ({required Object name}) => '${name} için kayıtlı giriş bilgileri',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => '${name} uzantısını ${source} kaynağından yüklüyorsunuz, ancak sizdeki sürüm ${installedSource} kaynağından geldi. O sürüm için kaydettiğiniz giriş bilgilerine ve şifrelere erişmesine izin vermek istiyor musunuz?',
			'extensionsPanel.secretsAllow' => 'İzin Ver',
			'extensionsPanel.secretsRemove' => 'Bunları kaldır',
			'extensionsPanel.sourceHam2k' => 'Ham2K kataloğu',
			'extensionsPanel.sourceFile' => 'bir dosya',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => '${name} için kayıtlı giriş bilgilerinin tümü kaldırılamadı, bu yüzden yüklenmedi. Sizdeki sürüm değişmedi.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Kayıtlı giriş bilgilerinin tümü ${name} uzantısına kopyalanamadı, bu yüzden yüklenmedi. Yerini alacağı uzantı değişmedi.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Yüklü ${name} uzantısının nereden geldiği anlaşılamadı, bu yüzden güncellenmedi.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source}, bu uzantı için ${status} döndürdü.',
			'extensionsPanel.downloadTooLarge' => 'Bu indirme bir uzantı olamayacak kadar büyük.',
			'extensionsPanel.downloadNotSecure' => 'Bu indirme güvenli olmayan bir adrese yönlendirildi.',
			'extensionsPanel.catalogLoading' => 'Katalog yükleniyor…',
			'extensionsPanel.catalogUnreachable' => 'Kataloğa ulaşılamıyor',
			'extensionsPanel.builtIn' => 'Dahili',
			'extensionsPanel.updateAvailableBadge' => 'Güncelleme mevcut',
			'extensionsPanel.updatesAvailableTitle' => 'Uzantı güncellemeleri',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => '${name} için bir güncelleme mevcut.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} ve ${count} uzantı daha güncellenmeli.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} güncellenmeli.',
			'extensionsPanel.pendingUpdatesSection' => 'Bekleyen Güncellemeler',
			'extensionsPanel.updateAllAction' => 'Tümünü güncelle',
			'extensionsPanel.updatesUnderWay' => 'Bu güncellemeler zaten sürüyor.',
			'extensionsPanel.updatesNothingLeft' => 'Uzantılarınız güncel.',
			'extensionsPanel.updatesNoticeAction' => 'Daha fazla bilgi',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} uzantı güncellensin mi?', other: '${count} uzantı güncellensin mi?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Uzantılarınız hazır',
			'extensionsPanel.upgradeDoneBody' => 'Artık Ham2K uzantı kataloğundan geliyorlar, böylece uygulamanın yeni bir sürümünü beklemeden güncellenebilirler.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Yükseltilmedi: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Çalıştırılamadı: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Hâlâ yüklüler ve Ayarlar › Uzantılar bölümünde işaretliler — orada güncellemek onları geri getirir.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Katalogda bunların doğrudan bir karşılığı yok; kullandıklarınızı kapsayan uzantılar için oraya bakın.',
			'extensionsPanel.retiredQp' => 'QSO Partileri',
			'extensionsPanel.retiredStateparks' => 'Eyalet Parkları Etkinlikleri',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => 'Uzantılarınızdan ${count} tanesi henüz gelmedi. Uzantı kataloğuna bir sonraki erişimde indirilecekler.',
			'extensionsPanel.runtimeDeadBody' => 'Uzantılarınız başlatılamadı. Uygulamayı yeniden başlatmak onları geri getirmeli.',
			'extensionsPanel.refusedTitle' => 'Bazı uzantılar çalıştırılamadı',
			'extensionsPanel.upgradeBusyTitle' => 'Kurulum sürüyor',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Uzantılarınız çalışmıyor',
			'extensionsPanel.restoreTitle' => 'Bazı uzantılarınız eksik',
			'extensionsPanel.restoreBody' => 'Yüklediğiniz bu uzantılar bu cihazda yok. Onları Ham2K uzantı kataloğundan yeniden indirebiliriz:',
			'extensionsPanel.restoreFromFile' => 'Bir dosyadan yüklendi. Bunları dosyalarından yeniden yükleyin ya da unutun:',
			'extensionsPanel.restoreOtherCatalog' => 'Farklı bir uzantı kataloğundan yüklendi, bu yüzden burada kullanılamıyor:',
			'extensionsPanel.restoreForget' => 'Unut',
			'extensionsPanel.restoreInstall' => 'Yükle',
			'extensionsPanel.restoreLater' => 'Sonra',
			'extensionsPanel.restoreInstalling' => 'Uzantılarınız yükleniyor…',
			'extensionsPanel.restoreDoneTitle' => 'Uzantılarınız geri geldi',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Yeniden yüklendi: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Bazı uzantılar yüklenemedi',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Yüklenemedi: ${names}. Uygulamayı bir sonraki açışınızda yeniden önereceğiz.',
			'extensionsPanel.restoreBusyBody' => 'Uygulama uzantılarınızı hâlâ kuruyor. Bunları uygulamayı bir sonraki açışınızda yeniden önereceğiz.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Onları yeniden yükledik, ancak uzantılarınız başlatılamadı. Uygulamayı yeniden başlatmak onları geri getirmeli.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} geri çekildi',
			'extensionsPanel.revokedBody' => 'Katalog bu sürümü geri çekti, bu yüzden devre dışı bırakıldı.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} devre dışı bırakıldı',
			'extensionsPanel.forceDisabledBody' => 'Ham2K bu uzantıyı şimdilik devre dışı bıraktı.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} başka bir uzantıyla değiştirildi',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => 'Yerini ${replacement} aldı. Uzantılar bölümünden geçiş yapabilirsiniz.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Yerini ${name} aldı',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Yerini zaten sahip olduğunuz ${name} aldı',
			'extensionsPanel.replaceAction' => 'Değiştir',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Ayarları, zaten sahip olduğunuz ${replacement} uzantısına taşınır. Loglarınıza dokunulmayacak.',
			'extensionsPanel.downloadHashMismatch' => 'Bu indirme, kataloğun tanımladığı uzantı değil.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object key, required Object version}) => 'Katalogda ${key} için ${version} sürümü yok.',
			'extensionsPanel.catalogLinkUnknown' => 'Bu katalog bağlantısı bir uzantı sürümü belirtmiyor.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Katalogda o kanalda ${key} için bir sürüm yok.',
			'extensionsPanel.installFromLink' => 'Bağlantıdan yükle',
			'extensionsPanel.unstableReleaseWarning' => 'Bu, yayıncısının henüz bitmiş saymadığı kararsız bir sürüm. Hatalı davranabilir ve kararsız güncellemeler almaya devam eder.',
			'extensionsPanel.assistantWarning' => 'Bu bir asistan: çalışırken yaptığınız her şeyi izler ve siz istemeden buna göre harekete geçer. Asistanlar uygulamanın ayarlarına doğrudan erişir, düzenlerinizi kontrol edebilir ve bir operasyon sırasında sözünüzü kesebilir. Yalnızca gerçekten güvendiğiniz bir kaynaktan yükleyin.',
			'extensionsPanel.bleedingReleaseWarning' => 'Bu deneysel bir sürüm: bozulabilecek veya ayarlarını kaybedebilecek, geliştirme aşamasındaki bir çalışma. Deneysel güncellemeler almaya devam eder.',
			'extensionsPanel.channelUnstable' => 'Kararsız',
			'extensionsPanel.channelBleeding' => 'Deneysel',
			'extensionsPanel.followsUnstable' => 'Kararsız ve kararlı sürümleri alır',
			'extensionsPanel.followsBleeding' => 'Deneysel, kararsız ve kararlı sürümleri alır',
			'extensionsPanel.followStableAction' => 'Yalnızca kararlı sürümleri takip et',
			'extensionsPanel.revokedBadge' => 'Geri çekildi',
			'extensionsPanel.forceDisabledBadge' => 'Ham2K tarafından devre dışı',
			'extensionsPanel.refusedBadge' => 'Yüklenemedi',
			'extensionsPanel.downloadNotHttps' => 'Bu indirme güvenli bir bağlantı üzerinden yapılmıyor.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Bu uzantı için ${source} kaynağına ulaşılamadı.',
			'extensionsPanel.detailsAction' => 'Ayrıntılar',
			'extensionsPanel.installedFromFile' => 'Bir dosyadan yüklendi',
			'extensionsPanel.detailsWhatItDoes' => 'Şunlar için destek sağlar',
			'extensionsPanel.installedPreloaded' => 'Önceden yüklü',
			'extensionsPanel.hookAccount' => 'Hesap girişi',
			'extensionsPanel.hookCallNotes' => 'Çağrı işareti notları',
			'extensionsPanel.hookDataFile' => 'Çevrimdışı veri',
			'extensionsPanel.hookExport' => 'Dışa aktarma',
			'extensionsPanel.hookLookup' => 'Çağrı işareti sorguları',
			'extensionsPanel.hookScoring' => 'Puanlama',
			'extensionsPanel.hookSpots' => 'Spotlar',
			'extensionsPanel.hookHunting' => ({required Object program}) => '${program} avlama',
			'extensionsPanel.hookActivating' => ({required Object program}) => '${program} aktivasyonu',
			'extensionsPanel.suggestedSection' => 'Önerilen',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Daha fazlası mevcut (${count})',
			'home.newOperation' => 'Yeni operasyon',
			'home.stationCallsign' => 'İstasyon çağrı işareti',
			'home.titleOptional' => 'Başlık (isteğe bağlı)',
			'home.emptyList' => 'Henüz operasyon yok. Loglamaya başlamak için bir tane oluşturun.',
			'home.quickLookup' => 'Hızlı Sorgu',
			'home.nav.operations' => 'Operasyonlar',
			'home.nav.chase' => 'Avlama',
			'home.nav.logs' => 'Loglar',
			'home.nav.maps' => 'Haritalar',
			'home.nav.settings' => 'Ayarlar',
			'home.panels.operations' => 'Operasyon Listesi',
			'home.panels.operationsDescription' => 'Operasyonlarınız, en yenisi en üstte.',
			'home.panels.version' => 'Mevcut Sürüm',
			'home.panels.versionDescription' => 'Ham2K logosu, bu uygulamanın adı ve çalıştırdığınız build.',
			'home.toggleNav' => 'Gezinme etiketlerini göster veya gizle',
			'home.logs.title' => 'Loglar',
			'home.logs.titleFor' => 'Loglar:',
			'home.logs.emptyCallsigns' => 'Henüz loglanmış QSO yok',
			'home.logs.emptyQsos' => ({required Object call}) => '${call} için QSO yok',
			'home.logs.mapNoSelection' => 'Haritada görmek için bir QSO seçin',
			'home.logs.searchHint' => 'Çağrı işareti veya ad ara',
			'home.logs.noSearchMatches' => 'Aramanızla eşleşen QSO yok',
			'home.logs.readFailed' => 'Bu log okunamadı',
			'home.logs.refreshFailed' => 'Bu log yenilenemedi, bu yüzden en son okunduğu hâliyle gösteriliyor',
			'home.logs.exportStale' => 'Bu log yenilenemedi, dışa aktarma o zamandan beri değişenleri içermez',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bu logdaki ${n} QSO okunamadı', other: 'Bu logdaki ${n} QSO okunamadı', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bu logdaki ${n} QSO okunamadı, dışa aktarma onu dışarıda bırakır', other: 'Bu logdaki ${n} QSO okunamadı, dışa aktarma onları dışarıda bırakır', ), 
			'home.logs.unreadable.details' => 'Ayrıntılar…',
			'home.logs.unreadable.title' => 'Okunamayan QSO\'lar',
			'home.logs.unreadable.intro' => 'Bu QSO\'lar bu cihazda saklanıyor, ancak verileri hasarlı olduğu için log onları dışarıda bırakıyor. Bir destek isteğiyle göndermek için ayrıntıları kopyalayın.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Geçerli JSON değil: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'QSO kaydı değil: veri JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operasyon: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operasyon bu cihazda bulunamadı',
			'home.logs.unreadable.operationLookupFailed' => 'Operasyon sorgulanamadı',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Saklanan veri (${count} karakter)',
			'home.logs.unreadable.copied' => 'Ayrıntılar panoya kopyalandı',
			'home.logs.unreadable.notCopied' => 'Ayrıntılar kopyalanamadı',
			'home.logs.titleAll' => 'Tüm Loglar',
			'home.logs.allCallsigns' => 'Tüm çağrı işaretleri',
			'home.logs.noOperation' => 'Bir operasyona ait değil',
			'home.logs.unsavedTitle' => 'Kaydedilmemiş değişiklikler',
			'home.logs.unsavedBody' => 'Bu QSO\'da kaydetmediğiniz değişiklikler var.',
			'home.logs.pendingDeleteBody' => 'Bu QSO silinmek üzere işaretlendi.',
			'home.logs.editGone' => 'Kaydedilmedi: o QSO artık bu logda değil.',
			'home.logs.discard' => 'At',
			'home.logs.sheet.callsigns' => 'İstasyon Çağrı İşaretleri',
			'home.logs.sheet.groupBy' => 'Gruplama',
			'home.logs.sheet.period' => 'Zaman Aralığı',
			'home.logs.groupBy.none' => 'Gruplanmamış',
			'home.logs.groupBy.date' => 'Tarih',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Bilinmeyen kıta',
			'home.logs.groupBy.unknownEntity' => 'Bilinmeyen varlık',
			'home.logs.groupBy.unknownDate' => 'Tarihsiz',
			'home.logs.period.thisMonth' => 'Bu ay',
			'home.logs.period.last3Months' => 'Son 3 ay',
			'home.logs.period.thisYear' => 'Bu yıl',
			'home.logs.period.lastYear' => 'Geçen yıl',
			'home.logs.period.allTime' => 'Tüm zamanlar',
			'home.logs.period.custom' => 'Özel aralık',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => '${span} içinde',
			'home.logs.periodTitle.custom' => 'Özel Aralık',
			'home.logs.columns.date' => 'Tarih',
			'home.logs.columns.time' => 'Zaman',
			'home.logs.columns.freq' => 'Frekans',
			'home.logs.columns.mode' => 'Mod',
			'home.logs.columns.call' => 'Çağrı',
			'home.logs.columns.name' => 'Ad',
			'home.logs.columns.station' => 'İstasyon',
			'home.logs.columns.band' => 'Bant',
			'home.logs.columns.sent' => 'Gönderildi',
			'home.logs.columns.rcvd' => 'Alındı',
			'home.logs.columns.grid' => 'Grid',
			'home.logs.columns.state' => 'Eyalet',
			'home.logs.columns.country' => 'Ülke',
			'home.logs.columns.refs' => 'Referanslar',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'İçe Aktarmalar',
			'home.logs.imports.adif' => 'ADIF içe aktar…',
			'home.logs.imports.adifDescription' => 'Bir ADIF dosyasındaki temasları loglarınıza ekleyin',
			'home.logs.imports.pullSection' => 'Hizmetlerden Çek',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'En son ${date} tarihinde çekildi',
			'home.logs.imports.neverPulled' => 'Hiç çekilmedi: ilk çekme her şeyi getirir',
			'home.logs.imports.pullEverything' => 'Her şeyi çek',
			'home.logs.imports.pulling' => ({required Object service}) => '${service} hizmetinden çekiliyor…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => '${service} hizmetinden çekilemedi: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Hizmetler şu anda kullanılamıyor',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL kartı',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSO Logu',
			'home.logs.panels.qsosDescription' => 'Seçilen çağrı işaretinin tüm operasyonlardaki QSO\'ları.',
			'home.logs.panels.info' => 'Bilgi',
			'home.logs.panels.infoDescription' => 'Toplam QSO sayısı veya seçilen QSO\'nun çağrı işareti sorgusu.',
			'home.logs.panels.map' => 'Harita',
			'home.logs.panels.mapDescription' => 'Seçilen QSO\'nun konumu.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Çağrı işareti: ${calls}', other: 'Çağrı işaretleri: ${calls}', ), 
			'home.logs.import.noStationCall' => 'İstasyon Çağrı İşareti Yok',
			'home.logs.import.date' => ({required Object date}) => 'Tarih: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Tarih aralığı: ${range}',
			'home.logs.import.skippedOne' => '1 kayıt okunamadı',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} kayıt okunamadı',
			'home.logs.import.readingTitle' => 'ADIF dosyası okunuyor…',
			'home.logs.import.parsingTitle' => 'Kayıtlar ayrıştırılıyor…',
			'home.logs.import.comparingTitle' => 'Önceki içe aktarmalarla karşılaştırılıyor…',
			'home.logs.import.checkingTitle' => 'Çift kayıtlar kontrol ediliyor…',
			'home.logs.import.importingTitle' => 'QSO\'lar içe aktarılıyor…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi kontrol edildi',
			'home.logs.import.parsingDetail' => ({required Object total, required Object done}) => '${total} Kb\'den ${done} Kb',
			'home.logs.import.comparingDetail' => ({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi karşılaştırıldı',
			'home.logs.import.importingDetail' => ({required Object total, required Object imported}) => '${total} kayıttan ${imported} tanesi içe aktarıldı',
			'home.logs.review.sheet' => 'İnceleme Setleri',
			'home.logs.review.title' => 'İnceleme',
			'home.logs.review.column' => 'Sorun',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'İncelenecek ${n} QSO', other: 'İncelenecek ${n} QSO', ), 
			'home.logs.review.pin' => 'Sonrası için sakla',
			'home.logs.review.unpin' => 'Saklamayı bırak',
			'home.logs.review.dismissAll' => 'Tümünü yok say',
			'home.logs.review.close' => 'Loga dön',
			'home.logs.review.dismiss' => 'Yok say',
			'home.logs.review.restore' => 'Geri getir',
			'home.logs.review.edited' => 'Sonradan düzenlendi',
			'home.logs.review.empty' => 'Burada incelenecek bir şey kalmadı',
			'home.logs.review.gone' => 'Bu inceleme seti artık yok',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'avlıyor',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} ve ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} ve daha fazlası',
			'chase.station.title' => 'Avlama İstasyonu',
			'chase.station.stationLabel' => 'İstasyon: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Konum yok',
			'chase.periodInline.today' => 'bugün',
			'chase.periodInline.thisWeek' => 'bu hafta',
			'chase.periodInline.last14Days' => 'son 14 günde',
			'chase.periodInline.thisMonth' => 'bu ay',
			'chase.periodStats.today' => 'Bugünün istatistikleri',
			'chase.periodStats.thisWeek' => 'Bu haftanın istatistikleri',
			'chase.periodStats.last14Days' => 'Son 14 günün istatistikleri',
			'chase.periodStats.thisMonth' => 'Bu ayın istatistikleri',
			'chase.period.today' => 'Bugün',
			'chase.period.thisWeek' => 'Bu Hafta',
			'chase.period.last14Days' => 'Son 14 Gün',
			'chase.period.thisMonth' => 'Bu Ay',
			'chase.goals.title' => 'Avlama Hedefleri',
			'chase.goals.remove' => ({required Object name}) => '${name} avlamayı bırak',
			'chase.goals.extensionsTitle' => 'Diğer avlama programları',
			'chase.goals.setSetting' => ({required Object label}) => '${label} ayarla',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} bir grid karesi değil',
			'chase.panels.logging' => 'QSO\'lar',
			'chase.panels.loggingDescription' => 'Dönem içinde avlanan QSO\'ların üstünde loglama kontrolleri.',
			'chase.panels.info' => 'Bilgi',
			'chase.panels.infoDescription' => 'Loglanan çağrı işareti veya dönemin istatistikleri.',
			'chase.panels.spots' => 'Spotlar',
			'chase.panels.spotsDescription' => 'Havada spotlanmış, avlanmaya hazır istasyonlar.',
			'chase.panels.map' => 'Harita',
			'chase.panels.mapDescription' => 'Dönemin QSO\'ları ve loglanan istasyon.',
			'chase.claims.checking' => 'QSO\'lar avlama için kontrol ediliyor',
			'chase.claims.rebuilding' => ({required Object program}) => 'Log ${program} için kontrol ediliyor',
			'chase.claims.progress' => ({required Object total, required Object done}) => '${total} QSO\'dan ${done} tanesi',
			'chase.notice.newRef' => ({required Object program}) => 'Yeni ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Muhtemelen yeni ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Yeni ${program} bandı',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Muhtemelen yeni ${program} bandı',
			'chase.notice.newMode' => ({required Object program}) => 'Yeni ${program} modu',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Muhtemelen yeni ${program} modu',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} onaylanmamış',
			'chase.notice.programGuess' => ({required Object notice}) => 'Muhtemelen ${notice}',
			'chase.alerts.title' => 'Uyarılar',
			'chase.alerts.newRef' => 'Yeni referans',
			'chase.alerts.newBand' => 'Yeni bant',
			'chase.alerts.newMode' => 'Yeni mod',
			'chase.alerts.unconfirmed' => 'Onaylanmamış',
			'chase.checklists' => 'Avlama İlerlemesi',
			'chase.imports.importFrom' => ({required Object label}) => '${label} içe aktar',
			'chase.imports.pickTitle' => ({required Object file}) => '${file} dosyasını şu olarak içe aktar',
			'chase.imports.done' => ({required Object file, required Object count, required Object program}) => '${file} dosyasından ${count} ${program} kaydı içe aktarıldı',
			'chase.imports.doneSkipped' => ({required Object file, required Object count, required Object program, required Object skipped}) => '${file} dosyasından ${count} ${program} kaydı içe aktarıldı, okunamayan ${skipped} kayıt atlandı',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} dosyasında ${program} için içe aktarılabilecek bir şey yok',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program}, ${file} dosyasını okuyamadı',
			'chase.imports.unreadable' => ({required Object program, required Object file, required Object skipped}) => '${program}, ${file} dosyasındaki ${skipped} kaydın hiçbirini okuyamadı',
			'chase.imports.noProgram' => ({required Object file}) => 'Hiçbir avlama programı ${file} dosyasını içe aktarmıyor',
			'dialogs.operationDetails' => 'Operasyon detayları',
			'dialogs.activities' => 'Aktiviteler',
			'dialogs.stationCallsign' => 'İstasyon Çağrı İşareti',
			'dialogs.advanced' => 'Gelişmiş',
			'dialogs.operatingPosition' => 'Çalışma Pozisyonu (çok istasyonlu)',
			'dialogs.stationOwnerCall' => 'İstasyon Sahibinin Çağrı İşareti',
			'dialogs.assistance' => 'Yardımlı çalışma',
			'dialogs.assistanceDescription' => 'Spot hizmetlerini ve diğer bilgi kaynaklarını kullan',
			'dialogs.selfSpotting' => 'Kendini spotlama',
			'dialogs.selfSpottingDescription' => 'Kendi frekans bilginizi bildiren özelliklere izin ver',
			'dialogs.disabledByRules' => ({required Object rules}) => '${rules} kurallarına uymak için devre dışı',
			'dialogs.lookupDespiteAssistance.title' => 'Çevrimiçi sorgulansın mı?',
			'dialogs.lookupDespiteAssistance.body' => 'Bu operasyon için yardımlı çalışma devre dışı. Tüm QSO\'ları sorgulamak, bu seferlik QRZ gibi çevrimiçi hizmetleri kullanacak.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Bu operasyon için yardımlı çalışma, ${rules} kurallarına uymak için devre dışı. Tüm QSO\'ları sorgulamak, bu seferlik QRZ gibi çevrimiçi hizmetleri kullanacak.',
			'dialogs.lookupDespiteAssistance.action' => 'Çevrimiçi Sorgula',
			'dialogs.notes' => 'Notlar',
			'dialogs.deleteOperationTitle' => 'Operasyonu Sil',
			'dialogs.purgeTestsTitle' => 'Test Operasyonlarını Temizle',
			'dialogs.purgeTestsBody' => 'Bu işlem, bu Test Operasyonlarını ve QSO\'larını kalıcı olarak siler. Geri alınamaz.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Ayrıca hiçbir operasyona ait olmayan ${count} test teması.', other: 'Ayrıca hiçbir operasyona ait olmayan ${count} test teması.', ), 
			'dialogs.purgeTestsAction' => 'Temizle',
			'dialogs.syncAllTitle' => 'Bu cihazın logu değiştirilsin mi?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL, bu cihazdaki QSO\'ları (${qsos}) yedekleyip temizler, ardından hesabın logunu sunucudan yeniden indirir. Yedek bu cihazın veritabanında kalır.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO henüz senkronize edilmedi — sunucu onu hiç almadı ve GERİ GELMEYECEK.', other: '${n} QSO henüz senkronize edilmedi — sunucu onları hiç almadı ve GERİ GELMEYECEKLER.', ), 
			'dialogs.syncAllAction' => 'Sil ve Yeniden Senkronize Et',
			'dialogs.receivedPurgesTitle' => 'Başka Yerde Kaldırılan Test Operasyonları',
			'dialogs.receivedPurgesBody' => 'Bunlar başka bir cihazda Test Operasyonu olarak silindi. Burada da kaldırılsın mı? Bu işlem onları ve QSO\'larını kalıcı olarak siler ve geri alınamaz.',
			'dialogs.receivedPurgesAction' => 'Kaldır',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Geçersiz çağrı işareti: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Geçersiz çağrı işaretleri: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Şimdiye kadar ${previous} operatörlük yaptı. Yeni temaslar için ${typed} kaydedilecek.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Şimdiye kadar operatör kaydedilmedi. Yeni temaslar için ${typed} kaydedilecek.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Bu operasyonda zaten ${calls} tarafından yapılmış temaslar var. ${typed} yalnızca yeni temaslar için kaydedilecek.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${typed} çağrısını önceden loglanmış temasın operatörü olarak da kaydet', other: '${typed} çağrısını önceden loglanmış ${count} temasın tümünün operatörü olarak da kaydet', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Havada birden fazla istasyon kullanılırken ayrı operatörler desteklenmez',
			'dialogs.callChange.contactsUnreadable' => 'Bu operasyonun temasları okunamadı, bu yüzden burada bir çağrı işaretini değiştirmek onları güncellemeyi önermeyecek',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Önceden loglanmış temaslar güncellenemedi, bu yüzden hiçbir değişiklik yapılmadı: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object planned, required Object written}) => '${planned} temastan ${written} tanesi güncellendi — geri kalanı artık bu operasyonda değil',
			'operation.deletedReadOnly' => 'Bu operasyon silinmiş. Loglamak veya değişiklik yapmak için silmeyi geri alın.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO',
			'operation.tabs.info' => 'BİLGİ',
			'operation.tabs.spots' => 'SPOTLAR',
			'operation.tabs.map' => 'HARİTA',
			'operation.tabs.qsosPlain' => 'QSO\'lar',
			'operation.tabs.clock' => 'Saat',
			'operation.tabs.weather' => 'Hava Durumu',
			'operation.tabs.website' => 'Web Sitesi',
			'operation.tabs.remoteScreen' => 'Uzak Ekran',
			'operation.tabs.solar' => 'Güneş',
			'operation.tabs.radio' => 'Telsiz',
			'operation.tabs.summaries' => 'Operasyon Özetleri',
			'operation.positions.nobodyYet' => 'Bu operasyonu paylaşan başka bir çalışma pozisyonu henüz yok.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Poz: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Başka bir pozisyon',
			'operation.positions.thisDevice' => 'Bizim çalışma pozisyonumuz',
			'operation.positions.nameIn' => ' — ',
			'operation.positions.panelTitle' => 'Pozisyonlar',
			'operation.positions.panelDescription' => 'Bu operasyonu paylaşan her çalışma pozisyonunun şu anda ne logladığı.',
			'operation.deleteOperation' => 'Operasyonu sil',
			'operation.loggingControlsStale' => 'Aktivite alanları güncel olmayabilir — yenilemek için operasyonu yeniden açın',
			'operation.scoringQsos' => 'QSO\'lar puanlanıyor',
			'operation.vfoKeysNoFrequency' => 'Ayar yapılacak frekans yok — bir frekans yazın veya bir telsiz bağlayın',
			'operation.spotKeysNoneUp' => 'Bantta yukarıda başka spot yok',
			'operation.spotKeysNoneDown' => 'Bantta aşağıda başka spot yok',
			'operation.spotKeysNoMultUp' => 'Bantta yukarıda başka yeni çarpan yok',
			'operation.spotKeysNoMultDown' => 'Bantta aşağıda başka yeni çarpan yok',
			'operation.spotKeysWrappedUp' => 'Başa dönülüp bandın altına geçildi',
			'operation.spotKeysWrappedDown' => 'Başa dönülüp bandın üstüne geçildi',
			'operation.generalOperation' => 'Genel Operasyon',
			'operation.lifecycle.paused' => 'Duraklatıldı',
			'operation.lifecycle.pausedFor' => ({required Object time}) => '${time} süreyle duraklatıldı',
			'operation.lifecycle.completed' => 'Operasyon Tamamlandı',
			'operation.lifecycle.start' => 'Başlangıcı işaretle',
			'operation.lifecycle.pause' => 'Duraklat',
			'operation.lifecycle.continueOperation' => 'Devam et',
			'operation.lifecycle.restart' => 'Yeniden başlat',
			'operation.lifecycle.exports' => 'Dışa Aktarımlar',
			'operation.lifecycle.end' => 'Operasyonu bitir',
			'operation.lifecycle.moveFailed' => 'Operasyonun durumu değiştirilemedi',
			'operation.lifecycle.started' => 'Başladı',
			'operation.lifecycle.restarted' => 'Yeniden başladı',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name}, ${time} sonra',
			'operation.lifecycle.finished' => 'Bitti',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object time, required Object qsos}) => '${name}, ${time} içinde ${qsos} ile',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Son dışa aktarım\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Son dışa aktarım tarihi\n${date}',
			'operation.lifecycle.justNow' => 'az önce',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} dakika önce', other: '${count} dakika önce', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} saat önce', other: '${count} saat önce', ), 
			'operation.titleFor' => ({required Object value}) => '${value} için',
			'operation.titleAt' => ({required Object value}) => '${value} konumunda',
			'operation.segmentNow' => ({required Object description}) => 'Şimdi ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'RST alanlarını göster',
			'operation.menu.showStateField' => 'Eyalet alanını göster',
			'operation.menu.showGridField' => 'Grid alanını göster',
			'operation.menu.showOptionalFields' => 'İsteğe bağlı loglama alanlarını göster',
			'operation.menu.includeOurExchange' => 'Kendi değişimimizi loglama alanlarına dahil et',
			'operation.menu.showDeletedQsos' => 'Silinen QSO\'ları göster',
			'operation.menu.showDeletedOps' => 'Silinen operasyonları göster',
			'operation.menu.showQsoNumbers' => 'QSO Numaralarını Göster',
			'operation.menu.lookupAllQsos' => 'Tüm QSO\'ları sorgula',
			'operation.menu.loggingSettingsTitle' => 'Loglama Ayarları',
			'operation.menu.actionsSection' => 'Eylemler',
			'operation.layout.title' => 'Panel Ekle',
			'operation.layout.availableSection' => 'Mevcut paneller',
			'operation.layout.panelSettings' => ({required Object panel}) => '${panel} ayarları',
			'operation.layout.panelSettingsAction' => 'Panel Ayarları',
			'operation.layout.panelImportFile' => 'Dosyadan İçe Aktar…',
			'operation.layout.panelExportFile' => 'Dosyaya Dışa Aktar…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => '${location} konumuna kaydedildi',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Dosya kaydedilemedi: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Bu dosya okunamadı: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} bu dosyayı kabul edemedi',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel}, ${entry} işlemini yapamadı',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} ayarlarını saklayamadı',
			'operation.layout.viewName' => 'Operasyon Görünümü',
			'operation.layout.viewOptions' => 'Görünüm düzeni seçenekleri',
			'operation.layout.viewTitleBuiltIn' => 'Bu görünüm uygulamaya yerleşiktir, adı da öyle',
			'operation.layout.resetOptions' => 'Varsayılanları Geri Yükle',
			'operation.layout.removePane' => 'Kaldır',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '${panel} varsayılanlarına döndürülsün mü?',
			'operation.layout.resetPaneConfirmBody' => 'Başlığı, üst bilgisi ve boyutu varsayılanlara döner. Düzenin geri kalanı olduğu gibi kalır.',
			'operation.layout.resetViewConfirm' => 'Bu görünüm varsayılan düzenine döndürülsün mü?',
			'operation.layout.resetViewConfirmBody' => 'Paneller varsayılan yerleşimine döner; görünümün ve her panelin seçenekleri de varsayılanlara döner.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => '${panel} Düzen Ayarları',
			'operation.layout.paneTitle' => 'Başlık',
			'operation.layout.paneShowHeader' => 'Üst bilgiyi göster',
			'operation.layout.paneShowHeaderTabset' => 'Bu bölme bir grubu paylaştığı sürece her zaman gösterilir — diğerlerine üst bilgiden ulaşılır',
			'operation.layout.paneInherit' => 'Uygulamayla aynı',
			'operation.layout.searchHint' => 'Panellerde ara',
			'operation.layout.noPanelsMatch' => 'Aramanızla eşleşen panel yok.',
			'operation.layout.nothingToAdd' => 'Bu görünümde zaten tüm olası paneller var',
			'operation.layout.addPanel' => ({required Object panel}) => '${panel} ekle',
			'operation.layout.showPreview' => ({required Object panel}) => '${panel} önizlemesi',
			'operation.layout.missingExtension' => ({required Object name}) => '"${name}" uzantısı eksik',
			'operation.layout.missingExtensionEnable' => 'Etkinleştir',
			'operation.layout.missingExtensionInstall' => 'Yükle…',
			'operation.layout.missingExtensionWontRun' => 'Bu sürüm çalışmaz. Ayarlar › Uzantılar bölümünden güncelleyin.',
			'operation.layout.missingExtensionUnavailable' => 'Bu uygulamada mevcut değil',
			'operation.layout.missingExtensionNotInCatalog' => 'Katalogda yok',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Kataloğa ulaşılamadı. Tekrar deneyin',
			'operation.layout.missingExtensionFailed' => 'Bu işe yaramadı. Tekrar deneyin',
			'operation.layout.previewUnavailable' => 'Bu panelin önizleme görüntüsü gösterilemedi.',
			'operation.layout.nestedPaneTitle' => 'Diğer',
			'operation.layout.layouts.defaultName' => 'Varsayılan',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Düzen ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Düzen: ${name}',
			'operation.layout.layouts.menuNew' => 'Yeni…',
			'operation.layout.layouts.menuExport' => 'Dışa Aktar…',
			'operation.layout.layouts.menuImport' => 'İçe Aktar…',
			'operation.layout.layouts.menuTitle' => 'Düzenler',
			'operation.layout.layouts.newTitle' => 'Yeni Düzen',
			'operation.layout.layouts.editTitle' => 'Düzeni Düzenle',
			'operation.layout.layouts.edit' => 'Düzenle',
			'operation.layout.layouts.duplicateCurrent' => 'Geçerli düzeni çoğalt',
			'operation.layout.layouts.startFromDefault' => 'Varsayılan düzenden başla',
			'operation.layout.layouts.nameLabel' => 'Ad',
			'operation.layout.layouts.descriptionLabel' => 'Açıklama',
			'operation.layout.layouts.create' => 'Oluştur',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => '"${name}" düzenindeki değişiklikler kaydedilsin mi?',
			'operation.layout.layouts.leaveEditBody' => 'Bu düzende kaydetmediğiniz değişiklikler var.',
			'operation.layout.layouts.discard' => 'At',
			'operation.layout.layouts.deleteTitle' => 'Bu düzen silinsin mi?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => '"${name}" düzenini silmek istediğinizden emin misiniz?',
			'operation.layout.layouts.exportTitle' => 'Düzeni Dışa Aktar',
			'operation.layout.layouts.exportPick' => 'Dışa aktarılacak paneller',
			'operation.layout.layouts.tabSet' => 'Sekme Grubu',
			'operation.layout.layouts.exportAction' => 'Dışa Aktar',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Düzen ${location} konumuna kaydedildi',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Düzen dışa aktarılamadı: ${error}',
			'operation.layout.layouts.importTitle' => 'Düzeni İçe Aktar',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => '${view} görünümü için yapılmış: yalnızca o görünümde bulunan paneller dışarıda bırakıldı.',
			'operation.layout.layouts.viewHome' => 'Ana Sayfa',
			'operation.layout.layouts.viewOperation' => 'Operasyon',
			'operation.layout.layouts.viewLogs' => 'Loglar',
			'operation.layout.layouts.viewChase' => 'Avlama',
			'operation.layout.layouts.importAsNew' => 'Yeni bir düzen olarak',
			'operation.layout.layouts.importReplace' => 'Bu düzenin yerine',
			'operation.layout.layouts.importAdd' => 'Bu düzene eklenerek',
			'operation.layout.layouts.importAddHint' => 'Paneller sağda yeni bir sütuna gelir.',
			'operation.layout.layouts.importPick' => 'İçe aktarılacak paneller',
			'operation.layout.layouts.importReplaceSettings' => 'Burada zaten kurulu panellerin ayarlarını değiştir',
			'operation.layout.layouts.importAction' => 'İçe Aktar',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} bu uygulamanın okuyabildiği bir düzen değil: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'metin geçerli YAML değil (satır ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'bir Ham2K düzen dosyası değil',
			'operation.layout.layouts.problemNewerVersion' => 'uygulamanın daha yeni bir sürümüyle yazılmış',
			'operation.layout.layouts.problemNoArrangement' => 'hiç yerleşim içermiyor',
			'operation.layout.layouts.problemMalformed' => 'bir kısmı düzen biçimine uymuyor',
			'operation.layout.layouts.problemTooLarge' => 'çok büyük',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Dosya açılamadı: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Düzen içe aktarılamadı: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Düzen kopyalanamadı: ${error}',
			'operation.layout.layouts.importNothing' => 'Hiç panel seçilmedi, bu yüzden hiçbir şey içe aktarılmadı.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Dışarıda bırakıldı: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels} tutuldu: küçük ekran yerleşimi onsuz olamaz.',
			'operation.layout.layouts.notOffered' => 'Bu görünümde mevcut değil',
			'operation.layout.layouts.alreadyPlaced' => 'Zaten bu düzende',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => '${name} gerekir',
			'operation.layout.layouts.listRecoveredTitle' => 'Düzen adları okunamadı',
			'operation.layout.layouts.listRecoveredBody' => 'Bu görünümün düzen listesi okunamadı. Tüm düzenler hâlâ burada, adları yerine numaralandırılmış.',
			'operation.layout.editLayout' => 'Düzeni Düzenle',
			'operation.layout.editingLayout' => 'Düzen Düzenleniyor',
			'operation.layout.editingLayoutShort' => 'Düzenleniyor',
			'operation.layout.revertLayout' => 'Düzen değişikliklerini at',
			'operation.layout.done' => 'Tamamlandı',
			'operation.layout.layoutUnreadableTitle' => 'Düzen okunamadı',
			'operation.layout.layoutUnreadableBody' => 'Kayıtlı düzeniniz okunamadı, bu yüzden yerine varsayılan yerleşim gösteriliyor. Siz saklamayı seçene kadar orijinalinizin üzerine kaydedilmez.',
			'operation.layout.layoutUnreadableAction' => 'Bu düzeni kullan',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} görüntülenemedi',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: ${max} karakterden fazla gönderdi',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: çizimi ${max} öğeden fazla içeriyor',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: çizimi ${max} seviyeden derin iç içe geçiyor',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} görüntülenemedi: çizimi kendi başına bütün değil',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesi ${max} katmandan fazla içeriyor',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesi ${max} kontrolden fazla içeriyor',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: sahnesinin bir kısmı ${max} girdiden fazla içeriyor',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: bir sahne metni ${max} karakterden uzun',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} görüntülenemedi: düzeni ${max} seviyeden derin iç içe geçiyor',
			'operation.layout.panelRenderRetry' => 'Tekrar dene',
			'operation.layout.panelActionFailed' => 'Bu panel eylemi başarısız oldu. Tekrar deneyin.',
			'operation.layout.panels.loggingDescription' => 'Log ve giriş alanları',
			'operation.layout.panels.infoDescription' => 'Çalışılan istasyon hakkında bildiklerimiz',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Otomatik',
			'operation.layout.panels.infoThemeGray' => 'Gri',
			'operation.layout.panels.infoThemeMuted' => 'Soluk',
			'operation.layout.panels.infoThemeContrast' => 'Kontrast',
			'operation.layout.panels.infoThemeTeal' => 'Petrol mavisi',
			'operation.layout.panels.infoChecklistStyle' => 'Kontrol Listesi Stili',
			'operation.layout.panels.infoHighlightPending' => 'Bekleyenleri vurgula',
			'operation.layout.panels.infoHighlightWorked' => 'Çalışılanları vurgula',
			'operation.layout.panels.spotsDescription' => 'DX cluster\'lardan ve aktivite programlarından gelen spotlar',
			'operation.layout.panels.mapDescription' => 'Temasların nerede olduğu',
			'operation.layout.panels.summariesDescription' => 'Operasyonun istatistikleri ve puanları, seçtiğiniz bölümler ve sırayla',
			'operation.layout.panels.summariesSections' => 'Bölümler ve Sıra',
			'operation.layout.panels.summariesDays' => 'Her gün',
			'operation.layout.panels.summariesReset' => 'Listeyi sıfırla',
			'operation.layout.panels.summariesAllHidden' => 'Tüm bölümler gizli. Gösterilecekleri bu panelin ayarlarından seçin.',
			'operation.layout.panels.clockDescription' => 'Herhangi bir saat diliminde bir saat kadranı',
			'operation.layout.panels.clockFace' => 'Kadran',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analog',
			'operation.layout.panels.clockZone' => 'Saat Dilimi',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Bu cihaz',
			'operation.layout.panels.clockShowSeconds' => 'Saniyeleri göster',
			'operation.layout.panels.weatherDescription' => 'Çalıştığınız yerde şu anki ve önümüzdeki sekiz saatin hava koşulları',
			'operation.layout.panels.weatherUseOperationLocation' => 'Operasyonun konumunu kullan',
			'operation.layout.panels.weatherLocation' => 'Konum',
			'operation.layout.panels.weatherLocationDescription' => 'Bir grid karesi (FN31pr) veya enlem,boylam. \'Operasyonun konumunu kullan\' işaretliyken yok sayılır.',
			'operation.layout.panels.weatherNoLocation' => 'Konum ayarlanmadı. Bu panele ayarlarından bir konum verin veya onu konumu olan bir operasyonun içine yerleştirin.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => '${location} konumu okunamadı. FN31pr gibi bir grid karesi veya 42.36,-71.06 kullanın.',
			'operation.layout.panels.weatherUnreachable' => 'Open-Meteo\'ya ulaşılamadı — ağ yok mu? Birazdan tekrar denenecek.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo yanıt verdi, ancak okunabilir bir şeyle değil. Birazdan tekrar denenecek.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'hamle ${speed}',
			'operation.layout.panels.panelAgeNow' => 'az önce',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} dk önce', other: '${count} dk önce', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} sa önce', other: '${count} sa önce', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Bilinmiyor',
			'operation.layout.panels.weatherConditions.sunny' => 'Güneşli',
			'operation.layout.panels.weatherConditions.clear' => 'Açık',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Çoğunlukla Güneşli',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Çoğunlukla Açık',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parçalı Bulutlu',
			'operation.layout.panels.weatherConditions.cloudy' => 'Bulutlu',
			'operation.layout.panels.weatherConditions.foggy' => 'Sisli',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Kırağılı Sis',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Hafif Çisenti',
			'operation.layout.panels.weatherConditions.drizzle' => 'Çisenti',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Yoğun Çisenti',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Hafif Donan Çisenti',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Donan Çisenti',
			'operation.layout.panels.weatherConditions.lightRain' => 'Hafif Yağmur',
			'operation.layout.panels.weatherConditions.rain' => 'Yağmur',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Şiddetli Yağmur',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Hafif Donan Yağmur',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Donan Yağmur',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Hafif Kar',
			'operation.layout.panels.weatherConditions.snow' => 'Kar',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Yoğun Kar',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Kar Taneleri',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Hafif Sağanak',
			'operation.layout.panels.weatherConditions.showers' => 'Sağanak',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Şiddetli Sağanak',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Hafif Kar Sağanağı',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Kar Sağanağı',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Gök Gürültülü Fırtına',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Hafif Dolulu Fırtına',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Dolulu Fırtına',
			'operation.layout.panels.websiteDescription' => 'Seçtiğiniz bir web sayfası, bir bölmede',
			'operation.layout.panels.websiteUrl' => 'Adres',
			'operation.layout.panels.websiteRefresh' => 'Yenile',
			'operation.layout.panels.websiteRefreshNever' => 'Hiçbir zaman',
			'operation.layout.panels.websiteRefresh1' => 'Her dakika',
			'operation.layout.panels.websiteRefresh5' => 'Her 5 dakikada bir',
			'operation.layout.panels.websiteRefresh15' => 'Her 15 dakikada bir',
			'operation.layout.panels.websiteTitle' => 'Panel Adı',
			'operation.layout.panels.websiteRefreshNow' => 'Şimdi Yenile',
			'operation.layout.panels.websiteNoUrl' => 'Henüz adres yok. Bir sayfa seçmek için bu panelin ayarlarını açın.',
			'operation.layout.panels.websiteBadUrl' => 'Bu bir web adresine benzemiyor. https:// ile başlaması gerekir',
			'operation.layout.panels.websiteNotHttps' => 'Burada yalnızca https:// adresleri gösterilebilir.',
			'operation.layout.panels.websiteUnsupported' => 'Bu sistemde web sayfaları bir panelde gösterilemez.',
			'operation.layout.panels.websiteOpenExternally' => 'Tarayıcıda Aç',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Sayfa yüklenemedi: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => '${site} sitesine dön',
			'operation.layout.panels.remoteScreenDescription' => 'Diğer cihazlarınızdan birinin paylaştığı bir ekran, uygulama veya pencere.',
			'operation.layout.panels.remoteScreenTarget' => 'Ekran',
			'operation.layout.panels.remoteScreenChoose' => 'Bir ekran seçin…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Paylaşılan Ekranlar',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Cihazlarınızın hiçbiri ekran paylaşmıyor. Görmek istediğiniz cihazda Ayarlar → Diğer Cihazlar altında Ekranları ve pencereleri paylaş seçeneğini açın.',
			'operation.layout.panels.remoteScreenUnset' => 'Ekran seçilmedi. Diğer cihazlarınızın paylaştığı bir ekranı seçmek için bu panelin ayarlarını açın.',
			'operation.layout.panels.remoteScreenConnecting' => 'Bağlanıyor…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Bu cihaz şu anda bağlı değil.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Bu cihaz bu ekranı paylaşmayı durdurdu.',
			'operation.layout.panels.remoteScreenNoListener' => 'Bu cihaz bağlantı kabul edemiyor — güvenlik duvarını kontrol edin.',
			'operation.layout.panels.remoteScreenNoLan' => 'Ekranlar Bluetooth üzerinden değil, yalnızca yerel ağ üzerinden paylaşılır.',
			'operation.layout.panels.remoteScreenRefused' => 'Bu cihaz bu ekranı paylaşmayı reddetti.',
			'operation.layout.panels.remoteScreenAdjust' => 'Görünümü Ayarla',
			'operation.layout.panels.remoteScreenDetail' => 'Ayrıntı',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standart',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Yüksek',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maksimum',
			'operation.layout.panels.remoteScreenAdjustDone' => 'Tamam',
			'operation.layout.panels.remoteScreenZoomIn' => 'Yakınlaştır',
			'operation.layout.panels.remoteScreenZoomOut' => 'Uzaklaştır',
			'operation.layout.panels.remoteScreenStopped' => 'Bu ekran veya pencere artık gösterilmiyor.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Bu cihaz o ekranı yakalayamadı — Ekran Kaydı izni gerekebilir.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Bu cihaz yanıt vermedi. Ekran paylaşımı açık olmayabilir.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Görüntü için bağlantı açılamadı. Bu cihazdaki güvenlik duvarını kontrol edin.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Görüntü bağlantısı başka bir ağ adresinden geldiği için o cihaz bağlantıyı reddetti. Bu cihaz birden fazla ağa bağlıysa yalnızca birini kullanın.',
			'operation.layout.panels.solarDescription' => 'Güneş ve jeomanyetik koşullar, bant bant yayılım ile',
			'operation.layout.panels.solarUnreachable' => 'hamqsl.com\'a ulaşılamadı — ağ yok mu? Birazdan tekrar denenecek.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com yanıt verdi, ancak kullanabileceğimiz bir veriyle değil. Birazdan tekrar denenecek.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Gündüz',
			'operation.layout.panels.solarBandNight' => 'Gece',
			'operation.layout.panels.solarBandGood' => 'İyi',
			'operation.layout.panels.solarBandFair' => 'Orta',
			'operation.layout.panels.solarBandPoor' => 'Zayıf',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Kaynaklar: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Bağlantı zorlanıyor — kareler atlanıyor.',
			'operation.layout.panels.remoteScreenStalled' => 'Kareler ulaşmıyor — bu bağlantı çok yavaş olabilir.',
			'operation.layout.panels.radioDescription' => 'Bir telsizin ön paneli — CAT kontrolüyle frekans, mod ve güç',
			'operation.layout.panels.radioStyle' => 'Stil',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Modern',
			'operation.layout.panels.radioRadio' => 'Telsiz',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — atanmış telsiz yok',
			'operation.layout.panels.radioNoRadio' => 'Gösterilecek telsiz yok. Bu panelin ayarlarından birini seçin veya İstasyon Yapılandırması altında bir tane ekleyin.',
			'operation.layout.panels.radioNotConfigured' => 'Bu telsiz henüz yapılandırılmadı. Portunu veya adresini İstasyon Yapılandırması altında seçin.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Telsiz bağlı değil',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Bu telsize bağlan',
			'operation.layout.panels.radioDisconnect' => 'Bu telsizin bağlantısını kes',
			'operation.layout.panels.radioStopConnecting' => 'Bu telsize bağlanmayı durdur',
			'operation.layout.panels.radioStale' => 'VERİ YOK',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'yüksek SWR',
			'operation.layout.panels.rotatorNoRotator' => 'Gösterilecek rotor yok. Bu panelin ayarlarından birini seçin veya İstasyon Yapılandırması altında bir tane ekleyin.',
			'operation.layout.panels.rotatorNoLocation' => 'Haritayı ortalamak için konum yok. Bu panelin ayarlarından bir konum belirleyin.',
			'operation.layout.panels.rotatorDisconnected' => 'bağlı değil',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'yanıt vermiyor',
			'operation.layout.panels.rotatorResetView' => 'Haritanın tamamını yeniden göster',
			'operation.layout.panels.mapResetView' => 'Panelin kendi görünümüne dön',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'K',
			'operation.layout.panels.rotatorEast' => 'D',
			'operation.layout.panels.rotatorSouth' => 'G',
			'operation.layout.panels.rotatorWest' => 'B',
			'operation.layout.htmlPanelUnsupported' => 'Bu panel, bu platformun sağlamadığı bir web görünümü gerektirir',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Bu panel, web sürümünün sağlayamadığı bir korumalı alan gerektirir',
			'operation.export.title' => 'Operasyon Dışa Aktarımları',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Operasyon Dışa Aktarımları: ${n} QSO', other: 'Operasyon Dışa Aktarımları: ${n} QSO', ), 
			'operation.export.logTitle' => 'Log Dışa Aktarımları',
			'operation.export.chaseTitle' => 'Avlama Dışa Aktarımları',
			'operation.export.filesTitle' => 'Dosya Dışa Aktarımları',
			'operation.export.cloudSync' => 'Ham2K Bulut Senkronizasyonu',
			'operation.export.syncNow' => 'Şimdi Senkronize Et',
			'operation.export.syncOff' => 'Senkronizasyon kapalı',
			'operation.export.syncFailed' => ({required Object error}) => 'Senkronizasyon başarısız: ${error}',
			'operation.export.syncNotRun' => 'Senkronizasyon çalışmadı. Ayarlar\'daki Ham2K Bulut Senkronizasyonu\'nu kontrol edin.',
			'operation.export.syncedOperation' => 'Operasyon senkronize edildi',
			'operation.export.unsyncedOperation' => 'Operasyonda senkronize edilmemiş değişiklikler var',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bu operasyonda ${n} QSO', other: 'Bu operasyonda ${n} QSO', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Dışa aktarılacak ${n} QSO', other: 'Dışa aktarılacak ${n} QSO', ), 
			'operation.export.progressTitle' => 'Dışa aktarılıyor',
			'operation.export.progressCount' => ({required num count, required Object n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO\'dan ${done} tanesi', other: '${n} QSO\'dan ${done} tanesi', ), 
			'operation.export.qsosSynced' => ({required Object total}) => '${total} QSO\'nun tümü senkronize edildi',
			'operation.export.qsosPending' => ({required Object total, required Object pending}) => '${total} QSO\'dan ${pending} tanesi senkronizasyon bekliyor',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} olay işareti senkronize edildi',
			'operation.export.eventsPending' => ({required Object total, required Object pending}) => '${total} olay işaretinden ${pending} tanesi bekliyor',
			'operation.export.loading' => 'Dışa aktarma seçenekleri yükleniyor…',
			'operation.export.noOptions' => 'Mevcut dışa aktarma biçimi yok (uzantı çalışma ortamı hâlâ başlıyor olabilir mi?)',
			'operation.export.nothingLogged' => 'Henüz dışa aktarılacak bir şey yok — bu operasyonda QSO yok.',
			'operation.export.share' => 'Paylaş',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı kaydet', other: '${n} dosyayı kaydet', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı paylaş', other: '${n} dosyayı paylaş', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı dışa aktar', other: '${n} dosyayı dışa aktar', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı indir', other: '${n} dosyayı indir', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birleştirilmiş ${n} dosyayı kaydet', other: 'Birleştirilmiş ${n} dosyayı kaydet', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı kaydet', other: 'Tüm ${n} dosyayı kaydet', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birleştirilmiş ${n} dosyayı paylaş', other: 'Birleştirilmiş ${n} dosyayı paylaş', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı paylaş', other: 'Tüm ${n} dosyayı paylaş', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birleştirilmiş ${n} dosyayı dışa aktar', other: 'Birleştirilmiş ${n} dosyayı dışa aktar', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı dışa aktar', other: 'Tüm ${n} dosyayı dışa aktar', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birleştirilmiş ${n} dosyayı indir', other: 'Birleştirilmiş ${n} dosyayı indir', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı indir', other: 'Tüm ${n} dosyayı indir', ), 
			'operation.export.saveOne' => ({required Object name}) => '${name} dosyasını kaydet',
			'operation.export.shareOne' => ({required Object name}) => '${name} dosyasını paylaş',
			'operation.export.exportOne' => ({required Object name}) => '${name} dosyasını dışa aktar',
			'operation.export.downloadOne' => ({required Object name}) => '${name} dosyasını indir',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı Stash\'e kaydet', other: '${n} dosyayı Stash\'e kaydet', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birleştirilmiş ${n} dosyayı Stash\'e kaydet', other: 'Birleştirilmiş ${n} dosyayı Stash\'e kaydet', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosyayı Stash\'e kaydet', other: 'Tüm ${n} dosyayı Stash\'e kaydet', ), 
			'operation.export.settingsButton' => 'Dışa aktarma ayarları',
			'operation.export.settingsTitle' => 'Dışa Aktarma Ayarları',
			'operation.export.compactFileNames.title' => 'Sıkıştırılmış dosya adlarını kullan',
			'operation.export.compactFileNames.descriptionOn' => 'Yükleme araçları için kısa adlar kullanılıyor, ör. N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Okunabilir adlar kullanılıyor, ör. 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Gizli bilgileri dahil et',
			'operation.export.includePrivateData.descriptionOn' => 'Adlar, adresler, e-postalar, grid kareleri ve notlar dahil ediliyor',
			'operation.export.includePrivateData.descriptionOff' => 'Adlar, adresler, e-postalar, grid kareleri ve notlar dışarıda bırakılıyor',
			'operation.export.includePrivateData.note' => 'Tam ADIF Dışa Aktarımı her zaman her şeyi içerir',
			'operation.export.resultTitle' => 'Dışa aktarma tamamlandı',
			'operation.export.resultFailedTitle' => 'Dışa aktarma başarısız oldu',
			'operation.export.resultPartialTitle' => 'Dışa aktarma eksik kaldı',
			'operation.export.replaceTitle' => 'Mevcut dosyalar değiştirilsin mi?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${names} bu klasörde zaten var. Değiştirilsin mi?', other: 'Bu dosyalardan ${count} tanesi bu klasörde zaten var: ${names}. Değiştirilsinler mi?', ), 
			'operation.export.replaceConfirm' => 'Değiştir',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bu dosya oluşturulamadı:', other: 'Bu dosyalar oluşturulamadı:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosya ${path} konumuna dışa aktarıldı', other: '${n} dosya ${path} konumuna dışa aktarıldı', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosya dışa aktarıldı: ${path}', other: '${n} dosya dışa aktarıldı: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosya paylaşıldı', other: '${n} dosya paylaşıldı', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosya indirildi', other: '${n} dosya indirildi', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Dışa aktarma başarısız: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Önce bir e-posta adresi ekleyin',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash dosyalarınızı LoFi hesabınızdaki e-posta adresine gönderir ve stash.ham2k.net adresinde bu adresle giriş yaparsınız. Hesabınızda henüz onaylanmış bir adres yok — Ayarlar › Bulut Senkronizasyonu bölümünden ekleyin.',
			'operation.export.stash.openSyncSettings' => 'Bulut Senkronizasyonunu Aç',
			'operation.export.stash.replaceTitle' => 'Son stash değiştirilecek',
			'operation.export.stash.replaceBody' => ({required Object name}) => '“${name}” öğesini 6 saatten kısa bir süre önce gönderdiniz ve henüz indirilmedi. Ücretsiz hesaplar aynı anda bir stash tutar, bu yüzden şimdi göndermek onun yerini alır.',
			'operation.export.stash.replaceConfirm' => 'Yine de Gönder',
			'operation.export.stash.failedTitle' => 'Ham2K File Stash\'e gönderilemedi',
			'operation.export.stash.sentTitle' => 'Ham2K File Stash\'e gönderildi',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Herhangi bir tarayıcıdan **[stash.ham2k.net](https://stash.ham2k.net)** adresini ziyaret ederek bu dosyayı alabilirsiniz.', other: 'Herhangi bir tarayıcıdan **[stash.ham2k.net](https://stash.ham2k.net)** adresini ziyaret ederek bu dosyaları alabilirsiniz.', ), 
			'operation.export.stash.mayHaveArrived' => 'Stash\'ten yanıt yok — dosya yine de ulaşmış olabilir. Tekrar göndermeden önce stash.ham2k.net adresini kontrol edin',
			'operation.export.stash.notSent' => 'gönderilmedi',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bu dosya ulaşmadı:', other: 'Bu ${n} dosya ulaşmadı:', ), 
			'operation.export.stash.emailOffer' => 'Ya da kolaylık olması için size doğrudan bağlantı içeren bir e-posta gönderebiliriz.',
			'operation.export.stash.emailMe' => 'Bana Bağlantıyı E-postayla Gönder',
			'operation.export.stash.emailSent' => 'Size indirme bağlantısını e-postayla gönderdik.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'E-posta gönderilemedi: ${error}',
			'operation.export.stash.freeTier' => 'Ücretsiz hesaplar aynı anda yalnızca bir stash tutabilir. Aboneler istedikleri kadar tutabilir.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} dosya Ham2K File Stash\'e gönderildi (stash.ham2k.net)', other: '${n} dosya Ham2K File Stash\'e gönderildi (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Senkronize Et & Hizmetlere Gönder',
			'operation.export.push.pushOnlyTitle' => 'Hizmetlere Gönder',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Gönderilecek ${n} QSO', other: 'Gönderilecek ${n} QSO', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Kaldırılacak ${n}', other: 'Kaldırılacak ${n}', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object destination, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${destination} hizmetine gönderilecek ${n} QSO', other: '${destination} hizmetine gönderilecek ${n} QSO', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO gönderildi', other: '${n} QSO\'nun tümü gönderildi', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO ${destination} hizmetine gönderildi', other: '${n} QSO\'nun tümü ${destination} hizmetine gönderildi', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO gönderildi', other: '${n} QSO gönderildi', ), 
			'operation.export.push.nothingToSend' => 'Gönderilecek bir şey yok',
			'operation.export.push.done' => 'Tamamlandı',
			'operation.export.push.pending' => ({required Object count}) => '${count} bekliyor',
			'operation.export.push.completed' => ({required Object count}) => '${count} tamamlandı',
			'operation.export.push.button' => 'Gönder',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Gönder: ${name}',
			'operation.export.push.progress' => ({required Object total, required Object done}) => '${total} kayıttan ${done} tanesi gönderiliyor…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} başarısız: ${error}', other: '${n} başarısız, ilki: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Gönderme başarısız: ${error}',
			'operation.export.push.timedOut' => 'Hizmet yanıt vermekte çok geç kaldı, bu yüzden gönderme durdu. Tamamlamak için yeniden gönderin.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Hizmetler kontrol edilemedi: ${error}',
			'operation.export.push.checkFailed' => 'Kontrol edilemedi',
			'operation.export.push.review' => 'İncele',
			'operation.export.push.reviewFor' => ({required Object name}) => '${name} hizmetinin kabul etmediği QSO\'ları incele',
			'operation.export.push.reviewNotKept' => 'Beklenmeyen nedenlerle hataların ve diğer sorunların inceleme listesi hazırlanamadı. Bir kez daha denemek için yeniden gönderin.',
			'operation.spots.empty' => 'Filtrelerinizle eşleşen spot yok',
			'operation.spots.disabledNoLocal' => 'Bu operasyon için spotlar devre dışı, elle girilmiş spot yok',
			'operation.spots.disabledLocalOff' => 'Bu operasyon için spotlar devre dışı, Ayarlar › Spotlama bölümünden Yerel Spotlar\'ı etkinleştirin',
			'operation.spots.error' => ({required Object error}) => 'Spotlar yüklenemedi: ${error}',
			'operation.spots.unknownBand' => 'Diğer',
			'operation.spots.auto' => 'Otomatik',
			'operation.spots.autoValue' => ({required Object value}) => 'Otomatik (Şu anki ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Oto)',
			'operation.spots.any' => 'Herhangi',
			'operation.spots.allBands' => 'Tüm Bantlar',
			'operation.spots.allModes' => 'Tüm Modlar',
			'operation.spots.phoneAndCw' => 'Telefon ve CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} spot', other: '${count} spot', ), 
			'operation.spots.spotsCountFiltered' => ({required Object total, required Object count}) => '${total} spottan ${count} tanesi gösteriliyor',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} güncellemeyi görmek için yenileyin', other: '${count} güncellemeyi görmek için yenileyin', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} dakika',
			'operation.spots.callsOfNote' => 'Not Çağrıları',
			'operation.spots.yourSpots' => 'Spotlarınız',
			'operation.spots.picks' => 'Asistan Seçimleri',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${names} tarafından gizlenen ${count} spot', other: '${names} tarafından gizlenen ${count} spot', ), 
			'operation.spots.showHidden' => 'Göster',
			'operation.spots.hideHidden' => 'Gizle',
			'operation.spots.allSpots' => 'Tüm Spotlar',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Asya',
			'operation.spots.continents.eu' => 'Avrupa',
			'operation.spots.continents.na' => 'Kuzey Amerika',
			'operation.spots.continents.oc' => 'Okyanusya',
			'operation.spots.continents.sa' => 'Güney Amerika',
			'operation.spots.continents.an' => 'Antarktika',
			'operation.spots.filters.title' => 'Spotları Filtrele',
			'operation.spots.filters.band' => 'Bant',
			'operation.spots.filters.mode' => 'Mod',
			'operation.spots.filters.age' => 'Süre',
			'operation.spots.filters.sources' => 'Kaynaklar',
			'operation.spots.filters.continent' => 'Kıta',
			'operation.spots.filters.sorting' => 'Sıralama',
			'operation.spots.filters.sortByTime' => 'Spot Zamanına Göre',
			'operation.spots.filters.sortByFrequency' => 'Frekansa Göre',
			'operation.spots.filters.sortByWanted' => 'En Çok Aranan',
			'operation.spots.filters.groupByBand' => 'Banda Göre Grupla',
			'operation.spots.filters.groupCallsWithNotes' => 'Notlu Çağrıları Grupla',
			'operation.spots.filters.alertingOnly' => 'Yalnızca Uyarılı Spotlar',
			'operation.spots.filters.sourceNoReply' => 'Yanıt yok',
			'operation.spots.filters.sourceError' => 'Hata',
			'operation.spots.filters.sourceLocal' => 'Burada girilen',
			'operation.spots.unavailableTitle' => 'Spotlar kullanılamıyor',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources} yanıt vermedi.',
			'operation.spots.failedTitle' => 'Spot kaynağı hatası',
			'operation.spots.failedText' => ({required Object sources}) => '${sources} bir hata döndürdü.',
			'operation.spots.slideLogIt' => 'Logla',
			'operation.spots.slideIgnore' => 'Yok say',
			'operation.spots.slideRestore' => 'Geri getir',
			'operation.spots.logConflict.title' => 'Loglama paneli meşgul',
			'operation.spots.logConflict.editingBody' => 'Loglanmış bir teması düzenliyorsunuz. Bunun yerine bu spotu loglamak mı, yoksa geri dönüp düzenlemeyi bitirmek mi istersiniz?',
			'operation.spots.logConflict.composingBody' => 'Bir temas girmeye başladınız. Bunun yerine bu spotu loglamak mı, yoksa geri dönüp yazdığınızı bitirmek mi istersiniz?',
			'operation.spots.logConflict.goBack' => 'Geri dön',
			'operation.spots.logConflict.clearAndLog' => 'Temizle ve spotu logla',
			'operation.import.integrationsTitle' => 'Entegrasyonlar',
			'operation.import.integrationSettingsButton' => ({required Object title}) => '${title} ayarları',
			'operation.import.manageIntegrationExtensions' => 'Entegrasyon uzantılarınızı yönetin…',
			'operation.import.importAdifAction' => 'ADIF\'ten QSO İçe Aktar',
			'operation.import.protocolStatusReceiving' => 'Veri alınıyor',
			'operation.import.protocolStatusNoData' => 'Son zamanlarda veri alınmadı',
			'operation.import.protocolBindError' => ({required Object error}) => 'Dinleme başlatılamadı: ${error}',
			'operation.import.protocolPortShared' => 'Port başka bir uygulama tarafından kullanılıyor',
			'operation.import.captureFailed' => ({required Object error}) => 'Gelen QSO\'lar kaydedilemedi, yeniden deneniyor: ${error}',
			'operation.import.listenFor' => ({required Object program}) => '${program} için dinle',
			'operation.import.listenerOffer' => ({required Object program}) => '${program} programının logladığı QSO\'ları yakalamak için uzantısını yükleyin',
			'operation.import.heardSectionTitle' => 'QSO\'lar dinleniyor',
			'operation.import.senderThisComputer' => 'Bu bilgisayar',
			'operation.import.senderNetwork' => 'Ağ',
			'operation.import.senderNothingHeard' => 'Henüz bir şey yok',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(bu bilgisayar hiçbir ağa bağlı değil)',
			'operation.import.senderApps' => ({required Object address, required Object apps}) => '${address} adresinde ${apps}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => 'Bu bilgisayarda ${apps}',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => 'Ağda ${apps}',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} QSO eklendi', other: '${count} QSO eklendi', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} QSO bekliyor', other: '${count} QSO bekliyor', ), 
			'operation.import.senderAddToOperation' => 'Operasyona ekle',
			'operation.import.senderAddToChasing' => 'Avlamaya Ekle',
			'operation.import.senderStopAdding' => 'Eklemeyi durdur',
			'operation.import.stationMismatch' => ({required Object call}) => '${call} olarak loglandı, bu operasyonun istasyonu değil',
			'operation.import.stationMismatchChasing' => ({required Object call}) => '${call} olarak loglandı, avlama istasyonu değil',
			'operation.import.discardAction' => 'At',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${programs} kaynağından ${count} yeni QSO', other: '${programs} kaynağından ${count} yeni QSO', ), 
			'operation.import.gapDialogTitle' => 'Önceki yakalamalar dahil edilsin mi?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Verideki bir boşluktan önce ${count} QSO daha yakalandı. Onlar da dahil edilsin mi?',
			'operation.import.gapDialogRecentOnly' => 'Yalnızca son olanlar',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => '${count} QSO\'nun tümünü dahil et',
			'map.outlineIssue.link' => 'Sorun mu var?',
			'map.outlineIssue.title' => 'Sınır çizgisi sorunu bildir',
			'map.outlineIssue.reference' => 'Hangi sınır çizgisi',
			'map.outlineIssue.severity' => 'Ne kadar kötü?',
			'map.outlineIssue.minor' => 'Küçük bir kusur',
			'map.outlineIssue.major' => 'Büyük sorun',
			'map.outlineIssue.explanation' => 'Sorun ne?',
			'map.outlineIssue.explanationHint' => 'Sınır çizgisinin neyi yanlış gösterdiği ve nerede',
			'map.outlineIssue.send' => 'Gönder',
			'map.outlineIssue.sending' => 'Raporunuz gönderiliyor — teşekkürler',
			'map.outlineIssue.copy' => 'Raporu kopyala',
			'map.outlineIssue.notSent' => 'Rapor gönderilemedi',
			'map.outlineIssue.copied' => 'Rapor kopyalandı',
			'map.outlineIssue.notCopied' => 'Rapor kopyalanamadı',
			'map.outlinesDisclaimer' => 'Sınır çizgileri yalnızca referans amaçlıdır. Kendi araştırmanızı yapın!',
			'map.outlinesCredit' => ({required Object sources}) => 'Sınır çizgileri: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'İdari sınırlar: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Tesisler: ${sources}',
			'map.fullCredits' => 'Tüm veri kaynakları',
			'map.fewerCredits' => 'Daha az kaynak',
			'map.emptyState' => 'Henüz QSO konumu yok.\nGrid karesi, eyalet veya ülke bilgisi olan QSO\'lar burada görünür.',
			'map.unavailable' => 'Harita şu anda kullanılamıyor.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mil',
			'map.flat' => 'Düz',
			'map.globe' => 'Küre',
			'map.zoomIn' => 'Yakınlaştır',
			'map.zoomOut' => 'Uzaklaştır',
			'map.resetNorth' => 'Kuzeyi yukarı al',
			'map.postcard.button' => 'Operasyon Kartpostalı',
			'map.postcard.title' => ({required Object title}) => '${title} için kartpostal',
			'map.postcard.portrait' => 'Dikey',
			'map.postcard.landscape' => 'Yatay',
			'map.postcard.square' => 'Kare',
			'map.postcard.save' => 'Kaydet…',
			'map.postcard.download' => 'İndir',
			'map.postcard.share' => 'Paylaş',
			'map.postcard.copy' => 'Kopyala',
			'map.postcard.copied' => 'Panoya kopyalandı',
			'map.postcard.saved' => ({required Object path}) => '${path} konumuna kaydedildi',
			'map.postcard.downloaded' => ({required Object name}) => '${name} indirildi',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} görüntü ${path} konumuna kaydedildi',
			'map.postcard.savedFiles' => ({required Object names}) => '${names} kaydedildi',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} zaten kaydedilmişti',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${error} — ilk sayfa zaten kaydedilmişti', other: '${error} — ilk ${count} sayfa zaten kaydedilmişti', ), 
			'map.postcard.saveToPhotos' => 'Fotoğraflar\'a Kaydet',
			'map.postcard.saveToGallery' => 'Galeriye Kaydet',
			'map.postcard.saveToFiles' => 'Dosyalar\'a Kaydet…',
			'map.postcard.savedToPhotos' => 'Fotoğraflar\'a kaydedildi',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} görüntü Fotoğraflar\'a kaydedildi',
			'map.postcard.savedToGallery' => 'Galeriye kaydedildi',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} görüntü galeriye kaydedildi',
			'map.postcard.photosDenied' => 'Bu uygulamanın Fotoğraflar erişimi kapalı — Ayarlar\'da Yalnızca Fotoğraf Ekle\'ye izin verin',
			'map.postcard.photosRestricted' => 'Bu cihazda Fotoğraflar\'a ekleme, Ekran Süresi veya bir cihaz profili tarafından kısıtlanmış',
			'map.postcard.downloadedMany' => ({required Object count}) => '${count} görüntü indiriliyor — tarayıcı sorarsa izin verin',
			'map.postcard.mapLeftOut' => 'Harita yüklenmedi, bu yüzden dışarıda bırakıldı',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — harita yüklenmedi, bu yüzden dışarıda bırakıldı',
			'map.postcard.continued' => ({required Object title}) => '${title} (devamı)',
			'map.postcard.previousPage' => 'Önceki sayfa',
			'map.postcard.nextPage' => 'Sonraki sayfa',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Sayfa ${page} / ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} Q', other: '${count} Q', ), 
			'map.postcard.options' => 'Kartpostal Seçenekleri',
			'map.postcard.bandLegend' => 'Bant açıklamasını göster',
			'map.postcard.grayline' => 'Grayline\'ı göster',
			'map.postcard.sectionsAndOrder' => 'Özet Bölümleri ve Sıralama',
			'map.postcard.sectionDays' => 'Her gün',
			'map.postcard.reset' => 'Sıfırla',
			'map.postcard.failed' => ({required Object error}) => 'Kartpostal oluşturulamadı: ${error}',
			'map.postcard.mapNotReady' => 'Harita yüklenmeyi bitirmedi. Bağlantıyı kontrol edip tekrar deneyin.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Kartpostal kaydedilemedi: ${error}',
			'map.postcard.copyFailed' => 'Görüntü panoya kopyalanamadı. Tekrar deneyin.',
			'map.postcard.shareFailed' => 'Kartpostal paylaşılamadı. Tekrar deneyin.',
			'map.postcard.fileName' => 'kartpostal',
			'mapsView.title' => 'Haritalar',
			'mapsView.searchHint' => 'Park, zirve ve daha fazlasını arayın',
			'mapsView.activities' => 'Aktiviteler',
			'mapsView.layers' => 'Katmanlar',
			'mapsView.baseMap' => 'Temel harita',
			'mapsView.satellite' => 'Uydu (Esri)',
			'mapsView.facilities' => 'Park tesisleri',
			'mapsView.boundaries' => 'İdari sınırlar',
			'mapsView.currentLocation' => 'Mevcut konum',
			'mapsView.noMatches' => ({required Object text}) => '“${text}” ile eşleşen bir şey yok',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${where} konumunda ${count} referans', other: '${where} konumunda ${count} referans', ), 
			'mapsView.startOperation' => 'Bu referanslarla bir operasyon başlat',
			'activitiesView.title' => 'Aktiviteler',
			'activitiesView.activitiesCountZero' => 'Seçili Aktivite Yok',
			'activitiesView.activitiesCountOne' => '1 Aktivite',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} Aktivite',
			'activitiesView.empty' => 'Henüz aktivite yok — eklemek için aşağıdaki Öneriler ve Arama\'yı kullanın',
			'activitiesView.removeActivity' => 'Kaldır',
			'activitiesView.openReferenceLink' => ({required Object name}) => '${name} bağlantısını aç',
			'activitiesView.editActivity' => 'Aktiviteyi düzenle',
			'activitiesView.chooseLocation' => 'Hangi konumunda bulunduğunuzu seçin',
			'activitiesView.changeLocation' => ({required Object location}) => '${location} içinde. Konumu değiştir',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${location} (${count} konumdan)', other: '${location} (${count} konumdan)', ), 
			'activitiesView.manageExtensions' => 'Uzantıları Yönet',
			'activitiesView.manage' => 'Yönet',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Aktivite Türleri: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Aktivite Türleri: ${first} ve ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Aktivite Türleri: ${first}, ${second} ve ${more} daha',
			'activitiesView.reference' => 'Referans',
			'activitiesView.invalidReference' => 'Geçersiz',
			'activitiesView.duplicateReference' => 'Zaten eklendi',
			'activitiesView.gpsOrReference.title' => 'Hangi konumu kullanalım?',
			'activitiesView.gpsOrReference.body' => ({required Object ref, required Object distance}) => 'GPS konumunuz ${ref} referansına ${distance} uzaklıkta',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object other, required Object distance}) => '${ref}, ${other} referansına ${distance} uzaklıkta',
			'activitiesView.gpsOrReference.gps' => 'GPS konumu',
			'activitiesView.gpsOrReference.currentGps' => 'Mevcut GPS konumu',
			'activitiesView.gpsOrReference.liveGps' => 'Canlı GPS konumu',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => 'Şu an ${grid} — her 5 dakikada bir güncelleniyor',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Canlı GPS konumu değiştirilemedi',
			'activitiesView.searchHint' => 'Ad, referans veya başka bir şeyle arayın…',
			'activitiesView.noSuggestions' => 'Eşleşme yok',
			'activitiesView.noSuggestionsHint' => 'Yukarıda referans adı veya numarasıyla arayın',
			'activitiesView.noSuggestionsExample' => '(örneğin \'trail\' veya \'4556\')',
			'activitiesView.allOptions' => 'Aktivite Türleri',
			'activitiesView.determiningLocation' => 'Mevcut konum belirleniyor…\nYakındaki referansları bulmak için GPS konumu bekleniyor',
			'activitiesView.locationUnavailableTitle' => 'Konum verisi mevcut değil',
			'activitiesView.locationDeniedTitle' => 'Konum izni reddedildi',
			'activitiesView.locationBlockedTitle' => 'Konum izni engellendi',
			'activitiesView.noNearbyReason' => 'Yakındaki referanslar belirlenemiyor',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Konumunuzu elle girmek için ${icon} simgesine dokunun\nveya referansları adıyla arayın',
			'activitiesView.locationGrantAction' => 'Konum erişimine izin ver',
			'activitiesView.locationSettingsAction' => 'Ayarları Aç',
			'activitiesView.locationSettingsUnavailable' => 'Sistem ayarlarınızdan konum erişimine izin verin',
			'activitiesView.locationGrantRefused' => 'Hâlâ konum yok — sistem yine izin vermedi',
			'activitiesView.searchUnavailableTitle' => 'Aktivite araması kullanılamıyor',
			'activitiesView.searchUnavailableReason' => 'Bir aktivite uzantısı aramayı yanıtlayamadı. Birazdan tekrar deneyin.',
			'activitiesView.emptySheet' => 'Eklemek için aşağıdaki öneriler ve aramayı kullanın',
			'activitiesView.exports' => 'Dışa Aktarımlar',
			'activitiesView.exportLogs' => 'Logları Dışa Aktar',
			'activitiesView.tools' => 'Araçlar',
			'activitiesView.toolsTitle' => 'Operasyon Araçları',
			'activitiesView.operationDetails' => 'Operasyon Detayları',
			'activitiesView.share' => 'Paylaş',
			'activitiesView.shareOperation' => 'Operasyonu Paylaş…',
			'activitiesView.sharingOperation' => 'Paylaşılıyor…',
			'activitiesView.sharedOperation' => 'Paylaşılan Operasyon',
			'activitiesView.operatorTitle' => 'Operatör',
			'activitiesView.joinCode' => 'Katılım Kodu',
			'activitiesView.joinCodeHint' => 'Başkaları bu kodla bu operasyona katılabilir',
			'activitiesView.joinCodeNotSynced' => 'Henüz senkronize edilmedi',
			'activitiesView.joinCodeWaiting' => 'Kod, bu cihaz senkronize olduğunda gelir.',
			'activitiesView.newJoinCode' => 'Yeni Kod',
			'activitiesView.copyJoinCode' => 'Kodu kopyala',
			'activitiesView.copiedJoinCode' => 'Katılım kodu kopyalandı',
			'activitiesView.sharingAutoAdmit' => 'Tüm yeni istekleri “izleyici” olarak kabul et',
			'activitiesView.sharingAutoAdmitOn' => 'Katılım koduna sahip herkes, sorulmadan “izleyici” olarak ekleniyor',
			'activitiesView.sharingAutoAdmitOff' => 'Her üyenin elle onaylanması gerekiyor',
			'activitiesView.shareFailed' => 'Bu operasyon paylaşılamadı',
			'activitiesView.sharingRequests' => 'İstekler',
			'activitiesView.sharingMembers' => 'Üyeler',
			'activitiesView.sharingRemoved' => 'Kaldırılanlar',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Cihaz #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Cihaz #${id} - ${name}',
			'activitiesView.sharingViewer' => 'İzleyici',
			'activitiesView.sharingLogger' => 'Loglayıcı',
			'activitiesView.sharingEditor' => 'Düzenleyici',
			'activitiesView.sharingManager' => 'Yönetici',
			'activitiesView.sharingDecline' => 'Reddet',
			'activitiesView.sharingRemove' => 'Kaldır',
			'activitiesView.sharingLetBackIn' => 'Yeniden kabul et',
			'activitiesView.sharingRefusedTitle' => 'Üye değiştirilmedi',
			'activitiesView.sharingRefusedText' => 'Bu üyeyle ilgili başka bir karar daha önce verildi.',
			'activitiesView.archive' => 'Arşivle',
			'activitiesView.deleteOperation' => 'Operasyonu Sil',
			'activitiesView.undeleteOperation' => 'Operasyonu Geri Al',
			'activitiesView.alreadySelected' => 'Zaten seçili',
			'activitiesView.selected' => 'Seçili',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} / ${count}',
			'activitiesView.previousPick' => 'Önceki eşleşme',
			'activitiesView.nextPick' => 'Sonraki eşleşme',
			'activitiesView.retiredReference' => 'Kullanımdan kalktı',
			'activitiesView.enableExtension' => ({required Object name}) => '${name} uzantısını etkinleştir',
			'activitiesView.enableExtensionHint' => 'Bu uzantı aramanızla eşleşiyor, ancak şu anda etkin değil',
			'activitiesView.enableExtensionForRefHint' => 'Bu uzantı bu operasyonun referanslarından birini işliyor, ancak şu anda etkin değil',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} çalışmıyor',
			'activitiesView.extensionNotRunningHint' => 'Bu uzantı devre dışı bırakıldı, daha fazla bilgi için Uzantı Ayarları\'nı açın',
			'activitiesView.installExtension' => ({required Object name}) => '${name} uzantısını yükle',
			'activitiesView.installExtensionHint' => 'Bu uzantı aramanızla eşleşiyor, ancak yüklü değil',
			'activitiesView.onlyCatalogMatches' => 'Eşleşme yok\nKatalogdaki bazı uzantılarda sonuç olabilir.\nOnları aşağıdaki Aktivite Türleri\'nden yükleyin.',
			'activitiesView.setupUnavailable' => 'Bu aktivitenin kurulumu yüklenemedi — Yönet\'ten tekrar deneyin',
			'activitiesView.controlsUnavailableTitle' => 'Aktivite kontrolleri kullanılamıyor',
			'activitiesView.controlsUnavailableReason' => 'Referanslarınız güvende, ancak şu anda düzenlenemiyorlar.',
			'activitiesView.controlsUnavailableRetry' => 'Tekrar dene',
			'activitiesView.onlyDisabledMatches' => 'Eşleşme yok\nMevcut bazı uzantılarda sonuç olabilir.\nOnları aşağıdaki Aktivite Türleri\'nden etkinleştirin.',
			'activitiesView.onlyNotRunningMatches' => 'Eşleşme yok\nSonuç verebilecek bazı uzantılar çalışmıyor.\nAşağıdaki Aktivite Türleri\'ne bakın.',
			'activitiesView.mapToggle' => 'Harita',
			'activitiesView.searchToggle' => 'Ara',
			'activitiesView.addToOperation' => 'Operasyona Ekle',
			'activitiesView.addToOperationShort' => 'Op.\'a Ekle',
			'activitiesView.mapEmptyState' => 'Haritada gösterilecek sonuç yok',
			'activitiesView.mapEmptyStateHint' => 'Listeye geri dönün veya başka bir şey arayın',
			'activitiesView.integrations' => 'Entegrasyonlar',
			'loggingControls.timeUtc' => 'Zaman (UTC)',
			'loggingControls.timeInvalid' => 'Geçerli bir saat değil: 0802 veya 08:02 gibi yazın',
			'loggingControls.dateInvalid' => 'Geçerli bir tarih değil: 2026-12-12 veya 20261212 gibi yazın',
			'loggingControls.date' => 'Tarih',
			'loggingControls.now' => 'Şimdi',
			'loggingControls.manualTimeSettings' => 'Manuel Zaman',
			'loggingControls.manualTimeIncrement' => 'QSO başına artış',
			'loggingControls.manualTimeIncrementNone' => 'Yok',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} dakika', other: '${count} dakika', ), 
			'loggingControls.frequency' => 'Frekans',
			'loggingControls.mode' => 'Mod',
			'loggingControls.theirCall' => 'Onların çağrısı',
			'loggingControls.noteField' => 'Not',
			'loggingControls.todoField' => 'Yapılacak',
			'loggingControls.sent' => 'Gönderildi',
			'loggingControls.rcvd' => 'Alındı',
			'loggingControls.more' => 'Diğer',
			'loggingControls.revert' => 'Geri Al',
			'loggingControls.undoDelete' => 'Silmeyi geri al',
			'loggingControls.restore' => 'Geri getir',
			'loggingControls.wipe' => 'Sil',
			'loggingControls.undo' => 'Geri Al',
			'loggingControls.pendingDeleteTapWarning' => 'Bu QSO\'yu silmek için çöp kutusuna bir kez daha dokunun',
			'loggingControls.pendingDeleteClickWarning' => 'Bu QSO\'yu silmek için çöp kutusuna bir kez daha tıklayın',
			'loggingControls.deletedQsoWarning' => 'Silinen QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Bu ${kind} öğesini silmek için çöp kutusuna bir kez daha dokunun',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Bu ${kind} öğesini silmek için çöp kutusuna bir kez daha tıklayın',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Silinen ${kind}',
			'loggingControls.timeControl' => 'Zaman',
			'loggingControls.radioControl' => 'Telsiz',
			'loggingControls.powerControl' => 'Güç',
			'loggingControls.notesControl' => 'Notlar',
			'loggingControls.operatorControl' => 'Operatör',
			'loggingControls.operatorField' => 'Operatör',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} çağrı', other: '${count} çağrı', ), 
			'loggingControls.editStationCalls' => 'Listeyi düzenle',
			'loggingControls.stationCallsTitle' => 'İstasyon Çağrı İşaretleri',
			'loggingControls.stationCallsHint' => 'Buraya eklenen çağrılar bir sonraki temastan itibaren geçerli olur. Buradan kaldırılan bir çağrı, altında zaten loglanmış temasları korur.',
			'loggingControls.stationCallsAdd' => 'Bir çağrı işareti ekleyin',
			'loggingControls.stationCallsAddButton' => 'Ekle',
			'loggingControls.stationCallsRemove' => ({required Object call}) => '${call} çağrısını kaldır',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Operatör veya istasyon çağrıları değiştirilemedi: ${error}',
			'loggingControls.power' => 'Güç',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Loglama Kontrolleri',
			'loggingControls.spottingControl' => 'Spotlama',
			'loggingControls.spottingSelfControl' => 'Kendini spotlama',
			'loggingControls.spotSelfAt' => ({required Object freq}) => '${freq} frekansında kendini spotla',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => '${call} istasyonunu ${freq} frekansında spotla',
			'loggingControls.spotTooLate' => ({required Object call}) => '${call} istasyonunu spotlamak için çok geç',
			'loggingControls.spotNoFreq' => 'Spotlamak için önce bir frekans ayarlayın',
			'loggingControls.selfSpotDisabled' => 'Kendini spotlama devre dışı',
			'loggingControls.spotComment' => 'Yorum',
			'loggingControls.spottingAutoControl' => 'Otomatik yeniden spotlama',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Her ${minutes} dakikada bir yeniden spotla',
			'loggingControls.spotAutoNext' => ({required Object time}) => '${time} sonra otomatik. Durdurulsun mu?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => '${minutes}dk sonra otomatik',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => '${seconds}sn sonra otomatik',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => '${seconds} sonra otomatik',
			'loggingControls.spotAutoNotStarted' => 'Otomatik yeniden spotlama başlatılmadı: spot gönderilemedi',
			'loggingControls.spotAutoMoved' => 'Otomatik yeniden spotlama başlatılmadı: spotlama sırasında frekans değişti',
			'loggingControls.spotAutoStopped' => 'Otomatik yeniden spotlama durduruldu',
			'loggingControls.spotAutoLeftFreq' => 'Otomatik yeniden spotlama durduruldu: frekans değişti',
			'loggingControls.spotAutoNoFreq' => 'Otomatik yeniden spotlama durduruldu: telsiz frekans bildirmiyor',
			'loggingControls.spotBusy' => 'Başka bir spot hâlâ gönderiliyor',
			'loggingControls.bandOrFreqRequired' => 'Loglamadan önce bir frekans veya bant ayarlayın',
			'loggingControls.modeRequired' => 'Loglamadan önce bir mod seçin',
			'loggingControls.localSpotNeedsFrequency' => 'Yerel spot için frekans gerekli',
			'loggingControls.localSpotNeedsLiveTime' => 'Yerel spotlar yalnızca canlı zamanda yapılır',
			'loggingControls.localSpotsOff' => 'Yerel spotlar Ayarlar › Spotlama bölümünde kapalı',
			'loggingControls.incompleteExchange' => ({required Object fields}) => '${fields} alanlarını doldurun veya alamadığınız yere ? koyun',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => '${fields} alanlarını doldurun veya alamadığınız yere ? koyun. Shift+Enter olduğu gibi loglar',
			'loggingControls.missingBand' => 'Bant Yok',
			'loggingControls.missingMode' => 'Mod Yok',
			'loggingControls.saveFailed' => ({required Object error}) => 'Kaydedilemedi: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Silinemedi: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} loglanmadı. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} loglanmadı',
			'loggingControls.slideNoCall' => 'Spot loglanmadı: çağrı işareti yok',
			'loggingControls.slideEditOpen' => 'Düzenleme için açık bir temas var',
			'loggingControls.slideEntryInProgress' => 'Loglama panelinde devam eden bir giriş var',
			'loggingControls.info.noQsos' => 'Henüz QSO yok… hadi havaya çıkalım!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO',
			'loggingControls.info.qsosInTime' => ({required Object time, required Object count}) => '${time} içinde ${count}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/sa',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} duraklatılmış, ${active} aktif)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/gün',
			'loggingControls.info.sinceLast' => ({required Object time}) => 'Sonuncudan beri ${time}',
			'loggingControls.info.ratePer10' => ({required Object rate}) => 'Son 10 için ${rate} Q/sa',
			'loggingControls.info.ratePer100' => ({required Object rate}) => 'Son 100 için ${rate} Q/sa',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} mesafede',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) mesafede',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) mesafede',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} uzakta',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) uzakta',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) uzakta',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Çift!',
			'loggingControls.info.noticeNewBand' => 'Yeni Bant',
			'loggingControls.info.noticeNewMode' => 'Yeni Mod',
			'loggingControls.info.noticeNewDXCC' => 'Yeni DXCC',
			'loggingControls.info.noticeNewState' => 'Yeni Eyalet',
			'loggingControls.info.noticeNewProvince' => 'Yeni İl',
			'loggingControls.info.noticeNewDay' => 'Yeni Gün',
			'loggingControls.info.noticeNewRef' => 'Yeni Ref',
			'loggingControls.info.noticeNewMult' => 'Yeni Mult',
			'loggingControls.info.noticeNewZone' => 'Yeni Bölge',
			'loggingControls.info.noticeInvalidMode' => 'Yanlış Mod',
			'loggingControls.info.noticeInvalidBand' => 'Yanlış Bant',
			'loggingControls.info.noticeInvalidCategory' => 'Çalışılamaz',
			'loggingControls.info.noticeOverTime' => 'Süre Doldu',
			'loggingControls.info.noticeWorkedBefore' => 'Daha Önce Çalışıldı',
			'loggingControls.info.noticeNewPark' => 'Yeni Park',
			'loggingControls.info.noticeNewSection' => 'Yeni Bölüm',
			'loggingControls.info.noticeBonusStation' => 'Bonus İstasyon!',
			'loggingControls.info.noticeMissingExchange' => 'Değişim Yok',
			'loggingControls.info.noticeInvalidExchange' => 'Hatalı Değişim',
			'loggingControls.info.noticeUnknownEvent' => 'Bilinmeyen Etkinlik',
			'loggingControls.info.noticeIncompleteCall' => 'Eksik Çağrı — Puanlanmadı',
			'loggingControls.info.noticeOurGrid' => 'Grid\'imizi Ayarla',
			'loggingControls.info.noticeRareCounty' => 'Nadir İlçe!',
			'loggingControls.info.noticeOurLocation' => 'İlçemizi Ayarla',
			'loggingControls.info.noticeShortGrid' => 'Grid Çok Kısa',
			'formChrome.untitled' => '(başlıksız)',
			'formChrome.showMore' => 'Daha fazla göster',
			'formChrome.showAll' => 'Tümünü göster',
			'formChrome.showFewer' => 'Daha az göster',
			'formChrome.defaults' => 'Varsayılanlar',
			'formChrome.search' => 'Ara',
			'formChrome.clear' => 'Temizle',
			'formChrome.openPage' => 'Sayfayı aç',
			'formChrome.connected' => 'Bağlı',
			'formChrome.notConnected' => 'Bağlı Değil',
			'formChrome.manage' => 'Yönet',
			'formChrome.connect' => 'Bağlan',
			'formChrome.formTitle' => 'Form',
			'formChrome.addItem' => ({required Object label}) => '${label} ekle',
			'formChrome.editItem' => ({required Object label}) => '${label} düzenle',
			'formChrome.multiselectStatus' => ({required Object total, required Object shown, required Object selected}) => '${total} öğeden ${shown} tanesi gösteriliyor (${selected} seçili)',
			'formChrome.validationError' => ({required Object error}) => 'Doğrulama hatası: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Dönüştürme hatası: ${error}',
			'formChrome.notANumber' => 'Sayı değil',
			'formChrome.actionError' => ({required Object error}) => 'Hata: ${error}',
			'formChrome.removeItem' => 'Sil',
			'formChrome.deleteItemTitle' => ({required Object name}) => '${name} silinsin mi?',
			'formChrome.storageUnavailable' => 'Giriş bilgileri kullanılamıyor',
			'formChrome.notSaved' => 'Kaydedilmedi: bu değişiklik saklanamadı',
			'qsoEditForm.title' => 'QSO\'yu Düzenle',
			'qsoEditForm.operatorCall' => 'Operatör',
			'qsoEditForm.position' => 'Pozisyon',
			'qsoEditForm.ourGrid' => 'Bizim grid',
			'qsoEditForm.theirName' => 'Ad',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Eyalet',
			'qsoEditForm.band' => 'Bant',
			'qsoEditForm.notes' => 'Notlar',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Onların bilgisi',
			'qsoEditForm.sectionOur' => 'Bizim bilgimiz',
			'qsoEditForm.sectionNotes' => 'Notlar',
			'qsoEditForm.theirCity' => 'Şehir',
			'qsoEditForm.theirCounty' => 'İlçe',
			'qsoEditForm.theirEntity' => 'Varlık',
			'qsoEditForm.theirCqZone' => 'CQ Bölgesi',
			'qsoEditForm.theirItuZone' => 'ITU Bölgesi',
			'qsoEditForm.theirArrlSection' => 'ARRL Bölümü',
			'qsoEditForm.theirLat' => 'Enlem',
			'qsoEditForm.theirLon' => 'Boylam',
			'qsoEditForm.theirPower' => 'Onların gücü',
			'qsoList.empty' => 'Henüz QSO yok — birini çalışın!',
			'qsoList.bandOrModeWarning' => 'Lütfen bant ve modunuzun doğru olduğundan emin olun',
			'qsoList.today' => 'Bugün',
			'qsoList.yesterday' => 'Dün',
			'qsoList.tomorrow' => 'Yarın',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Logda Bul (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Logda Bul',
			'qsoList.find.hint' => 'QSO numarası veya çağrı işareti',
			'qsoList.find.noMatches' => 'Eşleşme yok',
			'qsoList.find.noOperationQsos' => 'Bu operasyonda QSO yok',
			'qsoList.find.noPeriodQsos' => 'Bu dönemde QSO yok',
			'qsoList.find.outsideQsosOne' => 'Bu operasyon dışında 1 QSO',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => 'Bu operasyon dışında ${count} QSO',
			'qsoList.find.pastQsosOne' => '1 geçmiş QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} geçmiş QSO',
			'loggingPanel.stats' => 'Operasyon İstatistikleri',
			'loggingPanel.scoring' => 'Puanlama',
			'loggingPanel.duplicates' => 'Çiftler',
			'fyi.swrAlert' => ({required Object swr}) => 'Yüksek SWR ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => '${seconds} sn sonra yeniden spot',
			'fyi.spottedBy' => ({required Object spotter}) => '${spotter} tarafından spotlandı',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => '${spotter} tarafından ${freq} frekansında spotlandı',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Görüntüyü Göster',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Fotoğrafı ${host} sitesinden yükle',
			'callInfo.imageUnavailable' => 'Fotoğraf mevcut değil',
			'callInfo.photo' => 'Fotoğraf',
			'callInfo.notes' => 'Notlar',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} mesafede',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) mesafede',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) mesafede',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} uzakta',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) uzakta',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) uzakta',
			'callInfo.awayPortable' => 'Portatif',
			'callInfo.awayMobile' => 'Mobil',
			'callInfo.awayMaritimeMobile' => 'Denizde Mobil',
			'callInfo.awayAeronauticalMobile' => 'Havada Mobil',
			'callInfo.awayParachuteMobile' => 'Paraşütle Mobil',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => 'Bu operasyonda 1 QSO',
			'callInfo.thisOpCountOther' => ({required Object count}) => 'Bu operasyonda ${count} QSO',
			'callInfo.otherOpsCountOne' => 'Diğer operasyonlarda 1 QSO',
			'callInfo.otherOpsCountOther' => ({required Object count}) => 'Diğer operasyonlarda ${count} QSO',
			'callInfo.andMore' => ({required Object count}) => '… ve ${count} daha',
			'callInfo.withCall' => ({required Object call}) => '${call} ile',
			'callInfo.fromOperation' => ({required Object where}) => '${where} operasyonundan',
			'callInfo.history.last7days' => ({required Object n}) => 'Son 7 günde ${n}',
			'callInfo.history.today' => ({required Object n}) => 'Bugün ${n}',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO', other: '${n} QSO', ), 
			'settings.title' => 'Ayarlar',
			'settings.language' => 'Dil',
			'settings.languageSystem' => ({required Object language}) => 'Sistem ayarlarını izle (${language})',
			'settings.theme.title' => 'Tema Modu',
			'settings.theme.system' => 'Sistem ayarlarını izle',
			'settings.theme.light' => 'Açık',
			'settings.theme.dark' => 'Koyu',
			'settings.themeDescription.system' => 'Sistem ayarları izleniyor',
			'settings.themeDescription.light' => 'Her Zaman Açık Mod',
			'settings.themeDescription.dark' => 'Her Zaman Koyu Mod',
			'settings.fontScale' => 'Yazı Tipi Ölçeği',
			'settings.fontScaleOpts.smallestMinusMinus' => 'En Küçük--',
			'settings.fontScaleOpts.smallestMinus' => 'En Küçük-',
			'settings.fontScaleOpts.smallest' => 'En Küçük',
			'settings.fontScaleOpts.smaller' => 'Daha Küçük',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Daha Büyük',
			'settings.fontScaleOpts.largest' => 'En Büyük',
			'settings.fontScaleOpts.largestPlus' => 'En Büyük+',
			'settings.fontScaleOpts.largestPlusPlus' => 'En Büyük++',
			'settings.keepDeviceAwake.title' => 'Cihazı Uyanık Tut',
			'settings.keepDeviceAwake.descriptionOn' => 'Loglama ekranındayken veya senkronizasyon sürerken cihaz uyanık tutuluyor',
			'settings.keepDeviceAwake.descriptionOff' => 'Cihaz her zamanki gibi uykuya geçiyor',
			'settings.layoutDensity' => 'Düzen Yoğunluğu',
			'settings.layoutDensityOpts.auto' => 'Otomatik',
			'settings.layoutDensityOpts.densest' => 'En Sık',
			'settings.layoutDensityOpts.dense' => 'Sık',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Seyrek',
			'settings.layoutDensityOpts.sparsest' => 'En Seyrek',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'pencere çok kısa, ${effective} kullanılıyor',
			'settings.layoutDensityAtLimit' => 'en uçta',
			'settings.distanceUnits' => 'Mesafe Birimleri',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometre',
			'settings.distanceUnitsOpts.miles' => 'Mil',
			'settings.userInterface' => 'Kullanıcı Arayüzü',
			'settings.logging.title' => 'Loglama',
			'settings.logging.leftieMode.title' => 'Sol El Modu',
			'settings.logging.leftieMode.descriptionOn' => 'Solak kullanıcılar için düzen kullanılıyor',
			'settings.logging.leftieMode.descriptionOff' => 'Sağlak kullanıcılar için düzen kullanılıyor',
			'settings.logging.countryFlags.title' => 'Ülke Bayrakları',
			'settings.logging.countryFlags.dx' => 'Yalnızca DX QSO\'ları için göster',
			'settings.logging.countryFlags.all' => 'Tüm QSO\'lar için bayrak göster',
			'settings.logging.countryFlags.none' => 'Hiç bayrak gösterme',
			'settings.logging.countryFlagsDescription.dx' => 'Yalnızca DX QSO\'ları için bayraklar gösteriliyor',
			'settings.logging.countryFlagsDescription.all' => 'Tüm QSO\'lar için bayraklar gösteriliyor',
			'settings.logging.countryFlagsDescription.none' => 'Hiçbir bayrak gösterilmiyor',
			'settings.logging.suggestDefaultOperator.title' => 'Operatör Öner',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Operasyon farklı bir istasyon çağrı işaretiyle yapıldığında çağrı işaretiniz operatör olarak öneriliyor',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Siz doldurmadıkça operatör boş bırakılıyor',
			'settings.logging.showBearing.title' => 'Yönü Göster',
			'settings.logging.showBearing.descriptionOn' => 'İstasyona tahmini yön gösteriliyor',
			'settings.logging.showBearing.descriptionOff' => 'Yön bilgisi gösterilmiyor',
			'settings.logging.showReverseBearing.title' => 'Ters yönü de göster',
			'settings.logging.showReverseBearing.descriptionOn' => 'İstasyondan yön de "45° / 225°" şeklinde gösteriliyor',
			'settings.logging.showReverseBearing.descriptionOff' => 'Yalnızca istasyona yön gösteriliyor',
			'settings.logging.swapLoggingFields.title' => 'Loglama alanlarının yerini değiştir',
			'settings.logging.swapLoggingFields.oursFirst' => 'Önce bizimkiler',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Önce onlarınkiler',
			'settings.logging.swapLoggingFields.byStyle' => 'Run / S&P durumuna göre',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Her zaman önce bizim alanlarımız gösteriliyor',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Her zaman önce onların alanları gösteriliyor',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'S&P yaparken önce onların alanları gösteriliyor',
			'settings.logging.trackOpStyle.title' => 'Run / S&P çalışma stillerini takip et',
			'settings.logging.trackOpStyle.never' => 'Hiçbir zaman',
			'settings.logging.trackOpStyle.keyer' => 'Keyer kullanırken',
			'settings.logging.trackOpStyle.always' => 'Her zaman',
			'settings.logging.trackOpStyleDescription.never' => 'Run mı yoksa S&P mi yaptığınız takip edilmiyor',
			'settings.logging.trackOpStyleDescription.keyer' => 'Bir operasyonda keyer ile bir mesaj gönderdiğinizde veya Run ya da S&P\'yi kendiniz seçtiğinizde takip ediliyor',
			'settings.logging.trackOpStyleDescription.always' => 'Run mı yoksa S&P mi yaptığınız takip ediliyor ve her temasa kaydediliyor',
			'settings.logging.alwaysShowStyle.title' => 'Run/S&P göstergesini her zaman göster',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Run veya S&P yaparken gösteriliyor',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Yalnızca run yaparken gösteriliyor',
			'settings.logging.autoAdvanceFields.title' => 'Alanlarda Otomatik İlerleme',
			'settings.logging.autoAdvanceFields.description' => 'Değerin tamamı girildiğinde otomatik olarak ilerle, yalnızca bazı alanlarda (* ile işaretli)',
			'settings.logging.defaultReport.title' => 'Varsayılan rapor — Telefon',
			'settings.logging.defaultReport.description' => 'SSB, FM veya AM\'de gönderilen ya da alınan rapor boş bırakıldığında kullanılır',
			'settings.logging.defaultReportCW.title' => 'Varsayılan rapor — CW ve veri',
			'settings.logging.defaultReportCW.description' => 'CW, RTTY ve diğer veri modlarında gönderilen ya da alınan rapor boş bırakıldığında kullanılır',
			'settings.logging.invalidReport' => ({required Object example}) => 'Tam bir rapor değil: ${example} gibi rakamlarla girin',
			'settings.logging.defaultReportFT8.title' => 'Varsayılan rapor — FT8 ve zayıf sinyal modları',
			'settings.logging.defaultReportFT8.description' => 'FT8, FT4, JS8, Q65 ve JT modlarında gönderilen ya da alınan rapor boş bırakıldığında kullanılır',
			'settings.logging.numbersRow.title' => 'Sayılar Satırı',
			'settings.logging.numbersRow.description' => 'Loglama sırasında klavyenin üstünde bir sayı tuşları satırı göster',
			'settings.logging.numbersRowExtra.title' => 'Eğik çizgi ve nokta tuşu',
			'settings.logging.numbersRowExtra.description' => 'Bağlama göre bir tuş ekler: çağrı işaretleri için “/”, sayılar için “.”',
			'settings.logging.numbersRowVibrate.title' => 'Tuşa basınca titreşim',
			'settings.logging.numbersRowVibrate.description' => 'Bir sayı tuşuna dokunduğunuzda dokunsal geri bildirim',
			'settings.logging.bands' => 'Tercih Edilen Bantlar',
			'settings.logging.modes' => 'Tercih Edilen Modlar',
			'settings.catServer.title' => 'CAT Sunucusu',
			'settings.catServer.description' => 'Diğer uygulamaların (WSJT-X, log programları vb.) telsizi Ham2K Power Logger üzerinden kontrol etmesine izin verir.',
			'settings.catServer.protocol' => 'Protokol',
			'settings.catServer.protocolOpts.off' => 'Devre Dışı',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Açık erişim',
			'settings.catServer.openAccessOn' => 'Yerel ağdaki herhangi bir bilgisayar bağlanabilir.',
			'settings.catServer.openAccessOff' => 'Yalnızca bu bilgisayardaki uygulamalar bağlanabilir.',
			'settings.catServer.allowTransmit' => 'Uygulamaların gönderime geçmesine izin ver',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Uygulamalar telsizin PTT\'sine her seferinde en fazla ${minutes} dakika basabilir.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Yerel ağdaki herhangi bir bilgisayardaki uygulamalar telsizin PTT\'sine her seferinde en fazla ${minutes} dakika basabilir.',
			'settings.catServer.allowTransmitOff' => 'Uygulamalar telsizi anahtarlayamaz. VOX\'u veya kendi PTT düzeneklerini kullanın.',
			'settings.catServer.allowTransmitUnsupported' => 'Ana VFO telsizi Ham2K Power Logger\'dan anahtarlanamıyor, bu yüzden uygulamalar onun üzerinden gönderime geçemez.',
			'settings.catServer.off' => 'Kapalı.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol} başlatılıyor…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol}, ${port} portunda. Bağlı istemciler: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol}, ${port} portunda, ancak bağlı bir Ana VFO telsizi yok.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol}, ${port} portunu dinleyemiyor: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinleyemiyor: başka bir program onu kullanıyor, çoğu zaman ${protocol} programının kendisi. O programı kapatın veya başka bir port seçin.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinleyemiyor: bu bilgisayar buna izin vermiyor. 1024\'ün üzerinde bir port seçin.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol}, ${port} portunu dinlemeyi bıraktı. Tekrar deneniyor…',
			'settings.cluster.title' => 'DX Cluster',
			'settings.cluster.description' => 'Uzantıların operatör olarak giriş yapıp spot gönderdiği ve spot okuduğu sunucu.',
			'settings.cluster.connect' => 'Cluster\'a bağlan',
			'settings.cluster.connectOn' => 'Uzantılar gerektiğinde cluster\'a bağlanıyor',
			'settings.cluster.connectOff' => 'Hiçbir şey cluster\'a bağlanmıyor',
			'settings.cluster.nodeFilters' => 'Cluster\'da filtre ayarla',
			'settings.cluster.nodeFiltersOn' => 'Uzantılar cluster\'ın size gönderdiklerini daraltıyor, diğer cluster programlarınız için de',
			'settings.cluster.nodeFiltersOff' => 'Cluster, çağrınız için filtrelerinin izin verdiği her şeyi gönderiyor',
			'settings.cluster.console' => 'Konsolu Göster',
			'settings.cluster.consoleDescription' => 'Cluster\'ın gönderdikleri ve komut yazmak için bir yer',
			'settings.cluster.consoleTitle' => 'Cluster Konsolu',
			'settings.cluster.consoleConnect' => 'Bağlan',
			'settings.cluster.consoleDisconnect' => 'Bağlantıyı Kes',
			'settings.cluster.consoleCommand' => 'Komut',
			'settings.cluster.consoleEmpty' => 'Henüz bir şey yok. Bağlanın ya da bir uzantının cluster\'ı kullanmasını bekleyin.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Yeniden gönderiliyor: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Gönderilmedi: ${command} (${reason})',
			'settings.cluster.server' => 'Cluster Sunucusu',
			'settings.cluster.selectServer' => 'Sunucu Seç',
			'settings.cluster.serverOther' => 'Diğer',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Henüz sunucu girilmedi, bu yüzden spotlar ${node} sunucusuna gidiyor',
			'settings.cluster.customHost' => 'Sunucu',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Şifre',
			'settings.cluster.passwordDescription' => 'Yalnızca gerekiyorsa',
			'settings.cluster.passwordStored' => ({required Object node}) => '${node} için kayıtlı şifre var',
			'settings.cluster.scrollback' => 'Saklanan satır',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} satır',
			'settings.cluster.connection' => 'Bağlantı',
			'settings.cluster.statusIdle' => 'Bağlı değil. Bir uzantı gerektirdiğinde bağlanır. Test etmek için dokunun.',
			'settings.cluster.statusConnecting' => ({required Object node}) => '${node} sunucusuna bağlanıyor…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => '${node} sunucusuna ${call} olarak bağlı.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => '${node} sunucusuna bağlanılamadı: ${reason}',
			'settings.cluster.statusUnsupported' => 'Web sürümünde kullanılamaz.',
			'settings.cluster.statusOff' => 'Kapalı. Kullanmak için Cluster\'a bağlan seçeneğini açın.',
			'settings.cluster.errors.noCall' => 'giriş yapmak için operatör çağrı işareti yok',
			'settings.cluster.errors.connectFailed' => 'sunucuya ulaşılamadı',
			'settings.cluster.errors.needsPassword' => 'sunucu şifre istiyor, ancak kayıtlı şifre yok',
			'settings.cluster.errors.loginFailed' => 'sunucu girişi kabul etmedi',
			'settings.cluster.errors.disconnected' => 'sunucu bağlantıyı kapattı',
			'settings.cluster.errors.timeout' => 'sunucu yanıt vermedi',
			'settings.cluster.errors.off' => 'Cluster\'a bağlan kapalı',
			'settings.spotting.title' => 'Spotlama',
			'settings.spotting.respotInterval' => 'Otomatik yeniden spotlama aralığı',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} dk',
			'settings.spotting.autoRespotByDefault' => 'Varsayılan olarak otomatik yeniden spotla',
			'settings.spotting.autoRespotByDefaultOn' => 'Herhangi bir spot gönderildikten sonra otomatik yeniden spotlama etkinleştiriliyor',
			'settings.spotting.autoRespotByDefaultOff' => 'Otomatik yeniden spotlamayı etkinleştirmek için kullanıcının işlem yapması gerekiyor',
			'settings.spotting.pulseBeforeRespot' => 'Her otomatik yeniden spotlamadan önce yanıp sön',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Spotlama etiketi her yeniden spotlamadan önceki ${seconds} saniye boyunca mavi yanıp sönüyor',
			'settings.spotting.pulseBeforeRespotOff' => 'Otomatik yeniden spotlamadan önce yanıp sönme yok',
			'settings.spotting.localSpots' => 'Yerel spotları etkinleştir',
			'settings.spotting.localSpotsDescription' => 'Duyduğunuz çağrıları spot listesine kaydeder',
			'settings.spotting.destinations' => 'Hedefler',
			'settings.spotting.destinationAll' => 'Tüm spotlar',
			'settings.spotting.destinationQrvQrt' => 'Yalnızca QRV ve QRT',
			'settings.spotting.destinationExceptAuto' => 'Otomatik yeniden spotlar hariç tümü',
			'settings.spotting.destinationNone' => 'Spot gönderme',
			'settings.radio.title' => 'CAT Kontrolü',
			'settings.radio.loggingAndCat' => 'Loglama & CAT',
			'settings.radio.tuningSection' => 'Frekans Ayarı',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Hizmetler',
			'settings.radio.stationConfigurationSection' => 'İstasyon Yapılandırması',
			'settings.radio.moreSettings' => 'Diğer istasyon yapılandırma ayarları',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'PTT\'yi Klavyeyle Kontrol Et',
			'settings.radio.pttKey.modes.off' => 'Hayır',
			'settings.radio.pttKey.modes.toggle' => 'Aç/Kapat',
			'settings.radio.pttKey.modes.hold' => 'Basılı Tut',
			'settings.radio.pttKey.descriptions.off' => 'Klavye telsizi anahtarlamaz.',
			'settings.radio.pttKey.descriptions.toggle' => 'Telefon modlarında PTT tuşu telsizi anahtarlar, tekrar basıldığında bırakır. Bir dakika sonra kendiliğinden bırakır.',
			'settings.radio.pttKey.descriptions.hold' => 'Telefon modlarında telsiz, PTT tuşu basılı tutulduğu sürece en fazla bir dakika gönderme yapar.',
			'settings.radio.pttKey.key' => 'PTT Tuşu',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Gönderimde',
			'settings.radio.smartVfoSnap.title' => 'Akıllı VFO Yuvarlama',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Düğmeyi çevirmeyi bıraktığınızda frekans makul bir adıma yuvarlanıyor. Yalnızca ses modlarında.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Frekans tam olarak ayarladığınız yerde bırakılıyor.',
			'settings.radio.snapDebounce.title' => 'Akıllı Yuvarlama: Bekleme süresi',
			'settings.radio.snapDebounce.description' => 'Frekans yuvarlanmadan önce düğmenin ne kadar süre durması gerektiği. Kısa olursa anında hissedilir; uzun olursa yavaş bir harekete yer bırakır.',
			'settings.radio.snapLongMove.title' => 'Akıllı Yuvarlama: Uzun hareket',
			'settings.radio.snapLongMove.description' => 'En az bu kadar hareket ederseniz, ne kadar yavaş bitirirseniz bitirin frekans tam bir kHz\'e yuvarlanır.',
			'settings.radio.snapMinMove.title' => 'Akıllı Yuvarlama: En küçük hareket',
			'settings.radio.snapMinMove.description' => 'Bundan daha az hareket ederseniz frekans yuvarlanmaz, böylece hassas ayar olduğu gibi kalır.',
			'settings.radio.snapMinSpeed.title' => 'Akıllı Yuvarlama: En yavaş hareket',
			'settings.radio.snapMinSpeed.description' => 'Düğmeyi bundan daha yavaş çevirirseniz, uzun bir hareket olmadıkça frekans yuvarlanmaz.',
			'settings.radio.enterSends.pillOff' => 'ESM Kapalı',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter mesaj gönderir',
			'settings.radio.enterSends.off' => 'Kapalı',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter Mesaj Gönderir: ${state}. Değiştirmek için dokunun.',
			'settings.radio.keyerSpeed.title' => 'Keyer hızı',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CW Keyer Mesajları',
			'settings.radio.cwMessages.notSupported' => 'Bu telsiz CW anahtarlamayı desteklemiyor',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Mesaj ${n}',
			'settings.radio.cwMessages.labelField' => 'Etiket',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'F${n} etiketi',
			'settings.radio.cwMessages.details' => 'Ayrıntılar',
			'settings.radio.cwMessages.empty' => '(boş)',
			'settings.radio.cwMessages.sets' => 'Mesaj Seti',
			'settings.radio.cwMessages.setDefault' => 'Varsayılan',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM Mesajları',
			'settings.radio.cwMessages.setSaved' => 'Mesajlarım',
			'settings.radio.cwMessages.setsTitle' => 'CW Mesaj Setleri',
			'settings.radio.cwMessages.manageSets' => 'CW Setlerini Yönet…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K CW mesaj seti',
			'settings.radio.cwMessages.fileStem' => 'CW Mesajları',
			'settings.radio.cwMessages.repeat' => 'Mesaj 1\'i Tekrarla',
			'settings.radio.cwMessages.repeatShort' => 'M1\'i Tekrarla',
			'settings.radio.cwMessages.cooldown' => 'Tekrar öncesi bekleme',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} saniye',
			'settings.radio.cwMessages.repeatWait' => 'Tekrarlanıyor',
			'settings.radio.cwMessages.keyboard' => 'Göndermek için yazın',
			'settings.radio.cwMessages.keyboardField' => 'Göndermek için yazın',
			'settings.radio.cwMessages.help' => 'Yardım',
			'settings.radio.cwMessages.helpTitle' => 'CW Mesajları Yazma',
			'settings.radio.cwMessages.helpIntro' => 'Mesajlar aşağıdaki değerlerle şablonlar kullanabilir:',
			'settings.radio.cwMessages.helpOpCall' => 'Çağrı işaretiniz',
			'settings.radio.cwMessages.helpQsoCall' => 'Karşı tarafın çağrı işareti — bir // yığınında, loglanacak çağrı',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Geçerli bir çağrı varsa karşı tarafın çağrı işareti; kısmi çağrıda boş',
			'settings.radio.cwMessages.helpQsoPartial' => 'Kısmi bir çağrı; tam ve geçerli bir çağrı varsa boş',
			'settings.radio.cwMessages.helpQsoNextCall' => 'Bir // yığınında, geçerli tam bir çağrı varsa sıradaki loglama için seçilecek çağrı',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'Bir // yığınında, mevcut temas loglandıktan sonraki kısmi çağrı',
			'settings.radio.cwMessages.helpQsoName' => 'Karşı tarafın adı; yazıldığı gibi, yoksa sorgudan',
			'settings.radio.cwMessages.helpQsoState' => 'Karşı tarafın eyaleti; yazıldığı gibi, yoksa sorgudan',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Başka bir mesajın içinde, gönderileceği haliyle Mesaj 1. 1\'den 8\'e kadar olan mesajlar için geçerlidir',
			'settings.radio.cwMessages.helpQsoRst' => 'Gönderdiğiniz rapor',
			'settings.radio.cwMessages.helpQsoSerial' => 'Seri numarası gönderilen bir yarışmada seri numaranız',
			'settings.radio.cwMessages.helpPad' => 'O kadar haneye sıfırla tamamlar: 7, 007 olarak gönderilir',
			'settings.radio.cwMessages.helpCut' => 'Kısaltılmış rakamlar, 0 için T ve 9 için N: 599, 5NN olarak gönderilir',
			'settings.radio.cwMessages.helpCutDigits' => 'Kısaltılacak rakamları tırnak içinde seçer — 0 T, 1 A, 5 E, 9 N olur',
			'settings.radio.cwMessages.helpFullExample' => 'Tam örnek:',
			'settings.radio.cwMessages.helpExample' => 'W1AW 5NN TT7 gönderir',
			'settings.radio.cwMessages.helpEsmIntro' => 'Enter Mesaj Gönderir açıkken Enter, N1MM\'deki gibi mesajları fonksiyon tuşlarına göre gönderir. ESM Mesajları seti şunlarla başlar:',
			'settings.radio.cwMessages.helpEsmCq' => 'Run modunda, çağrı alanı boşken Enter CQ çağırır',
			'settings.radio.cwMessages.helpEsmExchange' => 'Değişiminiz: Run modunda karşı tarafın çağrısından sonra, S&P\'de onlar cevap verdikten sonra',
			'settings.radio.cwMessages.helpEsmThanks' => 'Teşekkür, temas loglandıktan sonra: qso loglanan temas, next ise sıradaki temastır',
			'settings.radio.cwMessages.helpEsmMyCall' => 'S&P\'de, cevap verdiğiniz istasyona çağrınız',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Run modunda, değişiminizden önce karşı tarafın çağrısı',
			'settings.radio.cwMessages.helpEsmAgain' => 'Değişimlerinden hiçbir şey alınamadığında tekrar sorar',
			'settings.radio.cwMessages.helpEsmStackThanks' => '// yığınları için önerilen F3: teşekkür eder, ardından yığındaki sıradaki istasyonu çağırıp değişiminizi gönderir ya da kısmi çağrıyı geri sorar (TU KR?); yığında kimse kalmadıysa yalnızca TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Ses',
			'settings.radio.voiceMessages.title' => 'Telefon Keyer Mesajları',
			'settings.radio.voiceMessages.notSupported' => 'Bu telsiz Telefon mesajlarını desteklemiyor',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Mesaj ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Ses hafızası ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etiket',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Ses hafızası ${n} etiketi',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} sn',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Boş',
			'settings.radio.voiceMessages.notMeasured' => 'Uzunluk bilinmiyor',
			'settings.radio.voiceMessages.recordButton' => 'Kaydet',
			'settings.radio.voiceMessages.stopButton' => 'Durdur',
			'settings.radio.voiceMessages.repeat' => 'Mesaj 1\'i Tekrarla',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => '${model} Notları:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Bu hafızalar ${device} cihazındaki telsizde. Adları ve uzunlukları o cihaza ait.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Telsizde kayıtlı; telsizin diğer istemcileri de onu orada görür.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Telsizde [REC] göstergesini bekleyin, ardından PTT düğmesini basılı tutup mesajınızı kaydedin. İstenmeyen tıklamaları önlemek için PTT\'yi bırakmadan önce uygulamadaki Durdur düğmesine basarak kaydı bitirin.',
			'settings.radio.voiceMessages.recordHelpFt891' => '[REC] göstergesinin en az dört kez yanıp sönmesini bekleyin, ardından PTT düğmesini basılı tutup mesajınızı kaydedin. İstenmeyen tıklamaları önlemek için PTT\'yi bırakmadan önce uygulamadaki Durdur düğmesine basarak kaydı bitirin.',
			'settings.radio.voiceMessages.recordHelpK3' => 'MIC kazancını ses tepelerinde 5 ALC çubuğu gösterecek şekilde ayarlayın. REC\'e basın (asla PTT\'ye değil), ardından M1–M4\'ten birine basın, konuşun ve durdurmak için yine REC\'e basın. Telsizin iki bankası arasında geçiş yapmak için REC\'i basılı tutun.',
			'settings.radio.voiceMessages.pill' => 'Ses',
			'settings.radio.voiceMessages.play' => ({required Object n}) => '${n} numaralı hafızayı oynat',
			'settings.radio.voiceMessages.stop' => 'Durdur',
			'settings.radio.voiceMessages.record' => ({required Object n}) => '${n} numaralı hafızayı kaydet',
			'settings.radio.voiceMessages.stopRecording' => 'Kaydı durdur',
			'settings.radio.voiceMessages.playing' => 'Oynatılıyor…',
			'settings.radio.voiceMessages.recording' => 'Kaydediliyor…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => '${label} kaydediliyor',
			'settings.radio.voiceMessages.doubtful' => 'Telsiz bunu oynattı mı? Hemen boşta olduğunu bildirdi.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Hafızaları telsizin kendisinde kaydetmeniz gerekir.',
			'settings.radio.voiceMessages.sets' => 'Mesaj Seti',
			'settings.radio.voiceMessages.soundFilesSet' => 'Bu bilgisayardaki ses dosyaları',
			'settings.radio.voiceMessages.openFileButton' => 'Dosya Aç',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '${name} ve kayıtları silinsin mi? Bu işlem geri alınamaz.',
			'settings.radio.voiceMessages.setsTitle' => 'Ses Mesajı Setleri',
			'settings.radio.voiceMessages.manageSets' => 'Ses Setlerini Yönet…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K ses mesajı seti',
			'settings.radio.voiceMessages.fileStem' => 'Ses Mesajları',
			'settings.radio.voiceMessages.output' => 'Ses çıkışı',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Telsiz ${radio} için ses çıkışı',
			'settings.radio.voiceMessages.input' => 'Kayıt kaynağı',
			'settings.radio.voiceMessages.outputRadio' => 'Ağ üzerinden telsize gönder',
			'settings.radio.voiceMessages.inputDefault' => 'Sistem varsayılanı',
			'settings.radio.voiceMessages.pickDevice' => 'Bir ses cihazı seçin',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (bağlı değil)',
			'settings.radio.voiceMessages.lead' => 'TX başlangıç gecikmesi',
			'settings.radio.voiceMessages.tail' => 'TX bitiş gecikmesi',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Dinle',
			'settings.radio.voiceMessages.notRecorded' => 'Kaydedilmedi',
			'settings.radio.voiceMessages.unplayable' => 'Bu dosya oynatılamıyor',
			'settings.radio.voiceMessages.problemNoOutput' => 'Bir mesaj oynatmadan önce telsizi besleyen ses cihazını seçin.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Telsizi besleyen ses cihazı bağlı değil.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Kayıt cihazı bağlı değil.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Ses cihazı açılamadı.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Bu mesajın henüz kaydı yok.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Kayıt cihazı hiç ses almadı, bu yüzden mesaj olduğu gibi bırakıldı. Girişi ve uygulamanın mikrofonu kullanma izni olduğunu kontrol edin.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Telsiz şu anda uygulamadan ses almıyor. Bunun için telsize ağ bağlantısı gerekir.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Telsiz gönderim sesini uygulamaya geçirmedi, bu yüzden mesaj durdu. Telsizi uygulamanın sesini gönderecek şekilde ayarlayın.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Bu telsiz CAT üzerinden anahtarlanamıyor, bu yüzden bilgisayar ona mesaj oynatamaz.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Bu mesajın dosyası uygulamanın oynatabildiği bir ses dosyası değil. WAV, FLAC veya MP3 dosyası kullanın ya da yeniden kaydedin.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Kayıt yarıda kesildi, bu yüzden mesaj olduğu gibi bırakıldı. Kayıt cihazının hâlâ bağlı olduğunu ve diskte yer olduğunu kontrol edin.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Kayıt mesajın yerine kaydedilemedi, bu yüzden mesaj olduğu gibi bırakıldı.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Bu mesaj, kaydetmediğiniz sözcükleri gerektiriyor: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Bu mesajın şablonunda bir sorun var: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Kendi sözcüklerinizle söylenen mesajlar, söylenecek bir temasın olduğu bir operasyonda veya Avlama\'da oynatılır.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Bu mesaj bu temas için hiçbir şey söylemiyor.',
			'settings.radio.voiceMessages.templateField' => 'Kendi sözcüklerimle söyle',
			'settings.radio.voiceMessages.templateHelp' => 'Kaydı oynatmak için boş bırakın. Aksi halde mesaj, her temas için doldurularak, kaydettiğiniz sözcüklerle ve şu değerlerle söylenir:',
			'settings.radio.voiceMessages.help' => 'Yardım',
			'settings.radio.voiceMessages.helpTitle' => 'Mesajları Kendi Sözcüklerinizle Söylemek',
			'settings.radio.voiceMessages.helpFullExample' => 'Tam bir mesaj:',
			'settings.radio.voiceMessages.helpExample' => 'Karşı tarafın çağrısı, raporu ve sizin “QSL?” kaydınız',
			'settings.radio.voiceMessages.playOnRadio' => 'Telsizde Oynat',
			'settings.radio.voiceMessages.templateHelpCall' => 'Onların çağrısı',
			'settings.radio.voiceMessages.templateHelpReport' => 'Onlara verdiğiniz rapor',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Mesaj 2\'nin kaydı, kaydedildiği gibi oynatılır',
			'settings.radio.voiceMessages.voiced' => 'Kendi sözcüklerinizle söylenir',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Söylenecek: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Henüz kaydedilmedi: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Ne söyleyeceğini görmek için bir operasyon açın.',
			'settings.radio.voiceMessages.wordsDescription' => 'Çağrılar, sayılar ve daha fazlası için kendi sesinizi kullanın.',
			'settings.radio.voiceWords.title' => 'Sözcük Kayıtları',
			'settings.radio.voiceWords.callField' => 'Operatör için sözcükler',
			'settings.radio.voiceWords.intro' => 'Her sözcüğü veya sayıyı, bir çağrı işaretinde söylediğiniz gibi hızlıca art arda üç kez kaydedin. Daha uzun ifadeler yalnızca bir kez kaydedilir. En fazla beşe kadar ek okuma kaydedebilirsiniz; mesajlar bunları karıştırır, böylece hiçbir zaman iki kez aynı duyulmaz.',
			'settings.radio.voiceWords.recordAnother' => 'Bir Tane Daha Kaydet',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Kayıt ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'İlk tekrar ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Orta tekrar ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Son tekrar ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Kaydı sil',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => '“${word}” sözcüğünün bu kaydı silinsin mi?',
			'settings.radio.voiceWords.recordAll' => 'Tümünü Kaydet',
			'settings.radio.voiceWords.deleteAll' => 'Tümünü Sil',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => '${call} için tüm kayıtlar silinsin mi?',
			'settings.radio.voiceWords.recordAllIntro' => 'Her birini havada söylediğiniz gibi okuyun, sonra durun. Söylediğiniz her sözcük ayrı ayrı geri oynatılır: kabul edip sonrakine geçin ya da yeniden kaydedin.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object total, required Object missing}) => 'Set ${n}: ${total} kayıttan ${missing} tanesi daha kaydedilecek',
			'settings.radio.voiceWords.recordAllDone' => 'Her sözcüğün her tekrarından beşi de kaydedildi.',
			'settings.radio.voiceWords.reRecord' => 'Yeniden kaydet (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Sonraki (Boşluk)',
			'settings.radio.voiceWords.recordSpace' => 'Kaydet (Boşluk)',
			'settings.radio.voiceWords.stopSpace' => 'Durdur (Boşluk)',
			'settings.radio.voiceWords.skip' => 'Atla',
			'settings.radio.voiceWords.splitWordCount' => 'İçindeki her sözcük bulunamadı. Biraz daha net bir şekilde tekrar okuyun.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => '“${word} ${word} ${word}” deyin, sonra Durdur\'a basın.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => '“${words}” deyin, sonra Durdur\'a basın.',
			'settings.radio.voiceWords.notRecorded' => 'Kaydedilmedi',
			'settings.radio.voiceWords.addPhrase' => 'İfade Ekle',
			'settings.radio.voiceWords.phraseField' => 'İfade, bir mesajda yazdığınız gibi',
			'settings.radio.voiceWords.deletePhrase' => 'İfadeyi sil',
			'settings.radio.voiceWords.tryField' => 'Söylemeyi dene',
			'settings.radio.voiceWords.pauseLetters' => 'Harfler arası duraklama',
			'settings.radio.voiceWords.pauseWords' => 'Sözcükler arası duraklama',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Hız',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Gelişmiş Ayarlar',
			'settings.radio.voiceWords.splitSilent' => 'Kayıtta hiçbir şey duyulmadı.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Üç tekrar bulunamadı. Sözcüğü art arda üç kez söyleyip tekrar deneyin.',
			'settings.radio.voiceWords.splitLineCount' => 'Okumada her sözcük bulunamadı. Her birini, sözcükler arasında bir nefes alarak üç kez okuyun.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Sözcükler birbirinden ayırt edilemedi. Sözcükler arasında daha uzun bir nefes bırakın.',
			'settings.radio.avoidZeroBeat.title' => 'Spotlarda Sıfır Vuruştan Kaçın',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Bağlı bir telsiz varken CW spotunun birkaç Hz yanına ayarlanıyor; böylece ona cevap veren herkes aynı notadan çağırmıyor.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Tam olarak spotlanan frekansa ayarlanıyor.',
			'settings.radio.zeroBeatRange.title' => 'Sıfır Vuruş: Kaçınma aralığı',
			'settings.radio.zeroBeatRange.description' => 'Spotlanan frekansın her iki yanında ne kadar uzağa ayarlanacağı. Kayma hiçbir zaman sıfıra yakın olmaz — o yine sıfır vuruş olurdu.',
			'settings.help.title' => 'Yardım & Kaynaklar',
			'settings.help.description' => 'Topluluk ve destek',
			'settings.help.forums' => 'Ham2K Forumları',
			'settings.help.forumsDescription' => 'Yardım bulun, geri bildirim verin, fikirleri tartışın…',
			'settings.help.chat' => 'Ham2K Sohbeti',
			'settings.help.chatDescription' => 'Çevrimiçi topluluğumuz için Discord sunucusu',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videolar ve canlı yayınlar',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Çünkü fotoğrafın fazlası olmaz…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Haber ve güncellemeler için bizi takip edin',
			'settings.help.contact' => 'İletişim',
			'settings.help.contactDescription' => 'help@ham2k.com — ama önce Forumları veya Sohbet\'i deneyin!',
			'settings.exports.title' => 'Dışa & İçe Aktarma',
			'settings.exports.fileOptions' => 'Dosya Dışa Aktarma Seçenekleri',
			'settings.exports.services' => 'Hizmetler',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Asistanlar',
			'settings.assistants.on' => 'Bir operasyon açıkken izliyor',
			'settings.assistants.off' => 'Kapalı',
			'settings.assistants.connectedApps' => 'Bağlı Uygulamalar',
			'settings.assistants.connectedAppsHint' => 'Bu bilgisayardaki Claude veya Gemini gibi ajan uygulamaları, onayınızla halo-mcp komutu üzerinden Ham2K Power Logger\'a bağlanabilir.',
			'settings.assistants.setupCommand' => 'halo-mcp komutu',
			'settings.assistants.setupClaudeCode' => 'Claude Code\'a Ekle',
			'settings.assistants.setupOtherApps' => 'Başka bir ajan uygulamasına ekle',
			'settings.assistants.setupOtherAppsDescription' => 'Claude Desktop, Cursor, Gemini CLI ve diğerlerinin okuduğu mcpServers girdisini kopyalar',
			'settings.assistants.setupCopied' => 'Panoya kopyalandı',
			'settings.assistants.setupNoCommand' => 'Bu Ham2K Power Logger build\'i halo-mcp komutunu içermiyor.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger geçici bir konumdan çalışıyor. Bir ajan uygulamasını kurmak için onu Uygulamalar klasörünüze taşıyın ve oradan açın.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => '${port} portunu başka bir program kullanıyor ya da sistem onu ayırmış, bu yüzden ajan uygulamaları bağlanamıyor.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger ${port} portunu dinleyemedi, bu yüzden ajan uygulamaları bağlanamıyor. Denemeye devam ediyor.',
			'settings.assistants.appWatch' => 'Yalnızca izle',
			'settings.assistants.appChange' => 'İzle ve değişiklik yap',
			'settings.assistants.appRemove' => 'Kaldır',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · şu an bağlı',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, ${launcher} tarafından başlatıldı',
			'settings.agentLink.title' => ({required Object name}) => '${name} uygulamasına izin verilsin mi?',
			'settings.agentLink.body' => ({required Object name}) => '${name} uygulaması Ham2K Power Logger\'ı kullanmak istiyor.',
			'settings.agentLink.bodyLauncher' => ({required Object launcher, required Object name}) => '${launcher} tarafından başlatılan ${name} uygulaması Ham2K Power Logger\'ı kullanmak istiyor.',
			'settings.agentLink.watch' => 'İzle',
			'settings.agentLink.watchDetail' => 'Operasyonlarınızı ve QSO\'larını, spotları, telsizi ve ekipmanınızı okur, loglarken yaptıklarınızı izler ve mesaj gösterir.',
			'settings.agentLink.change' => 'Değişiklik yap',
			'settings.agentLink.changeDetail' => 'QSO\'yu doldurur, spotları işaretler, telsizi ve ekipmanı kontrol eder, ayarları ve düzenleri değiştirir.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} beklemeyi bıraktı. İzin verirseniz bir sonraki bağlanışında içeri alınır.',
			'settings.agentLink.warning' => 'Yalnızca kendi başlattığınız bir uygulamaya izin verin. Ad, uygulamanın kendi beyanıdır; ne yapabileceğini Ayarlar\'da, Bağlı Uygulamalar altında değiştirebilir veya kaldırabilirsiniz.',
			'settings.agentLink.deny' => 'İzin Verme',
			'settings.agentLink.allow' => 'İzin Ver',
			'settings.extensionSections.activities' => 'Aktiviteler',
			'settings.extensionSections.hunting' => 'Avlama',
			'settings.extensionSections.contests' => 'Yarışmalar',
			'settings.extensionSections.lookups' => 'Sorgular',
			'settings.extensionSections.dashboard' => 'Gösterge Paneli',
			'settings.map.title' => 'Haritalar',
			'settings.map.style.title' => 'Harita Stili',
			'settings.map.showCallsigns.title' => 'Çağrı İşaretlerini Göster',
			'settings.map.showCallsigns.description' => 'Her temas, bandının renginde, çağrı işaretini taşıyan bir etiket olarak gösterilir',
			'settings.map.showGrayline.title' => 'Grayline\'ı Göster',
			'settings.map.showGrayline.description' => 'Dünya\'nın gece tarafını gölgeler, alacakaranlığı geçişli olarak gösterir',
			'settings.map.movement.title' => 'Harita Hareketleri',
			'settings.map.movement.zoomLine' => 'Mevcut QSO çizgisine yakınlaştır',
			'settings.map.movement.zoomLocation' => 'Mevcut QSO konumuna yakınlaştır',
			'settings.map.movement.centerLine' => 'Mevcut QSO çizgisini ortala',
			'settings.map.movement.centerLocation' => 'Mevcut QSO konumunu ortala',
			'settings.map.movement.none' => 'Harita görünümünü değiştirme',
			'settings.map.framing.title' => 'Harita Çerçeveleme',
			'settings.map.framing.allQsos' => 'Tüm QSO\'ları gösterecek şekilde çerçevele',
			'settings.map.framing.country' => 'Ülkemize sığacak şekilde çerçevele',
			'settings.map.framing.continent' => 'Kıtamıza sığacak şekilde çerçevele',
			'settings.map.framing.world' => 'Tüm dünyayı çerçevele',
			'settings.map.framing.none' => 'Harita görünümünü değiştirme',
			'settings.map.styleOpts.automatic' => 'Otomatik',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Entegrasyonlar',
			'settings.linkSenders.title' => 'Diğer Uygulamalardan Gelen Bağlantılar',
			'settings.linkSenders.unknownSender' => 'Diğer tüm uygulamalar',
			'settings.linkSenders.allowed' => 'İzin verildi',
			'settings.linkSenders.denied' => 'Reddedildi',
			'settings.linkSenders.remove' => 'Kaldır',
			'settings.privacy.title' => 'Gizlilik',
			'settings.privacy.shareAppData.title' => 'Uygulama kullanım verilerini paylaş',
			'settings.privacy.shareAppData.descriptionOn' => 'Uygulamayı geliştirmemize yardımcı olmak için kullanım, yapılandırma, çökme ve performans verileri paylaşılıyor',
			'settings.privacy.shareAppData.descriptionOff' => 'Uygulama kullanım verileri gizli tutuluyor.\nHam2K ekibi çökme ya da diğer sorunları tespit edemez.',
			'settings.privacy.shareOpData.title' => 'Operasyon verilerini paylaş',
			'settings.privacy.shareOpData.descriptionOn' => 'Bazı operasyon verileri herkese açık olarak ve diğer kullanıcılarla paylaşılıyor',
			'settings.privacy.shareOpData.descriptionOff' => 'Operasyon verileri gizli tutuluyor',
			'settings.privacy.privacyPolicy' => 'Gizlilik Politikası',
			'settings.privacy.termsOfService' => 'Hizmet Şartları',
			'settings.operatorCall' => 'Operatör Çağrı İşareti',
			'settings.sync.title' => 'Bulut Senkronizasyonu',
			'settings.sync.moreSettings' => 'Diğer senkronizasyon ayarları',
			'settings.sync.enable' => 'Senkronizasyonu Etkinleştir',
			'settings.sync.deviceKey' => 'Cihaz Anahtarı',
			'settings.peers.title' => 'Diğer Cihazlar',
			'settings.peers.enable' => 'Diğer cihazlara bağlan',
			'settings.peers.enableDescription' => 'Yerel ağ üzerinden diğer cihazlarla operasyon, loglama, CAT ve GPS paylaşımına izin verir',
			'settings.peers.bleEnable' => 'Bluetooth ile bağlan',
			'settings.peers.bleDescription' => 'Yerel ağ olmasa bile bağlanmak için Bluetooth LE kullanır',
			'settings.peers.thisDevice' => 'Bu Cihaz',
			'settings.peers.deviceName' => 'Ad',
			'settings.peers.deviceNameHint' => 'Bu cihazın diğer cihazlarda nasıl göründüğü',
			'settings.peers.pairedDevices' => 'Eşleştirilmiş Cihazlar',
			'settings.peers.noPairedDevices' => 'Henüz eşleştirilmiş cihaz yok. Eşleştirmek için bu ayarı bu ağdaki başka bir cihazda da açın.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Eşleştirilmiş cihazlarınız okunamıyor: ${error}',
			'settings.peers.nearby' => 'Yakındakiler',
			'settings.peers.connected' => 'Bağlı',
			'settings.peers.viaBluetooth' => 'Bluetooth üzerinden',
			'settings.peers.connecting' => 'Bağlanıyor…',
			'settings.peers.syncing' => 'Senkronize ediliyor…',
			'settings.peers.waitingForThem' => 'Diğer cihaz bekleniyor',
			'settings.peers.notConnected' => 'Bağlı değil',
			'settings.peers.wantsToPair' => 'bu operasyonu paylaşmak istiyor',
			'settings.peers.allow' => 'İzin Ver',
			'settings.peers.link' => 'Eşleştir',
			'settings.peers.reject' => 'Reddet',
			'settings.peers.forget' => 'Unut',
			'settings.peers.forgetTitle' => ({required Object name}) => '${name} unutulsun mu?',
			'settings.peers.forgetBody' => 'Bu cihazla senkronizasyon durur. Daha sonra yeniden izin verebilirsiniz; önceden loglanmış temaslar korunur.',
			'settings.peers.pairTitle' => ({required Object name}) => '${name} ile Eşleştir',
			'settings.peers.pairBody' => 'Bu cihaz yerel ağınızda ve bağlanmak istiyor.',
			'settings.peers.pairBodyBle' => 'Bu cihaz yakında ve Bluetooth LE üzerinden bağlanmak istiyor.',
			'settings.peers.pairIdLabel' => 'Cihaz Kimliği',
			'settings.peers.pairWarning' => 'Yalnızca tanıdığınız cihazlarla eşleştirin. Bu ağdaki herhangi bir cihaz istek gönderebilir.',
			'settings.peers.pairWarningBle' => 'Yalnızca tanıdığınız cihazlarla eşleştirin. Yakındaki herhangi bir cihaz istek gönderebilir.',
			'settings.peers.problem' => ({required Object error}) => 'Yerel ağa ulaşılamıyor: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => '${device} cihazına bağlandı',
			'settings.peers.statusLost' => ({required Object device}) => '${device} ile bağlantı kesildi',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} ayrıldı',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${device} cihazından gelen 1 temas buraya kaydedilemedi. Logun geri kalanı senkronize edilebilsin diye atlandı.', other: '${device} cihazından gelen ${formatted} temas buraya kaydedilemedi. Logun geri kalanı senkronize edilebilsin diye atlandı.', ), 
			'settings.peers.statusPerma' => ({required Object linked, required Object connected}) => 'Diğer Cihazlar: ${linked} eşleştirilmiş cihazdan ${connected} tanesi bağlı',
			'settings.peers.screenEnable' => 'Ekranları ve pencereleri paylaş',
			'settings.peers.screenDescription' => 'Diğer cihazların bu bilgisayardaki ekranları veya pencereleri göstermesine izin verir',
			'settings.peers.screenSources' => 'Ekranlar ve Pencereler',
			'settings.peers.screenRefresh' => 'Listeyi yenile',
			'settings.peers.screenUnsupportedPlatform' => 'Bu cihaz ekranını paylaşamaz. macOS paylaşabilir; her cihaz başka bir cihazın paylaştığı ekranı gösterebilir.',
			'settings.peers.screenUnsupportedVersion' => 'Ekran paylaşmak için macOS 12.3 veya üstü gerekir. Bu cihaz yine de başka bir cihazın paylaştığı ekranı gösterebilir.',
			'settings.peers.screenNeedsPermission' => 'Bu uygulamanın ekran paylaşabilmesi için macOS\'in ekranı kaydetme izninize ihtiyacı var.',
			'settings.peers.screenGrantPermission' => 'İzin iste',
			'settings.peers.screenRelaunchAfterGranting' => 'Sistem Ayarları\'nda Gizlilik ve Güvenlik → Ekran Kaydı altında izin verin, ardından bu uygulamadan çıkıp yeniden açın — macOS değişikliği uygulamaya yalnızca bir sonraki açılışında bildirir.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Ekran paylaşımı: ${error}',
			'settings.peers.screenChooseTitle' => 'Neyin Paylaşılacağını Seçin',
			'settings.peers.screenChooseButton' => 'Neyin paylaşılacağını seç…',
			'settings.peers.screenTabScreens' => 'Ekranlar',
			'settings.peers.screenTabApps' => 'Uygulamalar',
			'settings.peers.screenTabWindows' => 'Pencereler',
			'settings.peers.screenTabEmpty' => 'Bu türden bir şey bulunamadı.',
			'settings.peers.screenSharedSummaryNone' => 'Henüz bir şey seçilmedi.',
			'settings.peers.screenThisDevice' => 'Bu cihaz',
			'settings.peers.screenSharedTo' => ({required Object devices}) => '${devices} üzerinde gösteriliyor',
			'settings.peers.screenSharedToNobody' => 'Gösterilmiyor',
			'settings.peers.screenStopSharing' => ({required Object name}) => '${name} paylaşımını durdur',
			'settings.developerMode' => 'Geliştirici Modu',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} Ham2K\'nin Destekçisidir',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} Ham2K\'nin Destekçisi olabilir',
			'settings.supporter.contribute' => 'Katkıda Bulun',
			'settings.supporter.badge' => ({required Object year}) => '${year} Destekçi rozeti',
			'settings.syncPanel.subscription' => 'Abonelik',
			'settings.syncPanel.subscribe' => 'Abone ol',
			'settings.syncPanel.subscribeDescription' => 'Ücretsiz plan, son 7 gününüzü iki cihaz arasında sınırlı hızda senkronize eder. Abonelik ise tüm operasyonlarınızı tüm cihazlarınız arasında tam hızda senkronize eder.',
			'settings.syncPanel.subscribed' => 'Abone olundu',
			'settings.syncPanel.subscribedDescription' => 'Abone olduğunuz için teşekkürler! Her şey tüm cihazlarınız arasında tam hızda senkronize ediliyor. Yönetmek için dokunun.',
			'settings.syncPanel.purchasePending' => 'Satın alma işlemini tarayıcınızda tamamlayın. İşlem bittiğinde burada görünecek.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Senkronizasyon sunucusu aboneliği kabul etmedi: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Satın alımlar senkronizasyon hesabınıza işlenir ve bu hesaba ulaşılamadı. Çevrimiçi olduğunuzda tekrar deneyin.',
			'settings.syncPanel.manageUnavailable' => 'Aboneliğinizin yönetim sayfası şu anda açılamıyor. Telefonda satın alınan bir abonelik, o telefonun uygulama mağazasından yönetilir.',
			'settings.syncPanel.configuration' => 'Senkronizasyon Yapılandırması',
			'settings.syncPanel.enableTitle' => 'Ham2K Log Filer ile senkronize et',
			'settings.syncPanel.enabledDescription' => 'Logunuz yedekleniyor ve cihazlar arasında senkronize ediliyor',
			'settings.syncPanel.disabledDescription' => 'Kapalı — yalnızca bu cihazda kalıyor',
			'settings.syncPanel.syncing' => 'Senkronize ediliyor',
			'settings.syncPanel.account' => 'Hesap',
			'settings.syncPanel.refresh' => 'Yenile',
			'settings.syncPanel.switchAccounts' => 'Hesap Değiştir',
			'settings.syncPanel.switchAccountsDescription' => 'Bu cihazı QR kodu veya e-posta ile başka bir hesaba bağlayın',
			'settings.syncPanel.connectionRequests' => 'Bağlantı İstekleri',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Bir cihaz bu hesaba katılmayı bekliyor', other: '${n} cihaz bu hesaba katılmayı bekliyor', ), 
			'settings.syncPanel.accountEmailTitle' => 'Hesap e-postası',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Onay ${email} adresine gönderildi. Değişikliği tamamlamak için oradaki bağlantıyı açın.',
			'settings.syncPanel.resendConfirmation' => 'Onay E-postasını Yeniden Gönder',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => '${email} adresinden onay bekleniyor',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => '${email} adresine yeniden gönderildi.',
			'settings.syncPanel.deviceLinked' => 'O cihaz artık bu hesaba bağlı.',
			'settings.syncPanel.checking' => 'Kontrol ediliyor…',
			'settings.syncPanel.notLinked' => 'Henüz bağlı değil',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Yerel veriler değiştirilsin mi?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} operasyon', other: '${n} operasyon', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} QSO', other: '${n} QSO', ), 
			'settings.syncPanel.counts' => 'Senkronize Veriler',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Bu cihaz: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Yüklenmeyi bekleyen: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Sunucu: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Bu cihaz: kontrol ediliyor…',
			'settings.syncPanel.countsServerChecking' => 'Sunucu: kontrol ediliyor…',
			'settings.syncPanel.countsServerUnavailable' => 'Sunucu: kullanılamıyor',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Bu işlem, bu cihazdaki ${operations} ve ${qsos} kaydını yedekleyip temizler, ardından yerine hesabın verilerini indirir. Yedek, bu cihazın veritabanında kalır.',
			'settings.syncPanel.replace' => 'Değiştir',
			'settings.syncPanel.pendingBannerTitle' => 'Yeni Ham2K Log Filer hesabı algılandı',
			'settings.syncPanel.pendingBannerBody' => 'Bu cihazdaki mevcut operasyonları ve QSO\'ları koruyup hesapla birleştirin ya da hesabın verileriyle değiştirin (her iki durumda da bu cihazda bir yedek kalır).',
			'settings.syncPanel.combine' => 'Birleştir',
			'settings.syncPanel.authIssueTitle' => 'Senkronizasyon bağlanamıyor',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer bu cihazı reddetmeye devam ediyor. Senkronizasyon ayarlarında çağrı işaretinizi kontrol edin.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log şu zamandan beri yedeklenmedi: ${time}',
			'settings.syncPanel.stuckText' => 'Senkronizasyon sürekli başarısız oluyor. Logladıklarınız, aktarılana kadar bu cihazda kalır.',
			'settings.syncPanel.openSettings' => 'Senkronizasyon ayarlarını aç',
			'settings.accounts.title' => 'Hesaplar, Hizmetler ve Veri Kaynakları',
			'settings.accounts.none' => 'Hesap kullanan etkin uzantı yok',
			'settings.accounts.notConfigured' => 'Yapılandırılmadı',
			'settings.accounts.connected' => 'Bağlı',
			'settings.accounts.cancelLogin' => 'Girişi iptal et',
			'settings.accounts.openInBrowser' => 'Tarayıcıda Aç',
			'settings.accounts.loggedInAs' => ({required Object identity}) => '${identity} olarak giriş yapıldı',
			'settings.accounts.pressSaveToKeep' => 'Bu hesabı bağlı tutmak için Kaydet\'e basın.',
			'settings.accounts.connectedTo' => ({required Object label}) => '${label} hizmetine bağlı',
			'settings.accounts.connect' => 'Bağlan',
			'settings.accounts.signsInAt' => ({required Object extension, required Object host}) => '${extension} için ${host} üzerinden giriş yapar',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Bu giriş ${owner} adına kayıtlı, bu yüzden ${extension} uzantısı onu kullanamaz',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => '${extension} uzantısının girişine başka bir hizmet yanıt verdi, bu yüzden giriş durduruldu',
			'settings.accounts.disconnect' => 'Bağlantıyı Kes',
			'settings.accounts.connectedAs' => 'Bağlı hesap',
			'settings.accounts.test' => 'Test Et',
			'settings.accounts.chooseFile' => 'Dosya Seç…',
			'settings.accounts.removeFile' => 'Kaldır',
			'settings.accounts.noFileChosen' => 'Dosya seçilmedi',
			'settings.accounts.fileChosen' => 'Dosya seçildi',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} çok büyük: bu hesap en fazla ${size} KB boyutunda bir dosya kabul eder',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} çok büyük: bu hesap en fazla ${size} bayt boyutunda bir dosya kabul eder',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Bu dosya okunamadı: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} boş',
			'settings.accounts.certificatePassword' => 'Bu sertifika dosyasının şifresi',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Şifre ${name} dosyasını açmıyor',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} özel anahtar içermiyor, bu yüzden imzalayamaz. Sertifikayı anahtarıyla birlikte yeniden kaydedin',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} bir sertifika dosyası (.p12) değil',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name}, bu uygulamanın imzalamada kullanamadığı bir sertifika içeriyor',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Bu cihazda ${name} için anahtar yok. Buradan imzalamak için dosyayı yeniden seçin',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Kaydetme başarısız: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Giriş başarısız: ${error}',
			'settings.accounts.lookupFailed' => 'Hesaplar şu anda kullanılamıyor — birazdan tekrar deneyin',
			'settings.accounts.browserLoginTitle' => 'Girişi web tarayıcınızda tamamlayın',
			'settings.accounts.relayLoginWaiting' => 'Girişi tamamlamanız bekleniyor — tamamladığınızda otomatik olarak devam edecek.',
			'settings.accounts.loginNoResponse' => 'Bu cihaz henüz girişten yanıt almadı. Tarayıcınızda zaten tamamladıysanız iptal edip yeniden bağlanmayı deneyin.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger tarayıcınızı otomatik olarak açamadı. Giriş sayfasını kendiniz açmak için aşağıdaki düğmeyi kullanın.',
			'settings.accounts.relayLoginUnavailable' => 'Bu girişi tamamlamak için gereken senkronizasyon sunucusuna ulaşılamadı. Bağlantınızı kontrol edip tekrar deneyin.',
			'settings.accounts.loginIncompleteResponse' => 'Bu giriş denemesi doğru şekilde tamamlanmadı. Lütfen yeniden bağlanmayı deneyin.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'giriş hizmeti kodu token ile takas etmedi (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'giriş hizmeti kodu token ile takas etmedi (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'giriş hizmeti token\'lar olmadan yanıt verdi',
			'settings.accounts.noKeyringTitle' => 'Hesap giriş bilgileri kaydedilemiyor',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger bu bilgisayarda bir anahtarlık hizmetine ulaşamıyor, bu yüzden hesap giriş bilgileri saklanamıyor veya okunamıyor — bu çözülene kadar hesap bağlamak başarısız olur. **gnome-keyring**, **KWallet** veya **KeePassXC** yükleyip başlatın ya da mevcut anahtarlığınızın kilidini açın, ardından yeniden başlatın. Loglama, dışa aktarma ve veri dosyaları etkilenmez; bu durum sürdükçe log senkronizasyonu kapalı kalır.',
			'settings.accounts.noKeyringInline' => 'Giriş bilgileri kaydedilemiyor: bu bilgisayarın anahtarlığına ulaşılamıyor. gnome-keyring, KWallet veya KeePassXC yükleyip başlatın ya da mevcut olanın kilidini açın.',
			'settings.accounts.noSecureStorageInline' => 'Giriş bilgileri kaydedilemiyor: bu bilgisayarın güvenli depolamasına ulaşılamıyor.',
			'settings.station.title' => 'İstasyon Yapılandırması ve CAT Kontrolü',
			'settings.station.none' => 'Yapılandırılmış ekipman yok',
			'settings.station.add' => 'Ekle',
			'settings.station.addTitle' => 'Ekipman ekle',
			'settings.station.searchHint' => 'Ekipman ara',
			'settings.station.noMatches' => 'Eşleşen ekipman yok',
			'settings.station.detectedEquipment' => 'Algılanan Ekipman',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Telsizler dinlenemiyor: ${error}',
			'settings.station.edit' => 'Ekipmanı düzenle',
			'settings.station.name' => 'Ad',
			'settings.station.nameDescription' => 'Ona verdiğiniz ad — "Sol Telsiz". İsteğe bağlı.',
			'settings.station.transport' => 'Bağlantı',
			'settings.station.transportOther' => 'Diğer…',
			'settings.station.speExpertNotes' => '- **Önce SPE\'nin Term programını kapatın.** Amplifikatörün portu aynı anda tek bir programı kabul eder; USB ve RS-232 portları da aynı anda kullanılamaz.\n- **Gücü Aç düğmesi amplifikatörü açık tutar.** SPE\'nin kendi programı gibi portun DTR hattını yükseltir ve yüksek tutar; bu amplifikatör bunu hatırladığı için her bağlantıda hat yeniden yükseltilir. Hat yüksekken amplifikatörün kendi güç düğmesi onu kapatamaz. Gücü Kapat düğmesi hattı düşürür ve amplifikatörü kapatır. Uygulamadan çıkmak veya kabloyu çıkarmak da onu kapatabilir.\n- **Amplifikatör bandını kendisi seçer**; uygulama olmadan yaptığı gibi, telsizin CAT veya bant verisinden. Bant Aşağı ve Bant Yukarı düğmeleri yalnızca elle bant değiştirir.',
			'settings.station.serialTcpNotes' => 'Bir ağ seri köprüsü (ser2net, bir seri cihaz sunucusu, socat) ekipmanın seri portunu bir TCP soketine aktarır ve uygulama, kabloyla olduğu gibi köprü üzerinden onunla konuşur. Ekipmanın değil, köprünün adresini ve portunu girin.\n\n- **Yalnızca raw modu.** Telnet veya RFC 2217 modundaki bir köprü akışa kendi baytlarını ekler ve ekipman bunları anlamsız veri olarak okur. ser2net\'te bağlantının accepter\'ını `telnet` olmadan düz `tcp` yapın.\n- **Hızı köprü belirler** ve kabloda olduğu gibi ekipmanın kendi hızıyla eşleşmelidir. Uygulamanın kendini o hatta göre ayarlaması için Gelişmiş Ayarlar altındaki Hız\'ı aynı değere ayarlayın. Ekipmanın sabit tutulmasını istediği bir hattı, örneğin Kenwood\'da RTS\'yi veya SPE amplifikatöründe DTR\'yi de köprü tutmalıdır: uygulama onu değiştiremez.\n- **Aynı anda tek istemci.** Çoğu köprü port başına bir bağlantı kabul eder ve diğerlerini hemen kapatır. Bu durumda bağlantı köprünün belirttiği nedenle başarısız olur ya da köprü neden belirtmezse portu başka bir şeyin, örneğin istasyondaki bir log programının, WSJT-X\'in veya rigctld\'nin kullanıyor olabileceğini söyler.\n- **Uygulama bağlandıktan sonra yarım saniye bekler**, köprü seri portu açarken hiçbir şey göndermez: köprü bundan önce gelen her şeyi atar.',
			'settings.station.serialTcpBaudRateDescription' => 'Köprünün telsizin seri portunu çalıştırdığı hız: telsizin CAT hızı. Hızı köprünün kendi ayarı belirler; bu ayar uygulamaya o hattın ne kadar hızlı olduğunu bildirir.',
			'settings.station.moreBand' => 'Diğer',
			'settings.station.host' => 'Adres',
			'settings.station.hostDescription' => 'Telsizin ağınızdaki ana makine adı veya IP adresi.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Adres gerekli',
			'settings.station.portInvalid' => 'Port 1 ile 65535 arasında olmalı',
			'settings.station.listenPort' => 'Dinlenecek Port',
			'settings.station.listenPortDescription' => 'GPS\'i paylaşan uygulamanın veri göndermek üzere ayarlandığı port.',
			'settings.station.listeningOn' => ({required Object port}) => '${port} portu dinleniyor',
			'settings.station.connect' => 'Bağlan',
			'settings.station.disconnect' => 'Bağlantıyı Kes',
			'settings.station.stopConnecting' => 'Bağlanmayı durdur',
			'settings.station.remove' => 'Kaldır',
			'settings.station.removeTitle' => ({required Object name}) => '${name} kaldırılsın mı?',
			'settings.station.removeMessage' => 'Bu yalnızca onu uygulamadan kaldırır. Ekipmanın ayarları olduğu gibi kalır.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tanınmayan ekipman türü "${typeKey}"',
			'settings.station.report' => 'Bildir',
			'settings.station.reportTitle' => 'Bu telsizi bildir',
			'settings.station.reportIntro' => 'Bu telsizin gerçekte hangi model olduğunu ve nasıl gittiğini bize anlatın. Raporunuz Ham2K ekibinin okuduğu bir karta dönüşür; çalıştırma konusunda yazdıklarınız, aynı telsize sahip bir sonraki operatöre yardımcı olabilir.',
			'settings.station.reportManufacturer' => 'Üretici',
			'settings.station.reportManufacturerDescription' => 'Kim üretiyor — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Üretici gerekli',
			'settings.station.reportModel' => 'Model',
			'settings.station.reportModelDescription' => 'Telsizin kendi adlandırdığı şekliyle model — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'Model gerekli',
			'settings.station.reportOutcome' => 'Nasıl gitti?',
			'settings.station.reportOutcomeWorks' => 'İyi çalıştı',
			'settings.station.reportOutcomeIssues' => 'Çalıştı, ama sorunlu',
			'settings.station.reportOutcomeFails' => 'Hiç çalışmadı',
			'settings.station.reportOutcomeRequired' => 'Lütfen nasıl gittiğini bize anlatın',
			'settings.station.reportComments' => 'Yorumlar',
			'settings.station.reportCommentsPlaceholder' => 'Ne çalıştı, ne çalışmadı, sizi şaşırtan herhangi bir şey.',
			'settings.station.reportHints' => 'Sorun giderme ipuçları',
			'settings.station.reportHintsPlaceholder' => 'Diğer kullanıcılar için sorun giderme ipuçları önermek ister misiniz?',
			'settings.station.reportSend' => 'Raporu gönder',
			'settings.station.reportSending' => 'Raporunuz gönderiliyor…',
			'settings.station.reportSent' => ({required Object ref}) => 'Teşekkürler — raporunuz ${ref} olarak kaydedildi.',
			'settings.station.reportSentNoRef' => 'Teşekkürler — raporunuz gönderildi.',
			'settings.station.reportFailed' => ({required Object error}) => 'Rapor gönderilmedi: ${error}',
			'settings.station.troubleshootingNotes' => 'Sorun Giderme Notları',
			'settings.station.mainVfo' => 'Ana VFO',
			'settings.station.serialPort' => 'Seri port',
			'settings.station.serialPortDescription' => 'Telsizin CAT arayüzünün göründüğü port.',
			'settings.station.serialPortRequired' => 'Bir seri port seçin',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'port ${n} / ${total}',
			'settings.station.serialPortSuggested' => 'önerilen',
			'settings.station.serialPortJustNow' => 'Az önce bağlandı',
			'settings.station.serialPortNoDriver' => 'sürücü yok',
			'settings.station.serialDeviceRequest' => 'USB cihazı ekle…',
			'settings.station.bleDevice' => 'Bluetooth LE cihazı',
			'settings.station.bleDeviceDescription' => 'Telsizinizin üzerinden bağlandığı seri köprü; örneğin Mode 4\'teki bir LiNK500MP veya bir BLE seri adaptörü.',
			'settings.station.bleScan' => 'Bluetooth LE cihazlarını tara…',
			'settings.station.bleScanNoneFound' => 'Bluetooth LE cihazı bulunamadı. Köprünün açık, yakında ve Bluetooth LE modunda (LiNK500MP\'de Mode 4) olduğunu kontrol edin.',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Bluetooth LE taraması çalıştırılamadı: ${reason}',
			'settings.station.bleOff' => 'Bluetooth kapalı.',
			'settings.station.bleDenied' => 'Bluetooth izni verilmedi. Sistem ayarlarından izin verip tekrar deneyin.',
			'settings.station.bleUnsupported' => 'Bu cihazda Bluetooth LE yok.',
			'settings.station.bleStarting' => 'Bluetooth hâlâ başlıyor. Birazdan tekrar deneyin.',
			'settings.station.bleConnectFailed' => 'Bluetooth LE cihazına ulaşılamıyor. Açık, yakında ve başka bir uygulamaya bağlı olmadığını kontrol edin.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Bu Bluetooth LE cihazında uygulamanın tanıdığı bir seri hizmet yok. Lütfen hizmetleriyle birlikte bildirin: ${services}',
			'settings.station.baudRate' => 'Hız (baud)',
			'settings.station.baudRateDescription' => 'Telsizin CAT menüsüyle eşleşmelidir. Eşleşmezse telsiz anlamsız veri döndürür ve hata vermez.',
			'settings.station.serialRtsHigh' => 'RTS\'yi yüksek tut',
			'settings.station.serialRtsHighDescription' => 'Yalnızca yanıt vermeden önce RTS bekleyen bir telsiz için; örneğin CAT RTS açık bir Yaesu. Digirig, SignaLink ve çoğu ev yapımı kabloda RTS, PTT\'dir ve yüksek tutulursa telsiz gönderime geçer.',
			'settings.station.serialDtrHigh' => 'DTR\'yi yüksek tut',
			'settings.station.serialDtrHighDescription' => 'Yalnızca gücünü DTR\'den alan bir CAT arayüzü için; örneğin FT-817 için bazı RS-232 kabloları. Birçok kabloda DTR, CW\'yi veya PTT\'yi anahtarlar ve yüksek tutulursa telsiz gönderime geçer.',
			'settings.station.serialUsbDriver' => 'USB çip sürücüsü',
			'settings.station.serialUsbDriverDescription' => 'Otomatik, çoğu adaptörü tanır. Çipi yalnızca port listesinde sürücüsü olmadığı görünen bir adaptör için seçin — çipin adı ambalajında veya bir USB cihaz listesinde yazar.',
			'settings.station.serialUsbDriverAuto' => 'Otomatik',
			'settings.station.civAddress' => 'Telsiz CI-V adresi',
			'settings.station.civAddressDescription' => 'Telsizin CI-V menüsünde gösterildiği gibi, onaltılık. IC-705 fabrikadan A4 olarak gelir.',
			'settings.station.civAddressInvalid' => 'CI-V adresi iki onaltılık basamaktır, 01 ile FF arası',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Bu uygulamadaki Slice ${letter}',
			'settings.station.flexSliceOnApp' => ({required Object app, required Object letter}) => '${app} üzerindeki Slice ${letter}',
			'settings.station.flexSliceOnAppAt' => ({required Object station, required Object app, required Object letter}) => '${station} istasyonunda, ${app} üzerindeki Slice ${letter}',
			'settings.station.flexSliceAt' => ({required Object station, required Object letter}) => '${station} istasyonundaki Slice ${letter}',
			'settings.station.flexNewSlice' => 'Yeni Slice',
			'settings.station.flexNewSliceRefused' => 'Telsiz yeni bir slice açmadı',
			'settings.station.flexCloseSliceRefused' => 'Telsiz slice\'ı kapatmadı',
			'settings.station.flexStationRefused' => 'Telsiz bu uygulamayı istasyon olarak kabul etmedi',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Anahtarlanmadı: Slice\'ı kontrol eden ${station} istasyonuna hâlâ ulaşılmaya çalışılıyor',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Buradan dinlenemiyor: ${name} çıkışı bağlı değil',
			'settings.station.audioProblemOutputOpen' => 'Buradan dinlenemiyor: ses çıkışı açılmadı',
			'settings.station.audioProblemRoute' => 'Buradan dinlenemiyor: bu uygulama sesini yönlendiremedi',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Buradan dinlenemiyor: ${name} ses kartı bağlı değil',
			'settings.station.audioProblemReceiveCardOpen' => 'Buradan dinlenemiyor: ses kartı açılmadı',
			'settings.station.audioProblemDaxChannels' => 'Buradan dinlenemiyor: telsizdeki tüm DAX kanalları dolu',
			'settings.station.audioProblemStream' => 'Buradan dinlenemiyor: telsiz ses akışını reddetti',
			'settings.station.audioProblemStreamUnanswered' => 'Buradan dinlenemiyor: telsiz, sesi istendiğinde yanıt vermedi',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Buradan konuşulamıyor: ${name} mikrofonu bağlı değil',
			'settings.station.audioProblemMicrophoneOpen' => 'Buradan konuşulamıyor: mikrofon açılmadı',
			'settings.station.audioProblemTalkStream' => 'Buradan konuşulamıyor: telsiz mikrofon akışını reddetti',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Buradan konuşulamıyor: ${name} ses kartı bağlı değil',
			'settings.station.audioProblemTalkCardOpen' => 'Buradan konuşulamıyor: ses kartı açılmadı',
			'settings.station.audioProblemTalkCardRefused' => 'Gönderim yapılamıyor: telsiz bilgisayarın sesini kabul etmedi',
			'settings.station.audioProblemTalkNotReady' => 'Buradan henüz konuşulamıyor: telsiz mikrofon akışını henüz almadı',
			'settings.station.audioProblemIpv4' => 'Ses bu bilgisayardan geçemiyor: telsize bir IPv4 adresinden ulaşın',
			'settings.station.audioProblemEngine' => 'Ses bu bilgisayardan geçemiyor: bu uygulamanın ses motoru başlamadı',
			'settings.station.flexStationNameComputer' => 'Bu bilgisayarın SmartSDR Adı',
			'settings.station.flexStationNameDevice' => 'Bu cihazın SmartSDR Adı',
			'settings.station.flexStationNameDescription' => 'SmartSDR\'ın ve telsizin diğer istasyonlarının bu uygulamanın kendi slice\'larını altında listelediği ad. Boş bırakılırsa bu sistemin kullandığı ad olur.',
			'settings.station.flexCloseSlice' => 'Slice\'ı Kapat',
			'settings.station.flexSliceInvalid' => 'Telsizin slice\'larından birini seçin, A ile H arası',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} bu telsizde kullanılmıyor — başka bir slice seçin veya SmartSDR\'da oluşturun',
			'settings.station.listenToAudio' => 'Sesi Dinle',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Telsizin diğer slice\'ları gönderim sırasında almaya devam ediyor',
			'settings.station.fullDuplexOff' => 'Telsizin diğer slice\'ları gönderim sırasında susturuluyor',
			'settings.station.fullDuplexRefused' => 'Telsiz Full Duplex ayarını değiştirmedi',
			'settings.station.audioMixing' => 'Ses Karıştırma',
			'settings.station.audioVolume' => 'Ses Seviyesi',
			'settings.station.audioOutput' => 'Çıkış',
			'settings.station.audioOutputDefault' => 'Sistemin varsayılan çıkışı',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (cihazlar listelenemedi)',
			'settings.station.audioOnThisComputer' => 'Bu Bilgisayarda',
			'settings.station.audioOnThisDevice' => 'Bu Cihazda',
			'settings.station.audioOnTheRadio' => 'Telsizde',
			'settings.station.audioThroughCard' => ({required Object name}) => '${name} üzerinden',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'L',
			'settings.station.audioBalanceRightShort' => 'R',
			'settings.station.audioBalanceOf' => ({required Object name}) => '${name} dengesi',
			'settings.station.audioBalanceCentered' => 'Ortada',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '%${percent} sol',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '%${percent} sağ',
			'settings.station.audioMute' => ({required Object name}) => '${name} sesini kapat',
			'settings.station.audioUnmute' => ({required Object name}) => '${name} sesini aç',
			'settings.station.audioMixAllMuted' => 'Sessiz',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Sessiz: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (bağlı değil)',
			'settings.station.receiveAudioDelay' => 'Alınan ses için en fazla tamponlama',
			'settings.station.receiveAudioDelayDescription' => 'Yoğun bir ağda kesintisiz kalmak için sesin telsizin ne kadar gerisinde kalabileceği. Daha kısası daha anlıktır ama özellikle Wi-Fi üzerinden daha sık kesilir.',
			'settings.station.receiveAudioDelay40' => 'Kısa, en fazla 40 ms (kablolu ağ)',
			'settings.station.receiveAudioDelay100' => 'Orta, en fazla 100 ms',
			'settings.station.receiveAudioDelay250' => 'Uzun, en fazla 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'En uzun, en fazla 500 ms',
			'settings.station.microphone' => 'Mikrofon',
			'settings.station.microphoneDefault' => 'Sistemin varsayılan girişi',
			'settings.station.channelNotInUse' => 'kullanılmıyor',
			'settings.station.channelHeldByUnknown' => 'başka bir program kullanıyor',
			'settings.station.flexNoSlices' => 'Bu telsiz hiç slice bildirmedi — SmartSDR\'ın çalıştığını ve bu istemcinin abone olabildiğini kontrol edin',
			'settings.station.spectrumUnsupported' => 'Bu telsiz CAT üzerinden spektrum göndermiyor',
			'settings.station.spectrumRequiresBaud' => '115200 bps CAT gerektirir',
			'settings.station.spectrumNoRadio' => 'Bağlı telsiz yok',
			'settings.station.spectrumWaiting' => 'Telsizin spektrumu bekleniyor…',
			'settings.station.spectrumUnavailable' => 'Spektrum görüntüsü kullanılamıyor',
			'settings.station.spectrumScopeUnavailable' => 'Bu SDR kullanılamıyor',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Bu SDR, ${radio} telsizini takip ediyor',
			'settings.station.spectrumFlexNoSlice' => 'Flex\'te bu telsizin bandını gösterecek boş slice yok',
			'settings.station.spectrumFlexNotConnected' => 'Flex bağlı değil',
			'settings.station.spectrumFlexRefused' => 'Flex bu telsizin bandını göstermek için slice açmadı',
			'settings.station.spectrumFlexSliceDisconnected' => 'Flex\'teki slice\'lardan birinin bağlantısı kesik',
			'settings.station.spectrumFlexOwnSlice' => 'Bu telsiz, kendi skobu olan Flex slice\'larından biri',
			'settings.station.spectrumNoDaxChannel' => 'Bu telsizdeki tüm DAX IQ kanalları kullanımda',
			'settings.station.spectrumNoPanadapter' => 'Bu slice\'ın telsizde bir panadaptörü yok',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Telsiz bir DAX IQ akışını reddetti (hata ${code})',
			'settings.station.spectrumNoUdp' => 'Telsizin spektrum verisi bu cihaza ulaşamıyor',
			'settings.station.spectrumTciNoIq' => 'TCI sunucusundan IQ gelmiyor. Thetis bunu 2.10.3.13 sürümünden itibaren gönderiyor.',
			'settings.station.spectrumK4Unavailable' => 'K4\'ün LAN spektrumu alınamıyor. Yeniden deneniyor…',
			'settings.station.spectrumK4RemoteUnavailable' => 'K4\'ün uzak spektrumu alınamıyor',
			'settings.station.spectrumScopeRefused' => 'Telsiz skop komutlarını reddetti',
			'settings.station.spectrumOutOfRange' => 'Telsizin skobu, gösterebileceği aralığın dışına ayarlanmış',
			'settings.station.spectrumBandUnsupported' => 'Telsizin skobu bu bantta gösterilemiyor',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Daha geniş bir taramadan kırpıldı. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Bu telsizin ${max} dar taraması zaten çalışıyor',
			'settings.station.spectrumNoSweepToSpare' => 'Telsizin ayırabileceği başka tarama yok',
			'settings.station.spectrumSweepFailed' => 'Bu dar tarama çalışmayı durdurdu',
			'settings.station.civScopeAdjust' => 'Bant skobunu otomatik ayarla',
			'settings.station.civScopeAdjustApp' => 'Bant skobunu bu uygulama ayarlasın',
			'settings.station.civScopeAdjustRadio' => 'Telsizin bant skobu ayarlarını olduğu gibi kullan',
			'settings.station.spectrumSdrNoRadio' => 'Bağlı telsizin frekansı bekleniyor…',
			'settings.station.spectrumSdrNotConnected' => 'SDR bağlı değil',
			'settings.station.spectrumSdrNoIf' => 'Bu SDR\'ın ayarlarında telsizin IF frekansını ayarlayın',
			'settings.station.spectrumSdrUnreachable' => 'SDR telsizin bulunduğu frekansa ayarlanamıyor ya da başka bir program onu başka bir frekansa ayarlamış',
			'settings.station.spectrumSdrServerClosed' => 'SDR sunucusuyla bağlantı kesildi. Sunucu meşgul olabilir, bağlı bir alıcısı olmayabilir ya da erişilemiyor olabilir',
			'settings.station.sdrTuning' => 'Anten girişi',
			'settings.station.sdrTuningDescription' => 'Alıcının sinyali nereden aldığı. Kendi anteninde telsizi takip edecek şekilde kendi frekansını ayarlar; telsizin IF çıkışında IF frekansında kalır.',
			'settings.station.sdrTuningIndependent' => 'Kendi anteni',
			'settings.station.sdrTuningIfTap' => 'Telsizin IF çıkışı',
			'settings.station.sdrIfHz' => 'IF frekansı (Hz)',
			'settings.station.sdrIfHzDescription' => 'Yalnızca IF çıkışı için: telsizin IF\'te durduğu frekans, örneğin bir FT-817\'de 68330000.',
			'settings.station.sdrIfInverted' => 'IF ters çevrilmiş',
			'settings.station.sdrGainDb' => 'Kazanç (dB)',
			'settings.station.sdrGainDbDescription' => 'Alıcının otomatik kazancı için boş bırakın.',
			'settings.station.sdrOffsetHz' => 'Frekans ofseti (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Bir upconverter için alıcıya gönderilen her frekansa eklenir: Ham It Up için 125000000.',
			'settings.station.sdrPpm' => 'Frekans düzeltmesi (ppm)',
			'settings.station.rtlDirectSampling' => 'Doğrudan örnekleme',
			'settings.station.rtlDirectSamplingDescription' => 'Upconverter\'sız bir RTL-SDR V3\'te HF için. RTL-SDR V4 HF\'e upconverter olmadan ulaşır.',
			'settings.station.rtlDirectSamplingOff' => 'Kapalı',
			'settings.station.rtlDirectSamplingI' => 'I kolu',
			'settings.station.rtlDirectSamplingQ' => 'Q kolu',
			'settings.station.rtlTcpNotAServer' => 'Bu bir rtl_tcp sunucusu değil',
			'settings.station.rtlTcpNotes' => 'Bu, dongle\'ın takılı olduğu bilgisayarda **kendi çalıştırdığınız bir rtl_tcp sunucusuna** bağlanır.\n\n- **Başlatmak için** `rtl_tcp -a 0.0.0.0` kullanın, böylece diğer makineler ona ulaşabilir; aynı makinede yalnızca `rtl_tcp` yeterlidir.\n- **Port**, `-p` ile başlatmadıysanız 1234\'tür.\n- **Aynı anda tek program:** rtl_tcp tek bir istemciye hizmet verir. Uygulama yalnızca bir spektrum görüntüsü açıkken bağlanır ve görüntü kapandıktan birkaç saniye sonra bağlantıyı bırakır.\n- **Android\'de** *SDR driver* uygulaması aynı sunucuyu telefonda çalıştırır.',
			'settings.station.rspTcpNotes' => 'Bu, RSP\'nin takılı olduğu ve SDRplay API\'sinin yüklü olduğu bilgisayarda **kendi çalıştırdığınız bir rsp_tcp sunucusuna** bağlanır.\n\n- **Başlatmak için** `rsp_tcp -a 0.0.0.0` kullanın.\n- **Port**, `-p` ile başlatmadıysanız 1234\'tür.\n- **Aynı anda tek program:** sunucu tek bir istemci kabul eder. Uygulama yalnızca bir spektrum görüntüsü açıkken bağlanır.',
			'settings.station.spyServerNoDevice' => 'SpyServer\'a bağlı bir alıcı yok',
			'settings.station.spyServerNotAServer' => 'Bu bir SpyServer değil ya da bu uygulamanın iletişim kurabildiği bir sürüm değil',
			'settings.station.spyServerGarbled' => 'SpyServer\'ın akışı okunamadı',
			'settings.station.spyServerNoSpectrum' => 'SpyServer spektrum göndermiyor',
			'settings.station.spyServerGain' => 'Kazanç adımı',
			'settings.station.spyServerGainDescription' => '0\'dan alıcının en yüksek adımına kadar. Sunucunun kendi kazancını korumak için boş bırakın. Bunu yalnızca sunucuya ilk bağlanan program değiştirebilir.',
			'settings.station.sdrUsbSerial' => 'Seri numarası',
			'settings.station.sdrUsbSerialDescription' => 'Birden fazla alıcı takılıyken hangisinin kullanılacağı. Bulunan ilk alıcıyı kullanmak için boş bırakın.',
			'settings.station.sdrUsbGain' => 'Kazanç adımı',
			'settings.station.sdrUsbGainDescription' => '0 ile 21 arası. Alıcının otomatik kazancı için boş bırakın.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Alıcı açılamadı: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Uygulamanın bu build\'i USB\'deki alıcıları kullanamaz',
			'settings.station.sdrUsbSdrplayMissing' => 'SDRplay API\'si yüklü değil. Bu bilgisayar için SDRplay\'in yazılımını yükleyin, ardından tekrar deneyin',
			'settings.station.sdrUsbSdrplayOnMac' => 'Mac\'te SDRplay alıcısı rsp_tcp üzerinden bağlanır: onu ağ üzerinden SDRplay olarak ekleyin',
			'settings.station.sdrUsbLost' => 'Alıcı durdu. Hâlâ takılı mı?',
			'settings.station.sdrUsbNotes' => 'Bu, alıcıyı arada başka bir yazılım olmadan bu bilgisayarın USB\'si üzerinden açar.\n\n- **Aynı anda yalnızca bir program kullanabilir.** Önce SDR#, SDR++ veya SpyServer\'ı kapatın.\n- **Windows\'ta** alıcı bulunamazsa WinUSB sürücüsü gerekir: bunu Zadig ile ya da SDR# ile gelen sürücü yükleyicisiyle yükleyin.\n- **Linux\'ta** alıcının root olmadan açılabilmesi için bir udev kuralı gerekir, örneğin `/etc/udev/rules.d/52-airspy.rules` içinde:\n  Airspy R2 veya Mini için `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"`, Airspy HF+ için `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"`. Ardından alıcıyı çıkarıp yeniden takın.',
			'settings.station.sdrUsbSdrplayNotes' => 'Bu, SDRplay alıcısını SDRplay\'in Windows ve Linux için kendi yazılımıyla gelen **SDRplay API\'si** üzerinden açar: önce o yazılımı yükleyin.\n\n- **Aynı anda yalnızca bir program kullanabilir.** Önce SDRuno, SDRconnect veya SDR++\'ı kapatın.\n- **Mac\'te** alıcıyı bunun yerine `rsp_tcp` üzerinden bağlayın ve ağ üzerinden SDRplay olarak ekleyin.\n- RSPduo, ilk tuner\'ı üzerinden tek bir alıcı olarak kullanılır.',
			'settings.station.spyServerNotes' => 'Bu, alıcının takılı olduğu bilgisayarda çalışan **Airspy SpyServer\'ına** ya da herkese açık bir SpyServer\'a bağlanır.\n\n- **Port**, sunucunun `spyserver.config` dosyası aksini söylemedikçe 5555\'tir.\n- **Spektrumu sunucu hesaplar** ve saniyede birkaç on kilobayt gönderir, bu yüzden internet üzerinden de çalışır.\n- **Alıcının frekansını yalnızca ilk bağlanan program değiştirebilir.** Başka bir program bağlıyken ekran yalnızca alıcının zaten ayarlı olduğu frekansı gösterir.\n- **Bağlanıp hemen kopuyorsa,** sunucu dolu ya da sunucuya bağlı bir alıcı yok.',
			'settings.station.n3fjpNoRig' => 'N3FJP\'de telsiz arayüzü ayarlanmamış, bu yüzden bu, bir telsizi değil N3FJP\'ye yazılanları izler',
			'settings.station.winkeyerKeyPort' => 'Anahtarlama çıkışı',
			'settings.station.winkeyerKeyPortDescription' => 'Telsizinizin keyer\'ın iki çıkış jakından hangisine takılı olduğu.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Keyer\'ın PTT\'sini kullan',
			'settings.station.winkeyerPttDescription' => 'Bir amplifikatör veya bunu gerektiren bir telsiz için aynı jaktaki PTT hattını anahtarlar. Maniple jakından anahtarlanan bir telsiz için kapalı bırakın.',
			'settings.station.winkeyerNoAnswer' => 'Bu portta hiçbir WinKeyer yanıt vermedi',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer gönderim sırasında yanıt vermeyi bıraktı; mesaj iptal edildi',
			'settings.station.icomControlPort' => 'Kontrol portu (UDP)',
			'settings.station.icomControlPortDescription' => 'Telsizin Control Port (UDP) değeri — ağ ayarlarında değiştirilmediyse veya başka bir porta yönlendirilmediyse 50001.',
			'settings.station.icomSerialPort' => 'Seri port (UDP)',
			'settings.station.icomSerialPortDescription' => 'Telsizin Serial Port (UDP) değeri — ağ ayarlarında değiştirilmediyse veya başka bir porta yönlendirilmediyse 50002.',
			'settings.station.icomPortsDiffer' => 'Kontrol ve seri portları farklı olmalı',
			'settings.station.radioUser' => 'Telsiz kullanıcı adı',
			'settings.station.radioPass' => 'Telsiz şifresi',
			'settings.station.radioLoginDescription' => 'Telsizin Network → Remote girişi, WiFi şifreniz değil.',
			'settings.station.radioUserRequired' => 'Telsizin uzaktan kontrol kullanıcı adı gerekli',
			'settings.station.connectFailedBridgeClosed' => 'Köprü bağlantıyı hemen kapattı. İstasyondaki başka bir program telsizin portunu tutuyor olabilir: bir log programı, WSJT-X ya da rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Köprü bağlantıyı hemen kapattı ve şunu söyledi: “${said}”.',
			'settings.station.connectFailedBusy' => 'Cihaz kullanımda',
			'settings.station.connectFailedDenied' => 'Erişim reddedildi',
			'settings.station.connectFailedDevice' => 'Cihaz bulunamadı',
			'settings.station.connectFailedUnsupported' => 'Hiçbir sürücü bu USB adaptörünün çipini tanımıyor. Hangi çip olduğunu biliyorsanız Gelişmiş Ayarlar\'daki USB çip sürücüsü bölümünden seçin.',
			'settings.station.connectFailedLines' => 'RTS/DTR ayarlandığı gibi tutulamadı, bu yüzden port kapatıldı. Başka bir program donanım el sıkışmasını açık bırakmış olabilir — kabloyu çıkarıp yeniden takın.',
			'settings.station.connectFailedNetwork' => 'Telsiz ağda bulunamıyor. Adresini, açık ve erişilebilir olduğunu kontrol edin.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Bu cihazdaki ${port} portu zaten kullanımda. Bu portu dinleyen başka ne varsa kapatın ya da portu değiştirin.',
			'settings.station.connectFailedListen' => ({required Object port}) => '${port} portu dinlenemedi. 1024 ile 65535 arasında bir port seçin.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => '${port} portu dinlenemedi: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd\'de GPS alıcısı yok',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd reddetti: ${message}',
			'settings.station.gpsWaiting' => 'NMEA verisi bekleniyor',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Bu cihazdaki ${port} portu zaten kullanımda ve yanıtlar oraya geliyor. Bu portu dinleyen başka ne varsa — başka bir PstRotator düğümü dahil — kapatın ya da portu değiştirin.',
			'settings.station.connectFailedTimeout' => 'Telsiz zamanında yanıt vermedi. Açık ve erişilebilir olduğunu kontrol edin.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Genel',
			'settings.station.models.icomGeneric' => 'Icom - Genel',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Genel',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Genel',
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
			'settings.station.models.rigctld' => 'rigctld ile kontrol edilen telsiz',
			'settings.station.models.rigctldNodeName' => 'Telsizim (rigctld ile)',
			'settings.station.models.flrig' => 'flrig ile kontrol edilen telsiz',
			'settings.station.models.flrigNodeName' => 'Telsizim (flrig ile)',
			'settings.station.models.hrd' => 'Ham Radio Deluxe® ile kontrol edilen telsiz',
			'settings.station.models.hrdNodeName' => 'Telsizim (HRD ile)',
			'settings.station.models.n3fjp' => 'N3FJP ile kontrol edilen telsiz',
			'settings.station.models.n3fjpNodeName' => 'Telsizim (N3FJP ile)',
			'settings.station.models.commander' => 'DXLab Commander ile kontrol edilen telsiz',
			'settings.station.models.commanderNodeName' => 'Telsizim (Commander ile)',
			'settings.station.models.antenna' => 'Anten',
			'settings.station.models.key' => 'CW Maniplesi',
			'settings.station.models.midiController' => 'MIDI Kontrolcüsü',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS Alıcısı',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Simüle Telsiz',
			'settings.station.models.placeholderRadioNodeName' => 'Simüle Telsiz',
			'settings.station.models.simulatedRotator' => 'Simüle Rotor',
			'settings.station.models.simulatedSwitch' => 'Simüle Anten Switch\'i',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Koaksiyel Switch',
			'settings.station.models.gs232a' => 'Yaesu GS-232A Rotor Arayüzü',
			'settings.station.models.pstRotator' => 'PstRotator (UDP Kontrolü)',
			'settings.station.models.buddihex' => 'BuddiHex Direk Rotoru (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everyware sunucusu',
			'settings.station.models.everywareRotor' => 'Green Heron Everyware rotoru',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware switch\'i',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware yönlü switch\'i',
			'settings.station.models.otrsp' => 'SO2R Switch\'i (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (herhangi bir alıcı)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Ağ/WiFi',
			'settings.station.transports.networkListen' => 'Ağ/WiFi (Gelen)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Güvenli Ağ/WiFi',
			'settings.station.transports.usbSerial' => 'USB Seri',
			'settings.station.transports.wifi' => 'Ağ/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Bluetooth Seri',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'TCP Üzerinden Seri',
			'settings.station.transports.placeholder' => 'Yer Tutucu',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Everyware sunucusu üzerinden',
			'settings.station.troubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.ft891Troubleshooting' => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Telsizde CAT RTS kapalı ya da RTS\'yi yüksek tut açık olmalı.** **CAT RTS** açıkken (FT-891 menüsü **05-08**) telsiz, RTS düşükken sessiz kalır — port açılırken bir kez yanıt verip sonra susabilir. Telsizin kendi USB portu seçildiğinde Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** açılır. Digirig, SignaLink veya çoğu ev yapımı kabloda RTS, PTT\'dir ve onu yüksek tutmak vericinizi anahtarlar: bunun yerine telsizde CAT RTS\'yi kapatın.\n- **Hız eşleşmeli**: telsizin CAT RATE ayarıyla (menü **05-06**). Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez, asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.yaesuBinaryTroubleshooting' => 'Bu telsiz Yaesu\'nun eski beş baytlık CAT protokolünü konuşur ve bir şey ters gittiğinde hiç yanıt vermez. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Kablo seviyeleri dönüştürmeli.** Arkadaki CAT jakı ne RS-232 ne de USB\'dir; CT-62 ya da eşdeğer bir adaptör gerekir. Düz bir ses ya da veri kablosu CAT için çalışmaz.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsüyle (FT-817\'de **#14**, FT-857 ya da FT-897\'de **#19**). Eşleşmezse telsiz hiçbir şey döndürmez, asla hata vermez.\n- **Bu portta hiçbir şeyin RTS ya da DTR\'yi yükseltmesine izin vermeyin.** Bu telsizler için çoğu kabloda bu hatlar PTT ve anahtarlamadır. DTR\'den beslenen eski bir arayüz istisnadır: onun için Gelişmiş Ayarlar altındaki **DTR\'yi yüksek tut** seçeneğini açın.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu sürücü Yaesu\'nun yayımladığı CAT tablosundan yazıldı ve bu telsizlerden birinde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.tenTecTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.tenTecEagleTroubleshooting' => '- **Arkadaki USB-B portu CAT bağlantısıdır.** Telsiz bir USB seri port olarak görünür; Windows\'ta Ten-Tec\'in USB to UART sürücüsü gerekir, bu sürücü Aygıt Yöneticisi\'nde "USB to UART (COMx)" olarak görünür.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar, Ten-Tec\'in firmware güncelleyicisi de öyle.\n- **Filtre genişliğini uygulamadan ayarlamak, telsiz kapatılıp yeniden açılana kadar BW düğmesini devre dışı bırakır.** Telsiz bu şekilde çalışır.\n\nBu sürücü Ten-Tec\'in programcı referans kılavuzundan yazıldı. Kısmen çalışıyorsa, telsizin menüsündeki firmware sürümüyle birlikte bildirmeniz faydalı olur.',
			'settings.station.tenTecOrionTroubleshooting' => '- **SERIAL DATA portuna düz bağlantılı bir DB-9 seri kablo kullanın**, null-modem kablo değil.\n- **Bu seçenek RTS\'yi yüksek tutar**, çünkü Orion el sıkışma için RTS ve CTS kullanır. Digirig gibi PTT\'yi RTS\'den anahtarlayan bir arayüzde Gelişmiş Ayarlar altındaki RTS\'yi yüksek tut seçeneğini kapatın, yoksa uygulama bağlanır bağlanmaz telsiz göndermeye başlar.\n- **Uygulamadan CW göndermek için telsizin dahili keyer\'ı açık olmalı.** Kapalıyken telsiz uygulamanın gönderdiğini yok sayar.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu sürücü Ten-Tec\'in programcı referans kılavuzundan yazıldı ve bir Orion\'da denenmedi. Kısmen çalışıyorsa, telsizin menüsündeki firmware sürümüyle birlikte bildirmeniz faydalı olur.',
			'settings.station.tenTecNoCw' => 'Bu telsizin firmware\'i uygulamadan CW almıyor. Ten-Tec bunu Orion firmware 1.366\'da ekledi.',
			'settings.station.tenTecKeyerOff' => 'Telsizin dahili keyer\'ı kapalı, bu yüzden uygulamadan gönderilen CW\'yi yok sayıyor. Keyer\'ı telsizin menüsünden açın.',
			'settings.station.guohetecTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.guohetecTroubleshooting' => 'Q900\'ün iki CAT protokolü vardır ve bu seçenek FT-817 taklidi yerine telsizin kendi protokolünü kullanır. Burada FT-817\'yi değil, **Guohetec Q900**\'ü seçin — taklit daha az komut destekler ve telsiz hangisini kullandığını söylemez.\n\n- **USB-C kablosu CAT bağlantısıdır** ve ses kartını da bağlar. Bu bağlantıda hız önemli değildir; port hangi değere ayarlanırsa ayarlansın bunu yok sayar.\n- **Bu portta hiçbir şeyin RTS ya da DTR\'yi yükseltmesine izin vermeyin.** Seri kabloda bu hatlar PTT ve anahtarlamadır.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **İkinci nesil bir telsiz birinci nesilden farklı davranır.** Menu\'ye uzun basın, ardından About\'a girin: HW 2.0 ikinci nesildir.\n\nBu sürücü üreticinin yayımladığı protokolden yazıldı ve bu telsizlerden birinde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.thetisTroubleshootingTitle' => 'Telsiz bağlanmıyorsa ya da bağlanıyor ama takip etmiyorsa',
			'settings.station.thetisTroubleshooting' => 'Bu, telsizin kendisine değil, telsizi çalıştıran program olan **Thetis**\'e bağlanır: ANAN\'ın kendi CAT\'i yoktur.\n\n- **Thetis\'in CAT sunucusu çalışıyor olmalı.** Thetis\'te Setup → Serial/Network/Midi CAT → Network altında **Server Running** kutusunu işaretleyin. Bu, TCI sunucusu değildir; o ayrı bir şeydir.\n- **Port**, orada değiştirmediyseniz 13013\'tür.\n- **Başka bir bilgisayardan** bağlanmak için Thetis\'in sunucusu 127.0.0.1 yerine ağ adresini dinlemeli ve güvenlik duvarı porta izin vermelidir.\n- **Nominal güç**, drive tam açıkken verilen çıkış gücüdür: çoğu ANAN\'da 100 W, 8000DLE\'de 200 W, 10E\'de 10 W. Uygulama gücü bunun yüzdesi olarak ayarlar.\n- **CW mesajları Thetis\'in CWX keyer\'ı üzerinden gönderilir.** Bir mesaj gönderilmezse Thetis\'te CWX penceresini açıp tekrar deneyin.\n\nBu seçenek Thetis\'in yayımlanmış CAT referansından yazıldı ve bir telsizde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.tciTroubleshootingTitle' => 'Telsiz bağlanmıyorsa ya da bağlanıyor ama takip etmiyorsa',
			'settings.station.thetisTciTroubleshooting' => 'Bu, telsizin kendisine değil, telsizi çalıştıran program olan **Thetis**\'e **TCI** üzerinden bağlanır: ANAN\'ın kendi CAT\'i yoktur. Thetis\'in **TCI sunucusu** çalışıyor olmalı; bu sunucu Thetis\'in Setup bölümünde, TCP/IP CAT sunucusundan ayrı olarak ayarlanır. Bant skobu için Thetis 2.10.3.13 veya sonrası gerekir.',
			'settings.station.expertSdrTciTroubleshooting' => 'Bu, telsizi çalıştıran program olan **ExpertSDR3**\'e **TCI** üzerinden bağlanır. ExpertSDR3\'ün **TCI sunucusu** ayarlarından açılmalıdır.',
			'settings.station.tciTroubleshooting' => '- **Port**, orada değiştirmediyseniz 50001\'dir. ExpertSDR2 40001\'i kullanıyordu.\n- **Başka bir bilgisayardan** bağlanmak için sunucu 127.0.0.1 yerine ağ adresini dinlemeli ve güvenlik duvarı porta izin vermelidir.\n- **Nominal güç**, drive tam açıkken verilen çıkış gücüdür. Uygulama gücü bunun yüzdesi olarak ayarlar.\n\nBu seçenek TCI spesifikasyonundan yazıldı ve bir telsizde denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.yaesuTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.yaesuTroubleshooting' => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **CAT RTS telsizde kapalı (OFF) olmalı.** Açıkken telsiz, uygulamanın düşük tuttuğu bir el sıkışma hattını bekler. Digirig, SignaLink veya çoğu ev yapımı kabloda aynı hat PTT\'dir; onu yükseltmek vericinizi anahtarlar. Telsizin kendi USB portunda alternatif, Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** seçeneğidir. Bu ayarın yeri modele göre değişir (FT-891\'de menü **05-08**).\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **Modlar FT-891\'in tablosunu izler.** Yaesu serisinin çoğu buna uyar; ancak modlarını farklı numaralandıran bir telsizde bu modlar yanlış gösterilir ve yanlış ayarlanır. Frekans bundan etkilenmez.',
			'settings.station.ftdx3000Troubleshooting' => '**Telsizin USB portu üzerinden CAT için Menü 037 CAT SELECT, USB olmalı**; RS232C\'ye ayarlıysa CAT arkadaki jaktadır.\n\nBu seçenek yayımlanmış CAT belgelerine göre yazıldı ve bir FTDX3000\'de denenmedi. Yarım yamalak çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.yaesuRs232Troubleshooting' => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **CAT jakı RS-232\'dir.** USB-seri adaptör ve düz bağlantılı (straight-through) bir DB-9 kablosu gerekir — null-modem kablosu hatları çaprazlar ve telsiz hiçbir şey almaz.\n- **CAT RTS telsizde kapalı (OFF) olmalı.** Açıkken telsiz, Gelişmiş Ayarlar altında **RTS\'yi yüksek tut** açık değilse uygulamanın düşük tuttuğu bir el sıkışma hattını bekler.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\nBu seçenek yayımlanmış CAT belgelerine göre yazıldı ve bu telsizlerden birinde denenmedi. Yarım yamalak çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.yaesuUsbTroubleshooting' => 'Telsiz komutları alıyor ama yanıt vermiyor. Sebep neredeyse her zaman şunlardan biridir:\n\n- **Telsizin iki USB portundan ilkini kullanın.** CAT normalde ilkindedir (Windows\'ta **Enhanced** COM portu); ikincisi (**Standard**) PTT ve anahtarlama içindir. Seçici, ikisini ayırt edebildiği her durumda ilkini gösterir.\n- **Telsizde CAT RTS kapalı ya da RTS\'yi yüksek tut açık olmalı.** Telsizin **CAT RTS** menüsü açıkken telsiz, RTS düşük olduğu sürece sessiz kalır — port açılırken bir kez yanıt verip sonra susabilir. Telsizin kendi USB portu seçildiğinde Gelişmiş Ayarlar altındaki **RTS\'yi yüksek tut** açılır. Digirig, SignaLink veya çoğu ev yapımı kabloda RTS, PTT\'dir ve onu yüksek tutmak vericinizi anahtarlar: bunun yerine telsizde CAT RTS\'yi kapatın.\n- **Hız eşleşmeli**: telsizin CAT RATE menüsündeki değerle aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.',
			'settings.station.k4SerialNotes' => 'K4\'ü arkadaki USB-B (PC) soketinden bağlayın. CAT için USB-PC1 veya USB-PC2 kullanılabilir; kullanılmayan bir port seçin ve telsizdeki Serial USB-PCn: Baud Rate ayarını ona göre eşleştirin. Bu uygulama 38400 değerini önceden doldurur; gerekirse değiştirin. Başka bir uygulama diğer portu veya Ethernet\'i kullanmalıdır.\n\nBu bağlantı telsizi ve keyer\'larını kontrol eder; bu uygulamaya ses göndermez.',
			'settings.station.k4TcpNotes' => 'K4\'ün Ethernet soketini yerel ağınıza bağlayın. Ana makine adını veya IP adresini ve CAT portu olarak 9200\'ü girin. Bir panadaptör veya şelale görünürken bu uygulama aynı ana makineyi sabit 9201 portunda kullanır; CAT portunu değiştirmek spektrum portunu değiştirmez.\n\nSpektrum ana alıcıyı gösterir. Yakınlaştırma, referans ayarı ve hız kontrolleri yalnızca bu uygulamanın görüntüsünü etkiler. Ses akışı desteklenmez.',
			'settings.station.k4PowerTimeout' => 'Telsiz çıkış aralığını onaylamadığı için K4 gücü değiştirilmedi. Tekrar deneyin.',
			'settings.station.k4RemoteNotes' => 'K4\'ünüzde uzaktan erişimi etkinleştirin ve ağ şifresini girin. Main ve Sub, telsiz kontrolü ve spektrum için tek bir şifreli bağlantıyı paylaşır. Varsayılan port 9204\'tür; uzaktan bağlanırken yönlendirdiğiniz portu girin.\n\nSes çalma ve mikrofon akışı desteklenmez.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'K4\'ün Sub alıcısı kapalı',
			'settings.station.k4RemotePasswordRequired' => 'Güvenli bağlanmak için K4\'ün ağ şifresini girin.',
			'settings.station.k4RemoteHandshakeFailed' => 'K4 güvenli bir bağlantı kuramadı. Ağ şifresini ve uzaktan erişim ayarlarını kontrol edin.',
			'settings.station.k4RemoteUnreachable' => 'K4\'ün güvenli bağlantısına ulaşılamadı. Adresini, portunu ve uzaktan erişim ayarlarını kontrol edin.',
			'settings.station.k4PowerRange' => 'K4 gücü 0,1–110 W olmalıdır; transverter miliwatt çıkışı etkinken 0,0001–0,01 W.',
			'settings.station.k3CwVoxOff' => 'CW için VOX kapalı, bu yüzden telsiz yalnızca yan ton (sidetone) verir. Havaya çıkmak için telsizdeki VOX düğmesine kısaca basın.',
			'settings.station.elecraftTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.elecraftTroubleshooting' => 'Elecraft telsizler Kenwood CAT konuşur; hem KX2 hem KX3 bu şekilde denendi — her iki yönde VFO, mod değiştirme ve CW sıfır vuruşu (zero-beat) çalışıyor.\n\nTelsiz yanıt vermiyorsa sebep neredeyse her zaman şunlardan biridir:\n\n- **Hız eşleşmeli**: telsizin menüsünde **RS232** altında ayarlanan hızla aynı olmalı. Bu telsizler fabrikadan 38400 ile gelir. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n\n**Frekans doğru ama mod yanlışsa** bize bildirin. KX2 ve KX3 seçenekleri modu, telsizin durum yanıtındaki bir konumdan okur; bu konumu gördüğümüz telsizlere göre belirledik. Modu başka bir yere koyan bir firmware\'i ancak bir rapor sayesinde öğrenebiliriz.\n\nK3 hakkında henüz hiçbir rapor gelmedi; kullanıyorsanız ne olduğunu lütfen bize bildirin. K4\'ün kendi seçeneği vardır.',
			'settings.station.lab599TroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.lab599Troubleshooting' => 'TX-500 serisi Kenwood CAT konuşur. Frekans ve mod bir LiNK500MP üzerinden denendi; güç ve göstergeler Lab599\'un CAT referansına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\n- **Hız eşleşmeli**: telsizin CAT ayarıyla aynı olmalı; değiştirmediyseniz 9600\'dür. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Telsizde CAT protokolünü seçin.** TS-2000 frekans, mod ve gücü kapsar. LAB599 ise ayrıca uygulamanın telsizi DIG\'e geçirmesine, DIG\'de gönderim yaptığını görmesine ve besleme voltajını okumasına izin verir.\n- **LiNK500MP üzerinden** bağlanırken CAT kontrolünü arayüze devretmek için VFO düğmesini yaklaşık üç saniye basılı tutun.\n- **LiNK500MP\'nin modunu bağlantıya göre ayarlayın**: Bluetooth için Mode 3, Bluetooth LE için Mode 4. Başka bir modda Bluetooth LE taraması onu bulamaz.\n- **Bluetooth üzerinden** LiNK500MP iki seri port olarak eşleşir ve yalnızca biri CAT taşır. Telsiz sessiz kalırsa diğerini seçin.',
			'settings.station.lab599TroubleshootingIos' => 'TX-500 serisi Kenwood CAT konuşur. Frekans ve mod bir LiNK500MP üzerinden denendi; güç ve göstergeler Lab599\'un CAT referansına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\n- **Taramadan önce LiNK500MP\'yi Mode 4\'e**, yani Bluetooth LE moduna alın. Başka bir modda iPhone veya iPad onu bulamaz.\n- **CAT kontrolünü LiNK500MP\'ye devredin**: telsizin VFO düğmesini yaklaşık üç saniye basılı tutun.\n- **Telsizde CAT protokolünü seçin.** TS-2000 frekans, mod ve gücü kapsar. LAB599 ise ayrıca uygulamanın telsizi DIG\'e geçirmesine, DIG\'de gönderim yaptığını görmesine ve besleme voltajını okumasına izin verir.',
			'settings.station.rgoTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.rgoTroubleshooting' => 'RGO ONE, firmware 1.11 veya sonrasında (sizinkini menü 37 gösterir) USB portu üzerinden Kenwood CAT konuşur. Frekans, mod, gönderim, güç, S-metre ve CW anahtarlama telsiz üzerinde denendi.\n\n- **USB portunu kullanın.** Seri port olarak görünür ve her hızda yanıt verir: menü 22 yalnızca arkadaki TTL CAT portunun hızını ayarlar.\n- **RTS\'yi yüksek tut ve DTR\'yi yüksek tut kapalı kalsın** (Gelişmiş Ayarlar altında). Menü 32 ve 33 açıkken telsiz CW\'yi DTR ile anahtarlar ve RTS ile gönderime geçer.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Telsiz bağlanıyor ama frekans göstermiyorsa',
			'settings.station.kenwoodTroubleshooting' => 'Bu sürücü Kenwood TS-590SG ve TS-480, QRP Labs QMX ve QCX-mini ile Elecraft KX2 ve KX3 üzerinde doğrulandı. Serinin geri kalanı yayımlanmış CAT referanslarına göre yazıldı, bu yüzden sonuç ne olursa olsun lütfen bildirin.\n\nTelsiz yanıt vermiyorsa sebep neredeyse her zaman şunlardan biridir:\n\n- **Hız eşleşmeli**: telsizin CAT menüsündeki hızla aynı olmalı. Eşleşmezse telsiz anlamsız veri döndürür ya da hiçbir şey döndürmez; asla hata vermez.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.\n- **Bazı telsizlerde CAT\'in menüden etkinleştirilmesi gerekir**; bu yapılmadan hiç yanıt vermezler.\n- **Kenwood telsizler RTS bekler**: CAT portları onu el sıkışma için kullanır, bu yüzden RTS\'yi yüksek tut (Gelişmiş Ayarlar altında) açık olmalı. Bu ayar varsayılan olarak açık gelmeden önce kurulmuş bir bağlantıda kapalı olabilir. Digirig veya PTT\'yi RTS ile anahtarlayan başka bir kabloda bu ayarı kapatın, yoksa telsiz gönderime geçer.\n\n**Birçok SDR ön ucu aynı protokolü konuşur**, bu yüzden bu seçenek onlar için de denemeye değer; Elecraft telsizler ayrı olarak, Elecraft altında listelenir. Frekans doğru ama mod yanlış ya da eksikse, seri boyunca farklılık gösteren tek kısım budur — uygulama modu telsizden çıkarır, olmazsa doğrudan sorar; bu yüzden mod yalnızca biraz gecikmeli gelebilir.',
			'settings.station.statusConnected' => 'Bağlı',
			'settings.station.statusLost' => 'Bağlantı kesildi',
			'settings.station.notConfigured' => 'Yapılandırılmadı',
			'settings.station.currentConfiguration' => 'Mevcut Yapılandırma',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Mesajlar araya girmek yerine sıraya alınır',
			'settings.station.so2rQueueMessagesDescription' => 'İki telsiz kullanırken bir telsizin mesajı, diğeri gönderim yaparken onu kesmek yerine bekler.',
			'settings.station.so2rSwitch' => 'SO2R Switch',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => '${radio} içinde yerleşik',
			'settings.station.so2rSwitchComputer' => 'Bu Bilgisayar',
			'settings.station.so2rSwitchSettings' => 'SO2R switch ayarları',
			'settings.station.so2rStereo' => 'Stereo: Telsiz A solda, Telsiz B sağda',
			'settings.station.so2rListenWhileTransmitting' => 'Gönderim sırasında diğer telsizi dinle',
			'settings.station.noRadioBSelected' => 'Telsiz B seçilmedi',
			'settings.station.radioMode' => 'Telsiz Modu',
			'settings.station.keyerNotSupported' => 'Mevcut telsiz desteklemiyor',
			'settings.station.catControlPreferences' => 'CAT Kontrol Tercihleri',
			'settings.station.chooseTransceiver' => 'Telsiz seç',
			'settings.station.configurationSection' => 'Daha fazla ayrıntı',
			'settings.station.noTransceiverSelected' => 'Telsiz seçilmedi',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Ana VFO için ${name} kullan',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, zero: 'Telsiz yok', one: '${count} telsiz', other: '${count} telsiz', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} anten', other: '${count} anten', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} diğer cihaz', other: '${count} diğer cihaz', ), 
			'settings.station.equipmentInventory' => 'Ekipman Envanteri',
			'settings.station.equipmentInUse' => 'Telsiz Kontrolleri',
			'settings.station.noTransceiver' => 'Yok',
			'settings.station.peerRadioNotAvailable' => 'Mevcut değil',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => '${device} üzerinde',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} başka bir cihazda',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Bu telsiz ${device} cihazına bağlı. Bağlantısı ve ayarları o cihazda yapılandırılır.',
			'settings.station.antennaInUse' => 'Kullanılan Anten',
			'settings.station.loggedKey' => 'Kullanılan Maniple',
			'settings.station.chooseLocationSource' => 'Konumun nereden alınacağını seçin',
			'settings.station.locationFromThis' => ({required Object name}) => 'Konumu ${name} kaynağından al',
			'settings.station.systemLocation.windows' => 'Windows Konum Hizmetleri',
			'settings.station.systemLocation.macos' => 'macOS Konum Hizmetleri',
			'settings.station.systemLocation.linux' => 'Linux Konum Hizmetleri',
			'settings.station.systemLocation.browser' => 'Tarayıcı Konumu',
			'settings.station.systemLocation.device' => 'Cihaz Konumu',
			'settings.station.scopeInUse' => 'Spektrum Kaynağı',
			'settings.station.scopeRadiosOwn' => 'Telsizin kendi skobu',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'A/B Değiştir',
			'settings.station.splitCopy' => 'A\'yı B\'ye Kopyala',
			'settings.station.splitMode' => 'Mod',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX A\'da, TX ve frekans ayarı B\'de)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX ve frekans ayarı A\'da, TX B\'de)',
			'settings.station.secondReceiver' => 'İkinci Alıcı',
			'settings.station.secondReceiverFollows' => 'İkinci Alıcının İzlediği',
			'settings.station.secondReceiverFollowsNothing' => 'Hiçbiri, kendi başına ayarlanır',
			'settings.station.secondReceiverFollowsReceive' => 'Alış frekansı',
			'settings.station.secondReceiverFollowsTransmit' => 'Gönderim frekansı',
			'settings.station.keyInUse' => 'CW Anahtarlama',
			'settings.station.phoneKeying' => 'Telefon Anahtarlama',
			'settings.station.phoneKeyingNone' => 'Yok',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => '${radio} içindeki hafızalar',
			'settings.station.phoneKeyingComputer' => 'Bu bilgisayardaki ses',
			'settings.station.phoneKeyingComputerWords' => 'Bu bilgisayardaki ses ve sözcükler',
			'settings.station.phoneKeyingOff' => 'Telefon anahtarlama kapalı',
			'settings.station.computerVoiceSettings' => 'Bilgisayar Sesi',
			'settings.station.cwKeyingOptions' => 'CW Anahtarlama Seçenekleri',
			'settings.station.noneSelected' => 'Yok',
			'settings.station.moreSettings' => 'Diğer Ayarlar',
			'settings.station.icomCivTroubleshootingTitle' => 'Aynı telsiz için iki seri port görünüyorsa',
			'settings.station.icomCivTroubleshooting' => 'IC-705 dahil birçok Icom telsizi aynı anda **iki** USB seri port sunar (Icom bunlara Port A ve Port B der) ve ikisi de varsayılan olarak CI-V\'ye ayarlıdır. Ne bu uygulama ne de işletim sisteminiz bunları bundan öte ayırt edebilir: aynı USB üretici/ürün kimliği iki kez görünür, burada bazen `#2` ekiyle işaretlenir. **Doğru olan genellikle Port A\'dır** — normalde işletim sisteminizin veya tarayıcınızın listelediği ilk port; bu uygulama iki portu ayırt edebildiğinde onu önerilen olarak işaretler. Komutlar gidiyor ama telsiz hiç yanıt vermiyorsa sonra diğer portu deneyin.',
			'settings.station.civAddressTroubleshootingTitle' => 'Telsiz hiç yanıt vermiyorsa',
			'settings.station.civAddressTroubleshooting' => '- **CI-V adresi eşleşmeli**: telsizin menüsündekiyle aynı olmalı. Bu seçenek, modelin fabrika adresini önceden doldurur; ancak bir CI-V veri yolunu paylaşan bir telsizde değiştirilen şey tam da bu adrestir. Yanlış adrese gönderilen bir çerçeve sessizce yok sayılır; bu da tıpatıp ölü bir kablo gibi görünür.\n- **Hız eşleşmeli**: telsizin CI-V BAUD RATE ayarıyla (USB\'de CI-V USB Baud Rate) aynı olmalı. Telsizi burada gösterilen sayıya ayarlayın, **Auto\'ya değil**. Auto\'dayken IC-7300 dahil bazı telsizler bağlanır ve bir dakika kadar sonra yanıt vermeyi bırakır.\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-V adresi eşleşmeli**: telsizin menüsündekiyle aynı olmalı. Bu seçenek, modelin fabrika adresini önceden doldurur; ancak bir CI-V veri yolunu paylaşan bir telsizde değiştirilen şey tam da bu adrestir. Yanlış adrese gönderilen bir çerçeve sessizce yok sayılır; bu da tıpatıp ölü bir kablo gibi görünür.\n${speed}\n- **Portu başka bir uygulama tutuyor olabilir**: WSJT-X, fldigi ve rigctld portu açık tutar.',
			'settings.station.icomUsbSpeedFollows' => '- **Ayarlanacak bir hız yok.** USB üzerinden bu telsiz bilgisayarın kullandığı hızda konuşur; bu seçenek her zaman skobun ihtiyaç duyduğu hız olan 115200\'ü kullanır.',
			'settings.station.ic7610UsbSpeed' => '- **CI-V USB Baud Rate\'i 115200\'e ayarlayın**; skop buna ihtiyaç duyduğu için bu seçenek her zaman bu hızı kullanır — **Auto değil**. Başka bir hıza ayarlı telsiz sessizlikle yanıt verir.',
			'settings.station.civTransceiveTitle' => 'Uygulama telsizi geç izliyorsa',
			'settings.station.civTransceive' => 'Uygulama, telsizde yapılan bir frekans veya mod değişikliğini göstermek için birkaç saniye bekliyorsa telsizin **CI-V Transceive** ayarını açın (güncel modellerin çoğunda SET > Connectors > CI-V altında). Açıkken telsiz her değişikliği olduğu anda bildirir. Kapalıyken uygulama değişikliği ancak bir sonraki sorduğunda, birkaç saniyede bir görür.',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2**, burada önceden doldurulan `94` yerine `B6` adresiyle gelir — bunun yerine IC-7300 MK2 seçeneğini seçin.',
			'settings.station.ic705PortNote' => '\n- **IC-705**, ikisi de telsizin adını taşıyan iki USB seri port sunar. CI-V bunların **ilkindedir**; seçici, ikisini ayırt edebildiği her durumda onu gösterir.',
			'settings.station.ic7760PortNote' => '\n- **IC-7760**, sunduğu iki USB seri porttan **Port A** üzerinde CI-V konuşur.',
			'settings.station.x6100PortNote' => '\n- **X6100**, CI-V\'yi **DEV** portunda konuşur — sunduğu iki seri porttan ikincisi ve seçicinin gösterdiği port.',
			'settings.station.rigctldTroubleshootingTitle' => 'Uygulama bağlanamıyorsa',
			'settings.station.rigctldTroubleshooting' => 'Bu, telsize doğrudan değil, **kendiniz çalıştırdığınız bir rigctld servisine** bağlanır — telsizle Hamlib\'in arka ucu konuşur ve yüzlerce modeli destekler.\n\n- **Servis zaten çalışıyor olmalı**, ör. `rigctld -m 1035 -r /dev/ttyUSB0`. Telsizinizin model numarasını `rigctl -l` ile bulun.\n- **Başka bir makineden** bağlanmak için servisi `-T 0.0.0.0` ile başlatın: varsayılan olarak rigctld yalnızca çalıştığı makineden gelen bağlantıları kabul eder.\n- Servisi `-t` ile başlatmadıysanız **port** 4532\'dir.\n- Bağlandıktan sonra frekansın görünmemesi genellikle servisin kendisinin telsize ulaşamadığı anlamına gelir. Servisin çalıştığı makinede `rigctl -m 2 f` ile test edin.',
			'settings.station.flrigTroubleshootingTitle' => 'Uygulama bağlanamıyorsa',
			'settings.station.flrigTroubleshooting' => 'Bu, telsize doğrudan değil, **kendiniz çalıştırdığınız bir flrig programına** bağlanır — telsizle flrig konuşur ve çoğu marka ve modeli destekler.\n\n- **flrig zaten çalışıyor olmalı**, telsizi yapılandırılmış ve bağlı olarak.\n- **Port**, flrig yapılandırmasında (Config → Setup → Server) değiştirmediyseniz 12345\'tir.\n- **Başka bir bilgisayardan** bağlanıyorsanız flrig sunucusuna erişilebildiğinden emin olun. Tüm arayüzleri dinler, ancak güvenlik duvarınız aynı fikirde olmayabilir.\n- Bağlandıktan sonra frekans görünmüyorsa, genellikle flrig\'in kendisi telsize ulaşamıyordur. flrig ekranının telsizin frekans düğmesini takip ettiğini kontrol edin.',
			'settings.station.hrdTroubleshootingTitle' => 'Uygulama bağlanamıyorsa',
			'settings.station.hrdTroubleshooting' => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan Ham Radio Deluxe Rig Control\'e** bağlanır — telsizle HRD konuşur.\n\n- **Rig Control zaten çalışıyor olmalı** ve telsize bağlı olmalı.\n- **IP sunucusu etkin olmalı.** Rig Control diğer programlarla yalnızca onun üzerinden konuşur.\n- **Port**, IP sunucusunun ayarlarında değiştirmediyseniz 7809\'dur.\n- **Başka bir bilgisayardan** bağlanıyorsanız güvenlik duvarınızın bağlantıya izin verdiğinden emin olun.\n\nBu seçenek, HRD protokolünün yayımlanmış açıklamalarına dayanarak yazıldı ve HRD ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Uygulama bağlanamıyorsa',
			'settings.station.n3fjpTroubleshooting' => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan bir N3FJP log programına** bağlanır — telsizle N3FJP konuşur.\n\n- **Programın API\'si açık olmalı**: Settings → Application Program Interface altında **TCP API Enabled** seçeneğini işaretleyin.\n- **Port**, orada değiştirmediyseniz 1100\'dür.\n- Telsizi takip etmek veya frekansını ayarlamak için **N3FJP\'de bir telsiz arayüzü kurulu olmalı**. Arayüz yoksa yalnızca giriş penceresine yazılanları bildirir.\n- N3FJP yalnızca bant, mod ve frekans bildirir: güç ve gönderim durumu bildirmez.\n\nBu seçenek, N3FJP\'nin yayımlanmış API\'sine dayanarak yazıldı ve N3FJP ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.commanderTroubleshootingTitle' => 'Uygulama bağlanamıyorsa',
			'settings.station.commanderTroubleshooting' => 'Bu, telsize doğrudan değil, **bilgisayarınızda çalışan DXLab Commander\'a** bağlanır — telsizle Commander konuşur.\n\n- **Commander zaten çalışıyor olmalı** ve telsize bağlı olmalı.\n- **Ağ hizmeti açık olmalı**: Commander\'ın Configuration penceresindeki Radio panelinde bulunan **Net Serv** düğmesi.\n- **Port** 52002\'dir: Net Serv\'in **Base Port** değeriyle (değiştirmediyseniz 52000) başlayan bloğun üçüncü portu.\n- **Başka bir bilgisayardan** bağlanıyorsanız güvenlik duvarınızın bağlantıya izin verdiğinden emin olun.\n\nBu seçenek, Commander\'ın yayımlanmış TCP mesajlarına dayanarak yazıldı ve Commander ile denenmedi. Kısmen çalışıyorsa bunu bildirmeniz faydalı olur.',
			'settings.station.ic705TroubleshootingTitle' => 'Telsiz hiç yanıt vermiyorsa',
			'settings.station.ic705Troubleshooting' => 'Telsizin **tek** bir uzaktan kontrol oturumu vardır. Giriş yok sayılıyorsa, o oturumu neredeyse her zaman başka bir şey kullanıyordur.\n\n- **Diğer istemcileri kapatın.** Aynı telsize bağlı wfview veya RS-BA1 o tek oturumu tutar ve bu sürede buradaki giriş yok sayılır.\n- **Telsizin ağ ayarlarını kontrol edin.** WLAN açık olmalı, telsiz aynı ağda olmalı ve uzaktan kontrol (Network) işlevi etkin olmalı.\n- **Portlar eşleşmeli**: telsizin Control Port ve Serial Port (UDP) değerleriyle ya da onlara yönlendirilen portlarla. Yanlış port, kapalı bir telsiz gibi sessizlikle karşılanır.\n- Takılı kalırsa **telsizin WLAN\'ını kapatıp açın**. Bu, telsizde takılı kalmış bir oturumu güvenilir şekilde temizler.\n\n**Yanlış şifre açıkça reddedilir**, sessizlikle karşılanmaz. "Reddedildi" mesajı yerine buraya geldiyseniz sorun şifrede değildir.',
			'settings.station.icomLanTroubleshooting' => 'Telsizin **tek** bir uzaktan kontrol oturumu vardır. Giriş yok sayılıyorsa, o oturumu neredeyse her zaman başka bir şey kullanıyordur.\n\n- **Diğer istemcileri kapatın.** Aynı telsize bağlı wfview, RS-BA1 veya Icom\'un Remote Utility\'si o tek oturumu tutar ve bu sürede buradaki giriş yok sayılır.\n- **Telsizin ağ ayarlarını kontrol edin.** LAN portu bu cihazla aynı ağa bağlı olmalı, **Network Control** açık olmalı ve kullanıcı adı ile şifre telsizde bir ağ kullanıcısı olarak tanımlı olmalı.\n- **Portlar eşleşmeli**: telsizin Control Port ve Serial Port (UDP) değerleriyle ya da onlara yönlendirilen portlarla. Yanlış port, kapalı bir telsiz gibi sessizlikle karşılanır.\n- **Bağlanıyor ama hiç yanıt vermiyorsa**, buradaki CI-V adresi telsizin CI-V ADDRESS menüsündekiyle eşleşmeli. Bu seçenek, modelin fabrika adresini önceden doldurur.\n- Takılı kalırsa **telsizi kapatıp açın**.',
			'settings.station.statusStale' => 'Yanıt vermiyor',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Bağlı değil',
			'settings.station.statusConnecting' => 'Bağlanıyor…',
			'settings.station.statusDisconnecting' => 'Bağlantı kesiliyor…',
			'settings.station.statusError' => 'Bağlantı başarısız',
			'settings.station.currentRadioSettings' => 'Mevcut telsiz ayarları',
			'settings.station.antennaBands' => 'Bantlar',
			'settings.station.antennaType' => 'Anten türü',
			'settings.station.antennaTypeRequired' => 'Bir anten türü seçin',
			'settings.station.antennaTypes.dipole' => 'Dipol',
			'settings.station.antennaTypes.vertical' => 'Dikey',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Beam',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Uzun Tel / EFHW',
			'settings.station.antennaTypes.otherType' => 'Diğer',
			'settings.station.keyType' => 'Maniple türü',
			'settings.station.keyTypeRequired' => 'Bir maniple türü seçin',
			'settings.station.keyTypes.straight' => 'Düz Maniple',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (mekanik yarı otomatik)',
			'settings.station.keyTypes.fullyAutomatic' => 'Tam otomatik keyer',
			'settings.station.keyTypes.singlePaddle' => 'Tek Kollu Paddle',
			'settings.station.keyTypes.dualPaddle' => 'Çift Kollu Paddle',
			'settings.station.keyTypes.computerDriven' => 'Bilgisayar Kontrollü',
			'settings.station.keyTypes.otherType' => 'Diğer',
			'settings.station.softwareIntermediaries' => 'Aracı Yazılımlar',
			'settings.station.otherBrands' => 'Diğer Markalar',
			'settings.station.otherEquipment' => 'Diğer Ekipmanlar (Antenler, Manipleler vb.)',
			'settings.station.developmentTools' => 'Geliştirme Araçları',
			'settings.station.newAntenna' => 'Yeni Anten',
			'settings.station.newKey' => 'Yeni Maniple',
			'settings.station.newKeyer' => 'WinKeyer (K1EL veya uyumlu)',
			'settings.station.newMidiController' => 'MIDI Kontrolcüsü',
			'settings.station.newGpsReceiver' => 'GPS Alıcısı (USB, Seri veya Ağ)',
			'settings.station.newGpsd' => 'gpsd (GPS Daemon)',
			'settings.station.midi.name' => 'Ad',
			'settings.station.midi.device' => 'Cihaz',
			'settings.station.midi.deviceNone' => 'Bir cihaz seçin',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (bağlı değil)',
			'settings.station.midi.statusConnected' => 'Bağlı',
			'settings.station.midi.statusWaiting' => 'Bağlı değil — takın veya açın',
			'settings.station.midi.statusNoDevice' => 'Bu kontrolcünün hangi cihaz olduğunu seçin',
			'settings.station.midi.statusUnavailable' => 'MIDI bu cihazda kullanılamıyor',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Açılamadı: ${message}',
			'settings.station.midi.lastMessage' => 'Son mesaj',
			'settings.station.midi.lastNone' => 'Ne gönderdiğini görmek için bir kontrolü hareket ettirin',
			'settings.station.midi.notMapped' => 'atanmamış',
			'settings.station.midi.shortcut' => ({required Object command}) => '${command} kısayolu',
			'settings.station.midi.sectionRadioA' => 'Telsiz A',
			'settings.station.midi.sectionRadioB' => 'Telsiz B',
			'settings.station.midi.radioBNeedsSo2r' => 'Telsiz B kontrolleri yalnızca SO2R açıkken çalışır.',
			'settings.station.midi.sectionKeying' => 'Mesajlar',
			'settings.station.midi.learn' => 'Öğren',
			'settings.station.midi.learning' => 'Bir kontrolü hareket ettirin…',
			'settings.station.midi.clear' => 'Temizle',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Bir buton veya pad gerekli — başka birini deneyin',
			'settings.station.midi.needsEncoder' => 'CC gönderen bir döner düğme gerekli — başka birini deneyin',
			'settings.station.midi.needsFader' => 'Bir döner düğme veya sürgü gerekli — başka birini deneyin',
			'settings.station.midi.coding' => 'Kodlama',
			'settings.station.midi.codings.relative' => 'Göreli (otomatik)',
			'settings.station.midi.codings.twos' => 'Göreli (ikiye tümleyen)',
			'settings.station.midi.codings.offset64' => 'Göreli (64 ofset)',
			'settings.station.midi.codings.sign' => 'Göreli (işaret biti)',
			'settings.station.midi.codings.absolute' => 'Mutlak düğme',
			'settings.station.midi.step' => 'Adım',
			'settings.station.midi.stepCw' => 'CW adımı',
			'settings.station.midi.pttHold' => 'Basılı Tut',
			'settings.station.midi.pttToggle' => 'Aç/Kapat',
			'settings.station.midi.pttMode' => 'PTT modu',
			'settings.station.midi.settingsFor' => ({required Object target}) => '${target} ayarları',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · kanal ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · kanal ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · kanal ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO Kaba',
			'settings.station.midi.targets.vfoFine' => 'VFO İnce',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Güç',
			'settings.station.midi.targets.wpm' => 'Keyer Hızı',
			'settings.station.midi.targets.bandUp' => 'Bant Yukarı',
			'settings.station.midi.targets.bandDown' => 'Bant Aşağı',
			'settings.station.midi.targets.modeNext' => 'Sonraki Mod',
			'settings.station.midi.targets.passbandLow' => 'Geçiş Bandı Alt Kenarı',
			'settings.station.midi.targets.passbandHigh' => 'Geçiş Bandı Üst Kenarı',
			'settings.station.midi.targets.afGain' => 'AF Kazancı',
			'settings.station.midi.targets.rfGain' => 'RF Kazancı',
			'settings.station.midi.targets.mute' => 'Sessiz',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Mesaj ${n}',
			'settings.station.midi.targets.stop' => 'Gönderimi Durdur',
			'settings.station.midi.ignored.noRadio' => 'telsiz yok',
			'settings.station.midi.ignored.so2rOff' => 'SO2R kapalı',
			'settings.station.midi.ignored.dataMode' => 'Dijital modda değil',
			'settings.station.midi.ignored.noPtt' => 'bu telsizde uygulamanın basabileceği bir PTT yok',
			'settings.station.midi.ignored.notPhone' => 'PTT\'ye yalnızca Telefon modlarında basılır',
			'settings.station.midi.ignored.keyedElsewhere' => 'PTT\'ye zaten başka yerden basılmış — dokunulmadı',
			'settings.station.midi.ignored.unsupported' => 'telsiz bunu bildirmiyor',
			'settings.station.midi.ignored.noMovement' => 'hareket yok',
			'settings.station.midi.ignored.muteNeedsAf' => 'bu telsiz sesi AF kazancıyla kısar — önce AF Kazancı kontrolünü bir kez hareket ettirin',
			'settings.station.keyViaRadio' => ({required Object radio}) => '${radio} içindeki CAT Keyer',
			'settings.station.keyOnDevice' => ({required Object device}) => '${device} üzerindeki maniple',
			'settings.station.trackStationInfo' => 'Her QSO İçin İstasyon Bilgisini Kaydet',
			'settings.station.includeStationInfoInAdif' => 'ADIF dışa aktarımlarına dahil et',
			'settings.station.whatToTrack' => 'Neler kaydedilsin?',
			'settings.station.trackFieldRig' => 'Telsiz',
			'settings.station.trackFieldPower' => 'Güç',
			'settings.station.watts' => 'Watt',
			'settings.station.trackFieldAntenna' => 'Anten',
			'settings.station.trackFieldKey' => 'CW Maniplesi',
			'settings.station.placeholderConnectDelay' => 'Bağlantı gecikmesi (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Simüle edilen el sıkışmanın ne kadar sürdüğü. Boş veya 0 ise hemen bağlanır.',
			'settings.station.placeholderDropAfter' => 'Bağlantıyı kesme süresi (saniye)',
			'settings.station.placeholderDropAfterDescription' => 'Yeniden bağlanma yolunu denemek için bağlantıyı kendiliğinden kapatır. Boş veya 0 ise bağlantı hiç kesilmez.',
			'settings.station.placeholderFailConnect' => 'Bağlantı her zaman başarısız olsun',
			'settings.station.placeholderConnectFailure' => 'Bu ekipmana bağlantıyı reddetmesi söylendi',
			'settings.station.placeholderFreq' => 'Frekans (kHz)',
			'settings.station.placeholderFreqDescription' => 'Bu telsizin başlangıç frekansı. Sonrasında uygulama onu nereye ayarlarsa onu bildirir.',
			'settings.station.placeholderMode' => 'Mod',
			'settings.station.placeholderModeDescription' => 'Bu telsizin başlangıç modu, ör. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Güç (watt)',
			'settings.station.placeholderPurpose' => 'Loglama için hangi telsizi kullandığınızı takip etmek amacıyla bu telsizi kullanın',
			'settings.station.placeholderReplyDelay' => 'Yanıt gecikmesi (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Bu telsizin bir değişikliği bildirmesinin ne kadar sürdüğü. Boş veya 0 ise hemen yanıtlar.',
			'settings.station.cwKeyerField' => 'CAT CW keyer',
			'settings.station.cwKeyerFieldDescription' => 'Bu telsizin CAT üzerinden metinden CW gönderip göndermediği. Uygulamanın tanımadığı bir telsiz için kapalı.',
			'settings.station.voiceMemories' => 'Ses hafızaları',
			'settings.station.voiceMemoriesDescription' => 'Telsizin CAT üzerinden kaç ses hafızası çalabildiği. Hiç yoksa 0.',
			'settings.station.voiceMemoriesInvalid' => '0 veya daha büyük bir tam sayı',
			'settings.station.provides' => 'Sağladıkları',
			'settings.station.providesScope' => 'Bant Skobu',
			'settings.station.providesKeyer' => 'CW Keyer',
			'settings.station.providesVoice' => 'Sesli Keyer',
			'settings.station.providesSwitch' => 'Anten Switch',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Ses Mikseri',
			'settings.station.providesSo2rController' => 'SO2R Kontrolcü',
			'settings.station.providesAntenna' => 'Anten',
			'settings.station.providesKey' => 'CW Maniplesi',
			'settings.station.yaesuMeterCapture' => 'Gösterge değerlerini yakala',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Gönderim sırasında telsizin çıkış gücü göstergesini ve yüksek SWR bayrağını okur, ham değerleri loga yazar. Yaesu\'nun yayımlamadığı ölçeği oluşturmak içindir — değerler göstergelerde görüntülenmez.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Alım sırasında telsizin S-metresini, gönderim sırasında ise güç, SWR, COMP ve ALC göstergelerini okur ve ham değerleri loga yazar. Kenwood\'un yayımlamadığı ölçekleri oluşturmak içindir.',
			'settings.station.yaesuMeterCaptureDescription' => 'Gönderim sırasında telsizin PO, SWR ve ALC göstergelerini okur, ham değerleri loga yazar. Yaesu\'nun yayımlamadığı ölçeği oluşturmak içindir — değerler göstergelerde görüntülenmez.',
			'settings.station.telemetryInterval' => 'Gösterge okuma aralığı (ms)',
			'settings.station.telemetryIntervalDescription' => 'Telsiz gönderim yaparken göstergelerinin ne sıklıkla okunacağı. Bu bağlantının kaldırabileceği en hızlı değer için boş bırakın, en fazla 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => '${min} ile ${max} arasında tam sayı milisaniye',
			'settings.station.pollInterval' => 'Boşta sorgulama aralığı (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Frekans ve mod değişmezken telsize bunların ne sıklıkla sorulacağı. ${fallback} ms için boş bırakın.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => '${min} ile ${max} arasında tam sayı milisaniye',
			'settings.station.ratedPower' => 'Nominal güç (W)',
			'settings.station.ratedPowerDescription' => 'Bu telsizin tam sürüşte verdiği güç. SDR programı gücü bunun bir oranı olarak ayarlar. 100 W için boş bırakın.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => '1 ile ${max} arasında tam sayı watt',
			'settings.station.advancedSettings' => 'Gelişmiş Ayarlar',
			'settings.station.placeholderSwr' => 'SWR değeri',
			'settings.station.placeholderSwrDescription' => 'Bu telsizin gönderim sırasında SWR göstergesinde bildirdiği değer. 1,8\'in üzerinde panel uyarır.',
			'settings.station.placeholderSwrInvalid' => '1 veya daha büyük bir sayı',
			'settings.station.keyerNone' => 'Yok',
			'settings.station.cwDialect' => 'CW anahtarlama lehçesi',
			'settings.station.cwDialectDescription' => 'Bu telsizin KY komutunun hangi biçimini kullandığı. Yok, CAT üzerinden CW anahtarlama olmadığı anlamına gelir.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, 24 karaktere tamamlanmış)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY metni)',
			'settings.station.voiceDialect' => 'Sesli keyer lehçesi',
			'settings.station.voiceDialectDescription' => 'Bu telsizin ses hafızalarını CAT üzerinden nasıl çaldığı. Yok, CAT üzerinden ses hafızası olmadığı anlamına gelir. Lehçe seçili olup sayı girilmemişse lehçenin varsayılan sayısı geçerli olur.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, TS-590 tarzı)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB ve DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (tuş basışları)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S, KDVR3 ile (tuş basışları)',
			'settings.station.placeholderDiagnostic' => 'Simüle',
			'settings.station.placeholderWholeNumberInvalid' => '0 veya daha büyük bir tam sayı olmalı',
			'settings.station.placeholderFreqInvalid' => 'kHz cinsinden, sıfırdan büyük bir frekans olmalı',
			'settings.station.placeholderModeInvalid' => 'Bir mod adı olmalı, ör. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenler',
			'settings.station.simulatedSwitchRadios' => 'Telsiz portları',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => '${min} ile ${max} arasında bir tam sayı',
			'settings.station.switchLayout' => 'Düzen',
			'settings.station.switchLayoutDescription' => 'Telsizlerinizin switch\'in hangi tarafına takılı olduğu.',
			'settings.station.switchLayoutRequired' => 'Switch\'in nasıl bağlandığını seçin',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Switch "${command}" komutunu reddetti (hata ${code})',
			'settings.station.switchBusyTransmitting' => 'Bu port gönderim yapıyor — anten değiştirilmedi',
			'settings.station.switchNoAntenna' => 'Yok',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} Anten, ${radios} Telsiz',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} Anten, 1 Telsiz',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 Anten, ${radios} Telsiz',
			'settings.station.switchCommonPort' => 'Ortak',
			'settings.station.dcnAddress' => 'Cihaz adresi',
			'settings.station.dcnAddressDescription' => 'Modülün DIP switch\'lerinde ayarlanan adres. Koaksiyel röle modülü fabrikadan 2 olarak çıkar.',
			'settings.station.dcnAddressRequired' => '1 ile 99 arasında bir cihaz adresi olmalı',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'bant verisini izler',
			'settings.station.switchPortTransmittingHint' => 'gönderim yapıyor — şu anda değiştirilemez',
			'settings.station.switchCurrentStateHeader' => 'Mevcut Durum',
			'settings.station.switchCurrentStateDescription' => 'Her telsiz portunun şu anda hangi antende olduğu. Değişiklikler hemen geçerli olur.',
			'settings.station.switchWiringHeader' => 'Kablolama',
			'settings.station.switchWiringDescription' => 'Her anten portuna bildiğiniz bir ad verin ve hangi anteninizin ona bağlı olduğunu seçin.',
			'settings.station.switchPortNamePlaceholder' => 'Verdiğiniz ad',
			'settings.station.switchPortAntenna' => 'Anten',
			'settings.station.switchPortInhibitedHint' => 'gönderim engellendi',
			'settings.station.rotatorAxes' => 'Eksenler',
			'settings.station.rotatorAxesDescription' => 'Rotorun yalnızca azimutta mı, yoksa elevasyonda da mı (G-5500 veya benzeri) döndüğü.',
			'settings.station.rotatorAxesAzimuth' => 'Yalnızca azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut ve elevasyon',
			'settings.station.rotatorAzimuthOffset' => 'Azimut ofseti',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Kontrolcünün sıfırı gerçek kuzey değilse, okuduğu değere eklenecek derece. Dönüşler buna göre düzeltilir.',
			'settings.station.rotatorElevationOffset' => 'Elevasyon ofseti',
			'settings.station.rotatorAzimuthMin' => 'En düşük azimut',
			'settings.station.rotatorAzimuthMax' => 'En yüksek azimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'Kontrolcünün kendi derecesiyle. Bindirmeli (overlap) bir rotor için 360\'ın üzerinde; rotor o zaman kısa yoldan döner.',
			'settings.station.rotatorElevationMin' => 'En düşük elevasyon',
			'settings.station.rotatorElevationMax' => 'En yüksek elevasyon',
			'settings.station.rotatorElevationMaxDescription' => 'Kontrolcünün kendi derecesiyle. Ters dönebilen (flip) bir rotor için 90\'ın üzerinde.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => '${min} ile ${max} arasında tam derece',
			'settings.station.rotatorLimitsInvalid' => 'En düşük sınır en yüksek sınırın altında olmalı',
			'settings.station.rotatorPollInterval' => 'Sorgulama aralığı (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Rotora nereye baktığının ne sıklıkla sorulacağı. ${fallback} ms için boş bırakın.',
			'settings.station.rotatorAxesRequired' => 'Rotorun hangi eksenlerde döndüğünü seçin',
			'settings.station.rotatorRefused' => 'Kontrolcü bir komutu reddetti. GS-232 moduna ayarlı olduğunu kontrol edin.',
			'settings.station.buddihexStuck' => 'Direk, en son gönderildiği yere varmadan dönmeyi bıraktı. Önünde bir engel olup olmadığını kontrol edin, ardından bu uyarıyı temizlemek için onu bulunduğu yerden 5°\'den fazla döndürün.',
			'settings.station.buddihexCompassMissing' => 'Rotor kontrolcüsü pusulasını bulamıyor. Pusulanın kontrolcü kartına olan kablolamasını kontrol edin.',
			'settings.station.buddihexCompassNotReady' => 'Rotorun pusulası henüz hazır değil. Bu durum düzelmezse kontrolcüyü kapatıp açın.',
			'settings.station.buddihexCompassCalibration' => 'Rotorun pusulası, kontrolcü başlarken kalibrasyon kontrolünden geçemedi. Yeniden kontrol etmek için kontrolcüyü kapatıp açın.',
			'settings.station.buddihexFault' => 'Rotor kontrolcüsü pusulasında bir arıza bildiriyor.',
			'settings.station.buddihexTroubleshooting' => 'BuddiHex rotor kontrolcüsü WiFi üzerinden, 4210 numaralı UDP portunda yanıt verir:\n\n- **Kendi WiFi ağında**, yani kurulana kadar oluşturduğu ağda (ESP- ve altı harf ve rakamla adlandırılır), adresi 192.168.4.1\'dir. Önce bu cihazda o ağa katılın.\n- **Sizin WiFi ağınızda**, kontrolcünün web sayfasında ağınızı girdikten sonra, yönlendiricinizin ona verdiği adresi kullanın: yönlendiricinin cihaz listesinde kontrolcü ESP- ve aynı altı harf ve rakamla görünür.\n- **Her açılıştan sonra yönünü kalibre edin**: anteni gerçek kuzeye çevirin, ardından kontrolcünün web sayfasında Calibrate North\'a basın. Kapatıldığında kalibrasyonu unutur ve o zamana kadar pusulanın manyetik yönünü bildirir.\n- **Mac, iPhone veya iPad\'de** Ham2K Power Logger\'ın Yerel Ağ erişimine ihtiyacı vardır (Ayarlar → Gizlilik ve Güvenlik → Yerel Ağ).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld komutu reddetti (Hamlib hatası ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld rotorun nereye baktığını okuyamadı (Hamlib hatası ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld bu yönü rotorun sınırları dışında olduğu için reddetti (Hamlib hatası ${code}). rotctld\'nin hangi sınırlarla başlatıldığını kontrol edin.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld rotordan yanıt alamadı (Hamlib hatası ${code}). Rotorun, rotctld\'nin çalıştığı bilgisayara olan bağlantısını kontrol edin.',
			'settings.station.rotctldUnreadable' => 'Bu portta bir şey yanıt veriyor, ancak rotctld gibi değil. Sunucu adresini ve portu kontrol edin.',
			'settings.station.rotctldTroubleshooting' => 'Bu, rotora doğrudan değil, **kendiniz çalıştırdığınız bir rotctld servisine** bağlanır — kontrolcüyle Hamlib\'in arka ucu konuşur ve çoğu kontrolcüyü destekler.\n\n- **Servis zaten çalışıyor olmalı**, ör. bir GS-232A için `rotctld -m 601 -r /dev/ttyUSB0`. Kontrolcünüzün model numarasını `rotctl -l` ile bulun.\n- **Başka bir bilgisayardan** bağlanıyorsanız o bilgisayarın güvenlik duvarında 4533 portuna izin verin. rotctld, `-T` ile başlatılmadıkça her adresi dinler.\n- **Port**, servisi `-t` ile başlatmadıysanız 4533\'tür.\n- **PstRotator** da yanıt verir; tracker olarak **Gpredict** seçili ve Tracking açık olmalıdır.\n- Dönüşler yalnızca rotctld\'nin uyguladığı sınırlara kadar gider; bu sınırları kendisi bildirir — başlatırken `-C min_az=…,max_az=…` ile ayarlayın. Buradaki ofsetler, sıfırı gerçek kuzey olmayan kontrolcüler içindir.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} cihaz', other: '${count} cihaz', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Uydular aranıyor',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Aranıyor · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} uydu', other: '${count} uydu', ), 
			'settings.station.everywareUser' => 'Kullanıcı',
			'settings.station.everywareUserDescription' => 'Yalnızca sunucu giriş istediğinde. Aksi halde boş bırakın.',
			'settings.station.everywarePassword' => 'Şifre',
			'settings.station.everywareNeedsLogin' => 'Bu sunucu kullanıcı adı ve şifre istiyor.',
			'settings.station.everywareLoginRefused' => 'Sunucu bu kullanıcı adını ve şifreyi reddetti.',
			'settings.station.everywareServerOffline' => 'Önce Everyware sunucusuna bağlanın.',
			'settings.station.everywareRotorUnreachable' => 'Sunucu bu rotorun kontrolcüsüne ulaşamıyor.',
			'settings.station.everywareDeviceGone' => 'Sunucuda artık bu cihaz yok.',
			'settings.station.everywareNoDirectionOpen' => 'Tüm yönler başka bir switch tarafından kilitlenmiş.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} başka bir switch tarafından kilitlenmiş.',
			'settings.station.everywareDevicesHeader' => 'Cihazlar',
			'settings.station.everywareDevicesDescription' => 'Açılan her biri, bu listede ve her panelde ayrı bir ekipman olur. Birini kapatmak onu kaldırır.',
			'settings.station.everywareDevicesDisconnected' => 'Bu sunucunun rotorlarını ve switch\'lerini görmek için bağlanın.',
			'settings.station.everywareDevicesLastSeen' => 'Bağlı değil: bunlar, son bağlantıda sunucuda olanlar.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Switch',
			'settings.station.everywareKindMap' => 'Yön switch\'i',
			'settings.station.everywareKindBand' => 'Bant switch\'i',
			'settings.station.everywareKindBank' => 'Açma/kapama switch bankası, henüz desteklenmiyor',
			'settings.station.everywareKindStack' => 'Stack, henüz desteklenmiyor',
			'settings.station.everywareFollowHeader' => 'Otomatik Geçiş',
			'settings.station.everywareFollowRadio' => 'Takip edilen',
			'settings.station.everywareFollowRadioA' => 'Telsiz A',
			'settings.station.everywareFollowRadioB' => 'Telsiz B (SO2R)',
			'settings.station.everywareFollowBand' => 'Telsizin bandını takip et',
			'settings.station.everywareFollowBandDescription' => 'Ana telsizin frekansı her değiştiğinde onu kapsayan pozisyonu seçer. İstasyonu paylaşan diğerleri de geçişi görür.',
			'settings.station.everywareFollowBearing' => 'Çalışılan istasyona yönlendir',
			'settings.station.everywareFollowBearingDescription' => 'Çağrı alanındaki istasyon her değiştiğinde ona en yakın yönü seçer. İstasyonu paylaşan diğerleri de geçişi görür.',
			'settings.station.everywareTroubleshooting' => 'Bu, bir **GH Everyware sunucusuna** bağlanır; bu program bir istasyonun Green Heron rotorlarını ve switch\'lerini ağ üzerinden paylaşır.\n\n- **Port**, sunucu başka bir portta kurulmadıysa 17220\'dir. İstasyonun ağının dışından bağlanırken yönlendirici bu portu sunucunun bilgisayarına aktarmalıdır.\n- **Kullanıcı ve şifre** yalnızca sunucuda kullanıcı doğrulaması açıksa gerekir. Aksi halde ikisini de boş bırakın.\n- **Sunucu sınırlı sayıda istemci kabul eder**, aksi ayarlanmadıysa dört. Dolduğunda başka bir istemciyi kapatıp yeniden bağlanın.\n- Bağlandıktan sonra **Cihazlar** altında istediğiniz rotorları ve switch\'leri işaretleyin. Her biri bu listede ve her panelde ayrı bir ekipman olur.\n- **İstasyonu başka operatörler de paylaşıyor olabilir.** Burada bir rotoru döndürmek veya anten değiştirmek onu herkes için değiştirir.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator yalnızca bunun için ayarlandıktan sonra yanıt verir, aksi halde hiçbir şey söylemez:\n\n- PstRotator\'ın Setup menüsünden **UDP Control\'ü açın**.\n- **Portu eşleştirin**: Communication → UDP Control Port, değiştirilmediyse 12000. PstRotator bir üst porttan (12001) yanıt verir; o port bu cihazda boş olmalı.\n- **PstRotator\'ı kontrolcüsüne bağlayın.** Bağlanmadan UDP üzerinden hiçbir şey yanıtlamaz.\n- PstRotator\'ı çalıştıran PC\'de ve yanıtları dinleyen bu cihazda **güvenlik duvarından geçmesine izin verin**.\n- **Mac, iPhone veya iPad\'de** Ham2K Power Logger\'ın Yerel Ağ erişimine ihtiyacı vardır (Ayarlar → Gizlilik ve Güvenlik → Yerel Ağ).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Mevcut Durum: ${position}',
			'settings.station.rotatorDisconnected' => 'bağlı değil',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevasyon',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Kontrolcünün konumunu bildirmesi bekleniyor…',
			'settings.station.rotatorNotResponding' => 'yanıt vermiyor',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Bu rotorun sınırlarının izin verdiği ölçüde ${heading} yönüne dönülüyor',
			'settings.station.rotatorTargetAzimuth' => 'Azimuta dön',
			'settings.station.rotatorTargetAzimuthShort' => 'Az\'a dön',
			'settings.station.rotatorTargetElevation' => 'Elevasyona dön',
			'settings.station.rotatorTargetElevationShort' => 'El\'e dön',
			'settings.station.rotatorAzimuthInvalid' => '0 ile 360 arasında olmalı',
			'settings.station.rotatorElevationInvalid' => '0 ile 180 arasında olmalı',
			'settings.station.rotatorTurn' => 'Döndür',
			'settings.station.rotatorStop' => 'Durdur',
			'settings.station.amplifierDisconnected' => 'Bağlı değil',
			'settings.station.amplifierOperate' => 'Çalışma',
			'settings.station.amplifierStandby' => 'Bekleme',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Düşük',
			'settings.station.amplifierLevelMid' => 'Orta',
			'settings.station.amplifierLevelHigh' => 'Yüksek',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'bant yok',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Kapalı veya yanıt vermiyor',
			'settings.station.amplifierWaiting' => 'Amplifikatörün durumunu bildirmesi bekleniyor…',
			'settings.station.amplifierHeldOn' => 'Bu bilgisayar tarafından açık tutuluyor. Bu sürdükçe kendi güç anahtarı onu kapatamaz: Gücü Kapat\'ı kullanın.',
			'settings.station.amplifierKeyOperate' => 'Çalışma',
			'settings.station.amplifierKeyStandby' => 'Bekleme',
			'settings.station.amplifierKeyTune' => 'Tune',
			'settings.station.amplifierKeyAntenna' => 'Anten',
			'settings.station.amplifierKeyInput' => 'Giriş',
			'settings.station.amplifierKeyLevel' => 'Güç Seviyesi',
			'settings.station.amplifierKeyBandDown' => 'Bant Aşağı',
			'settings.station.amplifierKeyBandUp' => 'Bant Yukarı',
			'settings.station.amplifierPowerOn' => 'Gücü Aç',
			'settings.station.amplifierPowerOff' => 'Gücü Kapat',
			'settings.station.amplifierPowerUnsupported' => 'Bu bağlantı amplifikatörü açamaz. Bunun için bir bilgisayarda amplifikatörün kendi portunun DTR hattı gerekir.',
			'settings.station.amplifierPowerFailed' => 'Port DTR hattını değiştirmedi.',
			'settings.station.amplifierPowerDisconnected' => 'Bağlı değil, bu yüzden amplifikatöre hiçbir şey gönderilmedi.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Amplifikatör alarmı',
			'settings.station.amplifierWarnings.noAntenna' => 'Anten seçilmedi',
			'settings.station.amplifierWarnings.antennaSwr' => 'Yüksek anten SWR\'si',
			'settings.station.amplifierWarnings.noBand' => 'Geçerli bant yok',
			'settings.station.amplifierWarnings.powerLimit' => 'Güç sınırı aşıldı',
			'settings.station.amplifierWarnings.overheating' => 'Aşırı ısınma',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner mevcut değil',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Güç olmadan tune ediliyor',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner bypass edildi',
			'settings.station.amplifierWarnings.heldByRemote' => 'Uzaktan açık tutuluyor',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Birleştirici aşırı ısınıyor',
			'settings.station.amplifierWarnings.combinerFault' => 'Birleştirici arızası',
			'settings.station.amplifierWarnings.generic' => 'Uyarı',
			'settings.station.amplifierAlarms.swr' => 'SWR sınırın üzerinde',
			'settings.station.amplifierAlarms.protection' => 'Koruma devreye girdi',
			'settings.station.amplifierAlarms.overdrive' => 'Giriş aşırı sürüldü',
			'settings.station.amplifierAlarms.overheating' => 'Aşırı ısınma',
			'settings.station.amplifierAlarms.combinerFault' => 'Birleştirici arızası',
			'settings.station.amplifierAlarms.generic' => 'Devreye girdi',
			'settings.station.configUnreadable' => 'Bu telsizin kayıtlı ayarları okunamadı. Ayarlarını açıp yeniden girin ya da kaldırıp tekrar ekleyin.',
			'settings.station.serialUnavailableHere' => 'iPhone veya iPad\'de seri portlar kullanılamaz. Bu telsizi Bluetooth veya ağ üzerinden bağlayın.',
			'settings.station.transportUnavailableHere' => 'Bu telsizin bağlantısı bu cihazda kullanılamıyor.',
			'settings.station.autoConnectHeld' => 'Bu uygulama bu telsize son bağlandığında yanıt vermeyi bıraktı, bu yüzden bu kez kendiliğinden bağlanmadı. Tekrar denemek için Bağlan\'a basın.',
			'settings.offlineData.title' => 'Çevrimdışı Veri',
			'settings.offlineData.noFiles' => 'Veri dosyası yok',
			'settings.offlineData.noFilesDescription' => 'Çevrimdışı verilerini buraya indirmek için aktivite veya sorgu uzantılarını etkinleştirin.',
			'settings.offlineData.refresh' => 'Yenile',
			'settings.offlineData.refreshing' => 'Yenileniyor…',
			'settings.offlineData.updateAll' => 'Tümünü Güncelle',
			'settings.offlineData.updatingAll' => 'Tüm veri dosyaları güncelleniyor…',
			'settings.offlineData.neverDownloaded' => 'Hiç indirilmedi',
			'settings.offlineData.updatedJustNow' => 'Az önce güncellendi',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => '${days}g önce güncellendi',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => '${days}g ${hours}sa önce güncellendi',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => '${hours}sa önce güncellendi',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => '${hours}sa ${minutes}dk önce güncellendi',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => '${minutes}dk önce güncellendi',
			'settings.offlineData.lastDownloadRefused' => ({required Object existing, required Object imported}) => 'Son indirmede ${existing} kayıttan yalnızca ${imported} tanesi vardı ve kullanılmadı. Kabul etmek için yenileyin.',
			'settings.offlineData.extensionsSection' => 'Uzantılar',
			'settings.profiles.notSet' => 'Ayarlanmadı',
			'settings.profiles.personalInfo' => 'Kişisel Bilgiler',
			'settings.profiles.personalInfoNote' => 'Bu bilgiler, gönderimler için gerektiğinde oluşturulan loglara eklenebilir',
			'settings.profiles.name' => 'Ad',
			'settings.profiles.email' => 'E-posta',
			'settings.profiles.club' => 'Kulüp',
			'settings.profiles.arrlSection' => 'ARRL Bölümü',
			'settings.profiles.racSection' => 'RAC Bölümü',
			'settings.profiles.section' => 'Bölüm',
			'settings.search.clear' => 'Temizle',
			'settings.search.hint' => 'Tercihlerde ara',
			'settings.developer.developerModeDescription' => 'Geliştirici uyarılarını, hata ayıklama loglarını ve araçlarını etkinleştir.',
			'settings.developer.experiments' => 'Denemeler',
			'settings.developer.showIdleMetrics' => 'Boşta kalma ölçümlerini göster',
			'settings.developer.showIdleMetricsDescription' => 'Uzantı motorunun son bir saniyede ne kadar boşta kaldığını durum çubuğunda göster. 10 ve 60 saniyelik ortalamalar için dokunun.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '%${percent} boşta',
			'settings.developer.idleMetricsAverages' => 'Boşta ort.:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}sn %${percent}',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} etkin', other: '${count} etkin', ), 
			'settings.developer.patchTrack' => 'Kod Yaması Kanalı',
			'settings.developer.patchTrackDescription' => 'Bu cihazın internet üzerinden takip ettiği kod yaması halkası. Daha cesur halkalar düzeltmeleri daha erken ama daha az test edilmiş olarak alır. Kod yamaları bir sonraki yeniden başlatmada uygulanır.',
			'settings.developer.trackStable' => 'Kararlı',
			'settings.developer.trackUnstable' => 'Kararsız',
			'settings.developer.trackBleeding' => 'Deneysel',
			'settings.developer.checkingTrack' => ({required Object track}) => '"${track}" kanalında kod yaması kontrol ediliyor…',
			'settings.developer.patchDownloaded' => 'Kod yaması indirildi — uygulamak için uygulamayı yeniden başlatın.',
			'settings.developer.noNewPatch' => ({required Object track}) => '"${track}" kanalında yeni kod yaması yok.',
			'settings.developer.noPatchInstalled' => 'Yüklü kod yaması yok — yayımlanan build çalışıyor.',
			'settings.developer.runningPatch' => ({required Object patch}) => '#${patch} numaralı kod yaması çalışıyor.',
			'settings.developer.deepLinks' => 'Derin bağlantılar',
			'settings.developer.registerUrlSchemes' => 'URL şemalarını kaydet',
			'settings.developer.registerUrlSchemesDescription' => 'com.ham2k:// bağlantılarının uygulamanın bu kopyasını açmasına izin ver',
			'settings.developer.registerUrlSchemesDone' => 'Bu kopya artık com.ham2k:// bağlantılarını açıyor',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Kaydedilemedi: ${error}',
			'settings.developer.diagnostics' => 'Tanılama',
			'settings.developer.importExport' => 'İçe / Dışa Aktarma',
			'settings.developer.systemInformation' => 'Sistem Bilgisi',
			'settings.developer.appVersion' => 'Uygulama Sürümü',
			'settings.developer.dataFolder' => 'Veri Klasörü',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Başlatıldı',
			'settings.developer.loading' => '(yükleniyor…)',
			'settings.developer.panelLoadFailed' => 'Bu ayar paneli yüklenemedi.',
			'settings.developer.extDevServer' => 'Uzantı Geliştirme Sunucusu',
			'settings.developer.extensionSettings' => 'Uzantı Ayarları',
			'settings.developer.extDevServerDescription' => 'Uzantıları ağınızdaki bir geliştirme sunucusundan yükleyin ve kaydettikçe yeniden yükleyin.',
			'settings.developer.extDevServerAddress' => 'Sunucu adresi',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Bağlan',
			'settings.developer.extDevServerDisconnect' => 'Bağlantıyı Kes',
			'settings.developer.extDevServerConnecting' => 'Bağlanıyor…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} uzantı sunuluyor: ${keys}', other: '${count} uzantı sunuluyor: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Bağlı değil',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Son yeniden yükleme: ${key}, ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} uzantı derlenemiyor', other: '${count} uzantı derlenemiyor', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Sunucudan yüklenmedi: ${reasons}',
			'settings.developer.extDevLink' => 'Bu bilgisayardaki geliştirici araçları',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'Bir uzantının klasöründe çalıştırılan h2kext-dev, onu yüklemek için buraya başvurur (port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Geliştirici araçlarını dinlemeye hazırlanılıyor…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${ports} portlarının hepsi kullanımda.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${port} portu kullanımda.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Geliştirici araçları bu uygulamaya ulaşamıyor: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => '${tool} aracından bir uzantı çalıştırılsın mı?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool}, ${keys} uzantısını ${dir} klasöründen yüklemek ve siz kaydettikçe yeniden yüklemek istiyor.',
			'settings.developer.extDevLinkWarning' => 'Uygulama kapanana kadar, yüklü bir uzantının yapabileceği her şeyi yapabilir halde çalışır. Yalnızca kendiniz başlattıysanız izin verin.',
			'settings.developer.extDevLinkAllow' => 'İzin Ver',
			'settings.developer.extDevLinkDeny' => 'İzin Verme',
			'settings.developer.catalog' => 'Uzantı Kataloğu',
			'settings.developer.catalogSearchTracks' => 'Katalog Arama Kanalları',
			'settings.developer.catalogSearchStable' => 'Yalnızca Kararlı',
			'settings.developer.catalogSearchUnstable' => 'Kararsız veya daha iyisi',
			'settings.developer.catalogSearchBleeding' => 'Deneysel veya daha iyisi',
			'settings.about.notices' => 'Bildirimler & Mesajlar',
			'settings.about.noticesDescription' => 'Duyurular ve durum mesajları',
			'settings.about.releaseNotes' => 'Sürüm Notları',
			'settings.about.copiedVersion' => 'Sürüm ayrıntıları panoya kopyalandı',
			'settings.about.credits' => 'Katkılar',
			'settings.about.creditsDescription' => 'Bu uygulamayı yapan kişiler',
			'settings.credits.title' => 'Katkılar',
			'settings.credits.createdBy' => ({required Object callsign}) => '${callsign} tarafından oluşturuldu',
			'settings.credits.openSource' => ({required Object app}) => '${app} Açık Kaynaktır',
			'settings.credits.checkOutCode' => 'Kodu inceleyin ve GitHub\'a katkıda bulunun!',
			'settings.credits.teamPoLo' => 'PoLo Ekibi',
			'settings.credits.creator' => 'Yaratıcı & Baş Geliştirici',
			'settings.credits.developer' => 'Geliştirici',
			'settings.credits.leadSupport' => 'Lider Destek & Dökümantasyon',
			'settings.credits.moreContributors' => 'Daha fazla katkıda bulunan',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Kod Katkıda Bulunan: ${contributions}',
			'settings.credits.documentation' => 'Dökümantasyon',
			'settings.panels.settings' => 'Uygulama Tercihleri',
			'settings.panels.settingsDescription' => 'Uygulamanın istediğiniz gibi çalışmasını sağlayın',
			'settings.panels.commonSettings' => 'Genel Tercihler',
			'settings.panels.syncDescription' => 'Loglarınızı yedekleyin ve cihazlar arasında senkronize edin',
			'settings.panels.accountsDescription' => 'Hizmet kimlik bilgileri, çevrimdışı veri ve daha fazlası',
			'settings.panels.extensions' => 'Uzantılar & Özellikler',
			'settings.panels.extensionsDescription' => 'Aktiviteler, Yarışmalar, Gösterge Panelleri ve daha fazla özellik',
			'settings.panels.profilesDescription' => 'Operatör çağrı işareti ve istasyon profili',
			'settings.panels.stationProfiles' => 'İstasyon Profilleri',
			'settings.panels.developerSettings' => 'Geliştirici Ayarları',
			'settings.panels.developerSettingsDescription' => 'Hata ayıklama ve geliştirme araçları',
			'settings.panels.about' => 'Hakkında',
			'settings.panels.aboutDescription' => 'Sürüm, katkılar ve yasal bilgiler',
			'settings.panels.unavailableTitle' => 'Bazı ayarlar kullanılamıyor',
			'settings.panels.unavailableText' => 'Uzantı çalışma ortamı başlatılamadı, bu yüzden uzantıların eklediği ayarlar eksik.',
			'settings.panels.station' => 'İstasyon Yapılandırması',
			'settings.panels.stationDescription' => 'CAT kontrolü ve diğer seçenekler',
			'settings.panels.peers' => 'Diğer Cihazlar',
			'settings.panels.peersDescription' => 'Yakındaki diğer cihazlara bağlanın',
			'settings.showMoreSettings' => 'Daha fazla ayar göster',
			'settings.gridPrecision' => 'Grid Hassasiyeti',
			'settings.gridPrecisionOpts.six' => '6 hane (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 hane (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 hane',
			'settings.gridPrecisionDescription.eight' => '8 hane',
			'settings.systemLists.currentRadio' => 'Mevcut Telsiz',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Pozisyon ${position} İçin Telsiz',
			'settings.systemLists.currentRadioPhrase' => 'yapılandırılmış ana telsiz',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => '${position} pozisyonu için seçilen telsiz',
			'commands.enableSyncFirst' => 'Önce Ayarlar\'dan senkronizasyonu etkinleştirin.',
			'commands.fullResyncStarted' => 'Tam yeniden senkronizasyon başladı — yerel veriler önce yedeklendi.',
			'commands.noDataFilesMatched' => ({required Object target}) => '"${target}" ile eşleşen veri dosyası yok.',
			'commands.reloadFailed' => ({required Object error}) => 'Yeniden yükleme başarısız: ${error}',
			'commands.reloadingAll' => 'Tüm veri dosyaları yeniden yükleniyor…',
			'commands.reloadingTarget' => ({required Object target}) => '${target} veri dosyaları yeniden yükleniyor…',
			'commands.updatingAllDataFiles' => 'Tüm veri dosyalarında güncellemeler kontrol ediliyor…',
			'commands.updatingDataFiles' => ({required Object names}) => '${names} için güncellemeler kontrol ediliyor…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Güncelleme başarısız: ${error}',
			'commands.appUpdatesNotChecked' => 'Bu build güncellemeleri kontrol etmiyor',
			'commands.appUpToDate' => 'Uygulama güncel',
			'commands.appUpdateCheckFailed' => 'Uygulama güncellemeleri kontrol edilemedi',
			'commands.appUpdateNotOpened' => 'Bir güncelleme mevcut, ancak mağaza sayfası açılamadı',
			'commands.noCatalogExtensions' => 'Katalogdan yüklenmiş uzantı yok',
			'commands.extensionCheckFailed' => 'Uzantı kataloğuna ulaşılamadı',
			'commands.extensionCheckUnderWay' => 'Uzantı kataloğu zaten kontrol ediliyor — birazdan tekrar deneyin',
			'commands.extensionsUpToDate' => 'Uzantılar güncel',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Yüklü bir uzantı değiştirildi — bildirimine bakın', other: '${count} yüklü uzantı değiştirildi — bildirimlerine bakın', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} uzantı güncellemesi bulundu', other: '${count} uzantı güncellemesi bulundu', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Bilinmeyen deneme "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} etkinleştirildi',
			'commands.experimentDisabled' => ({required Object name}) => '${name} devre dışı bırakıldı',
			'commands.sentryTestSent' => 'Test hata raporu Sentry\'ye gönderildi',
			'commands.idleMetricsEnabled' => 'Boşta kalma ölçümleri durum çubuğunda etkinleştirildi',
			'commands.idleMetricsDisabled' => 'Boşta kalma ölçümleri devre dışı bırakıldı',
			'commands.sentryTestLocalOnly' => 'Bu build\'de Sentry devre dışı — test hatası yalnızca yerel olarak loglandı',
			'commands.noOperationOpen' => 'Bu komut açık bir operasyon gerektirir',
			'commands.notInChasing' => 'Avlama, herhangi bir operasyonun dışında kayıt tutar; bu yüzden o komutun değiştireceği bir şey yok',
			'commands.operatorNotInChasing' => 'Avlama, herhangi bir operasyonun dışında kayıt tutar: operatörünü Avlama İstasyonu\'nda ayarlayın',
			'commands.unknownSegmentKind' => ({required Object kind}) => '\'${kind}\' nasıl işaretleneceği bilinmiyor',
			'commands.goUnavailable' => ({required Object place}) => '${place} bu uygulamada açık değil',
			'commands.goUnknown' => ({required Object to}) => '\'${to}\' hedefine nasıl gidileceği bilinmiyor',
			'commands.goBlocked' => 'Önce açık pencereyi kapatın',
			'commands.operationAlreadyStarted' => 'Bu operasyonun zaten bir başlangıç işareti var',
			'commands.couldNotOpenLocation' => 'Ara eklendi, ancak konum ekranı açılamadı',
			'commands.noTestOperations' => 'Temizlenecek Test Operasyonu yok',
			'commands.purgeTestsUnavailable' => 'PURGETESTS bir onay penceresi göstermeli, ancak burada bu mümkün değil',
			'commands.syncAllUnavailable' => 'SYNCALL bir onay penceresi göstermeli, ancak burada bu mümkün değil',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} Test Operasyonu temizlendi', other: '${count} Test Operasyonu temizlendi', ), 
			'commands.purgeTestsSomeFailed' => ({required Object total, required Object purged}) => '${total} Test Operasyonundan ${purged} tanesi temizlendi — geri kalanı başarısız oldu; PURGETESTS\'i tekrar deneyin',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Operasyonu olmayan ${count} test teması temizlendi', other: 'Operasyonu olmayan ${count} test teması temizlendi', ), 
			'commands.purgeTestsContactsFailed' => 'Test Operasyonları temizlendi, ancak operasyonu olmayan test temasları temizlenemedi; PURGETESTS\'i tekrar deneyin',
			'commands.purgeTestsNothingToDo' => 'Hiçbir şey temizlenmedi',
			'commands.receivedPurgesSomeFailed' => ({required Object total, required Object removed}) => '${total} Test Operasyonundan ${removed} tanesi kaldırıldı — geri kalanı başarısız oldu; İncele\'yi tekrar deneyin',
			'commands.receivedPurgesFailed' => 'Bu Test Operasyonları kaldırılamadı — İncele\'yi tekrar deneyin',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} Test Operasyonu başka bir cihazda kaldırıldı', other: '${count} Test Operasyonu başka bir cihazda kaldırıldı', ), 
			'commands.receivedPurgesReview' => 'İncele',
			'commands.settingOn' => 'Açık',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Kapalı',
			'commands.settingEmpty' => '(boş)',
			'commands.settingSecretSet' => '(ayarlı)',
			'commands.settingSecretUnset' => '(ayarlanmadı)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} seçili',
			'commands.settingExpectsOnOff' => 'on veya off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'şunlardan biri: ${choices}',
			'commands.settingExpectsNumber' => 'bir sayı',
			'commands.settingVanished' => ({required Object label}) => '“${label}” artık kullanılamıyor',
			'commands.noCwKeyer' => 'Bağlı hiçbir telsiz CW anahtarlayamıyor',
			'commands.noKeyer' => 'Bağlı hiçbir telsiz CW anahtarlayamıyor veya ses hafızalarını çalamıyor',
			'commands.keyerNeedsOperation' => 'CW keyer\'ı kullanmak için bir operasyon açın',
			'commands.esmExperimentOff' => 'Enter Mesaj Gönderir kapalı — EXP ESM ile açın',
			'commands.cwSending' => ({required Object text}) => 'CW gönderiliyor: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW mesajı F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW mesajı F${n} gönderilmedi: uzantılar hazır değil',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Telefon mesajı M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'uzantılar hazır değil',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Hiçbir şey gönderilmedi: Telsiz ${radio} bunu anahtarlayamıyor',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Geçerli bir çalışma stili değil: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Run/S&P takibi kapalı — Ayarlar › Loglama\'dan açın',
			'commands.opStyleNeedsOperation' => 'Run veya S&P ayarlamak için bir operasyon açın',
			'commands.so2rNoRadioB' => 'Hiçbir şey gönderilmedi: bu setten anahtarlamak için İstasyon Yapılandırması\'nda bir Telsiz B seçin',
			'commands.swapExperimentOff' => 'SO2R kapalı — EXP SO2R ile açın',
			'commands.swapNeedsOperation' => 'Telsizlerin yerini değiştirmek için bir operasyon açın',
			'commands.swapNoRadioB' => 'Hiçbir şey değiştirilmedi: İstasyon Yapılandırması\'nda bir Telsiz B seçin',
			'commands.swapEditing' => 'Hiçbir şey değiştirilmedi: önce temasın düzenlenmesini bitirin',
			'commands.swapOnAir' => ({required Object radio}) => 'Hiçbir şey değiştirilmedi: Telsiz ${radio} havada',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Hiçbir şey değiştirilmedi: Telsiz ${radio} üzerinde gönderilen veya bekleyen mesajlar var',
			'commands.swapLocked' => 'Hiçbir şey değiştirilmedi: bu operasyon şu anda değişiklik kabul edemiyor',
			'commands.swapDone' => 'Telsiz A ve B yer değiştirdi',
			'commands.swapNotConnected' => ({required Object radio}) => 'Yer değiştirildi, ancak Telsiz ${radio} bağlı değil ve değişmedi',
			'commands.swapNoneConnected' => 'Yer değiştirildi, ancak iki telsiz de bağlı değil, bu yüzden hiçbiri değişmedi',
			'commands.swapSplitDone' => 'A ve B yer değiştirdi',
			'commands.swapSplitOnAir' => 'Hiçbir şey değiştirilmedi: telsiz havada',
			'commands.swapNothing' => 'Değiştirilecek bir şey yok: split kapalı',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” bu değeri kabul etmedi',
			'commandDialog.hint' => 'Çağrı işareti arayın veya bir komut yazın',
			'commandDialog.noResults' => ({required Object text}) => '“${text}” ile eşleşen bir şey yok',
			'commandDialog.sectionCommands' => 'Komutlar',
			'commandDialog.sectionGoTo' => 'Git',
			'commandDialog.sectionOperations' => 'Operasyonlar',
			'commandDialog.goHome' => 'Ana Sayfa',
			'commandDialog.goSettings' => 'Ayarlar',
			'commandDialog.goNewOperation' => 'Yeni operasyon',
			'commandDialog.sectionSuggestions' => 'Deneyin',
			'commandDialog.lookingUp' => 'Çağrı işareti sorgulanıyor…',
			'commandDialog.blockedByPane' => 'Bir panel veya pencere açıkken komutlar kullanılamaz',
			'sets.newFolder' => 'Yeni Klasör',
			'sets.deleteFolder' => 'Klasörü Sil',
			'sets.deleteFolderConfirm' => ({required Object name}) => '${name} klasörü silinsin mi? İçindekiler bir üst seviyeye taşınır.',
			'sets.rename' => 'Yeniden Adlandır',
			'sets.duplicate' => 'Çoğalt',
			'sets.duplicateName' => ({required Object name}) => '${name} kopyası',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => '${name} çoğaltılamadı: ${error}',
			'sets.moveTo' => 'Taşı…',
			'sets.moveTitle' => ({required Object name}) => 'Taşı: ${name}',
			'sets.topLevel' => 'En üst seviye',
			'sets.export' => 'Dışa Aktar…',
			'sets.import' => 'İçe Aktar…',
			'sets.delete' => 'Sil…',
			'sets.deleteSet' => 'Seti Sil',
			'sets.deleteConfirm' => ({required Object name}) => '${name} silinsin mi? Bu işlem geri alınamaz.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => '${name} silinemedi: ${error}',
			'sets.inUse' => 'Kullanımda',
			'sets.actions' => ({required Object name}) => '${name} için işlemler',
			'sets.empty' => 'Boş klasör',
			'sets.exported' => ({required Object location}) => '${location} konumuna kaydedildi',
			'sets.exportedNamed' => ({required Object names}) => '${names} kaydedildi',
			'sets.exportFailed' => ({required Object error}) => 'Dışa aktarılamadı: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Dosya açılamadı: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}',
			'sets.imported' => ({required Object name}) => '${name} içe aktarıldı',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} bu uygulamanın okuyabileceği bir set değil: ${problem}',
			'sets.problemUnreadable' => 'bir set dosyası değil',
			'sets.problemWrongKind' => 'farklı türde bir set içeriyor',
			'sets.problemNewerVersion' => 'uygulamanın daha yeni bir sürümüyle yazılmış',
			'sets.problemMalformed' => 'bazı kısımları bozuk',
			'sets.extensionsFolder' => 'Uzantılar',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name}, ${extension} uzantısından gelir.\nDeğişiklik yapmak için onu ${manage} içinde çoğaltın ve kopyasını kullanın.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${name} içe aktarıldı, ${n} sorunla', other: '${name} içe aktarıldı, ${n} sorunla', ), 
			'sets.problems' => 'Sorunlar…',
			'sets.problemsTitle' => ({required Object name}) => '${name} İçindeki Sorunlar',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${n} sorun', other: '${n} sorun', ), 
			'themes.label' => 'Renk Teması',
			'themes.title' => 'Temalar',
			'themes.manage' => 'Temaları Yönet…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Temam',
			'themes.fileLabel' => 'Ham2K teması',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Bu tema bu cihazda yok',
			'themes.modeFixed.light' => 'Bu tema her zaman Açık Modda',
			'themes.modeFixed.dark' => 'Bu tema her zaman Koyu Modda',
			'themes.replaceTitle' => 'Temayı Değiştir',
			'themes.replaceText' => ({required Object name}) => 'Zaten bir ${name} temanız var. Bu dosyayla değiştirmek mi, yoksa ikisini de tutmak mı istiyorsunuz?',
			'themes.replace' => 'Değiştir',
			'themes.keepBoth' => 'İkisini de Tut',
			'themes.allLayouts' => 'Tüm Düzenler İçin Renk Teması',
			'themes.overrideOption' => 'Özelleştir…',
			'themes.overrideEdit' => 'Özelleştirmeyi Düzenle…',
			'themes.overrideTitle' => ({required Object name}) => '${name} Tema Özelleştirmesi',
			'themes.overrideColors' => 'Renkler',
			'themes.overrideColorsHelp' => 'Yukarıda seçilen temanın ve modun üzerine, bir tema dosyasının yaptığı gibi renkleri ayarlayın ve düzenleyin.',
			'themes.overrideUnreadable' => 'Bu metinden bir özelleştirme okunamıyor.',
			'keyboardShortcuts.title' => 'Klavye Kısayolları',
			'keyboardShortcuts.description' => 'Tuş atamalarını özelleştirin',
			'keyboardShortcuts.search' => 'Komutlarda ve tuşlarda ara',
			'keyboardShortcuts.sets.label' => 'Kısayol Seti',
			'keyboardShortcuts.sets.title' => 'Klavye Kısayolu Setleri',
			'keyboardShortcuts.sets.manage' => 'Kısayol Setlerini Yönet…',
			'keyboardShortcuts.sets.appDefaults' => 'Uygulama Varsayılanları',
			'keyboardShortcuts.sets.carriedName' => 'Kısayollarım',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Uygulama Varsayılanları, uygulamanın kendi tuşlarıdır. Değiştirmek için Kısayol Setlerini Yönet… içinde Uygulama Varsayılanları\'nı çoğaltın ve kopyasını kullanın.',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2K klavye kısayolları',
			'keyboardShortcuts.sets.fileStem' => 'Klavye Kısayolları',
			'keyboardShortcuts.resetAll' => 'Tümünü Sıfırla',
			'keyboardShortcuts.resetAllTitle' => 'Tüm kısayollar sıfırlansın mı?',
			'keyboardShortcuts.resetAllBody' => 'Her komut varsayılan tuşlarına döner ve yazılı komutlara atanmış tuşlar kaldırılır.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Komutlar kendilerine atanmış MIDI kontrollerini korur.',
			'keyboardShortcuts.reset' => 'Sıfırla',
			'keyboardShortcuts.noKey' => 'Tuş yok',
			'keyboardShortcuts.changed' => 'Değiştirildi',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} ayrıca şuna da atanmış: ${commands}',
			'keyboardShortcuts.groupApp' => 'Uygulama',
			'keyboardShortcuts.groupKeying' => 'Anahtarlama',
			'keyboardShortcuts.groupStation' => 'İstasyon',
			'keyboardShortcuts.groupLogging' => 'Loglama',
			'keyboardShortcuts.groupCommands' => 'Komutlar',
			'keyboardShortcuts.groupFixed' => 'Sabit Tuşlar',
			'keyboardShortcuts.contextApp' => 'Her yerde',
			'keyboardShortcuts.contextLogView' => 'Operasyon, Avlama ve Loglar görünümleri',
			'keyboardShortcuts.contextOperation' => 'Operasyon görünümünde, bir CAT telsizini anahtarlarken',
			'keyboardShortcuts.contextLogging' => 'Loglama panelinde',
			'keyboardShortcuts.contextStation' => 'Operasyon ve Avlama görünümleri',
			'keyboardShortcuts.addCommand' => 'Komut Ekle…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Bilinmeyen komut: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Komut penceresini aç',
			'keyboardShortcuts.command.toggleTheme' => 'Açık ve koyu tema arasında geçiş yap',
			'keyboardShortcuts.command.toggleLanguage' => 'İngilizce ve İspanyolca arasında geçiş yap',
			'keyboardShortcuts.command.fontScaleUp' => 'Daha büyük yazı',
			'keyboardShortcuts.command.fontScaleDown' => 'Daha küçük yazı',
			'keyboardShortcuts.command.fontScaleReset' => 'Normal yazı boyutu',
			'keyboardShortcuts.command.densityLooser' => 'Daha ferah düzen',
			'keyboardShortcuts.command.densityDenser' => 'Daha sık düzen',
			'keyboardShortcuts.command.densityAuto' => 'Otomatik düzen yoğunluğu',
			'keyboardShortcuts.command.find' => 'Logda bul',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => '${n} numaralı mesajı gönder',
			'keyboardShortcuts.command.keyboardMode' => 'Klavye modunu aç veya kapat',
			'keyboardShortcuts.command.stopKeying' => 'Göndermeyi durdur',
			'keyboardShortcuts.command.toggleStyle' => 'Run ve S&P arasında geçiş yap',
			'keyboardShortcuts.command.ptt' => 'Bas-konuş (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: iki telsizi birden veya yalnızca odaktakini dinle',
			'keyboardShortcuts.command.wipe' => 'Loglanmakta olan teması temizle',
			'keyboardShortcuts.command.nextSuggestion' => 'Sonraki önerilen çağrı',
			'keyboardShortcuts.command.previousSuggestion' => 'Önceki önerilen çağrı',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO\'yu bir ince adım yukarı',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO\'yu bir ince adım aşağı',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO\'yu bir kaba adım yukarı',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO\'yu bir kaba adım aşağı',
			'keyboardShortcuts.command.spotsNext' => 'Bantta yukarıdaki sonraki spot',
			'keyboardShortcuts.command.spotsPrevious' => 'Bantta aşağıdaki sonraki spot',
			'keyboardShortcuts.command.spotsNextMult' => 'Bantta yukarıdaki sonraki yeni çarpan',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Bantta aşağıdaki sonraki yeni çarpan',
			'keyboardShortcuts.fixed.callsign' => 'Çağrı işareti yazma',
			'keyboardShortcuts.fixed.escape' => 'Göndermeyi durdur, bir adım geri çık veya kapat',
			'keyboardShortcuts.fixed.enter' => 'Teması logla',
			'keyboardShortcuts.fixed.space' => 'Sonraki alan',
			'keyboardShortcuts.fixed.tab' => 'Sonraki veya önceki alan',
			'keyboardShortcuts.fixed.arrows' => 'Alanlar, kontroller ve log arasında dolaş',
			'keyboardShortcuts.fixed.walk' => 'Logda sayfa sayfa ilerle ya da başına veya sonuna git',
			'keyboardShortcuts.fixed.undo' => 'Bir temizlemeyi veya silmeyi geri al',
			'keyboardShortcuts.editor.addShortcut' => 'Kısayol Ekle',
			'keyboardShortcuts.editor.listening' => 'Kısayol için tuşlara basın…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc dinlemeyi durdurur',
			'keyboardShortcuts.editor.addMidi' => 'MIDI Kontrolü Ekle',
			'keyboardShortcuts.editor.listeningMidi' => 'MIDI kontrolcünüzde bir düğmeye basın…',
			'keyboardShortcuts.editor.midiNoController' => 'Bağlı MIDI kontrolcü yok. İstasyon Yapılandırması\'ndan bir tane ekleyin.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Bu kontrol ${controller} kontrolcüsünün kendi ayarlarında atanmış; bu ayarlar kısayola göre önceliklidir.',
			'keyboardShortcuts.editor.midiAlready' => 'Bu kontrol zaten burada.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Bu kontrol ${command} komutunu çalıştırıyordu; kaydetmek onu buraya taşır.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Ekle',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} loglama alanlarına veya bir pencereye aittir ve değiştirilemez.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} çağrı işaretlerini yazmak için kullanılır. Onunla birlikte Cmd, Ctrl veya Alt tuşunu basılı tutun.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Sistem, ${keys} kısayolunu uygulama görmeden önce alabilir.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys}, zaman komutları ve bant etiketleri için çağrı alanına da yazılır. Atanırsa orada kısayol önceliklidir.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} zaten bu komutun tuşlarından biri.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => '${keys} kısayolunu “${command}” komutundan al',
			'keyboardShortcuts.editor.resetDefault' => 'Varsayılana Sıfırla',
			'keyboardShortcuts.editor.remove' => 'Kaldır',
			'keyboardShortcuts.editor.commandLabel' => 'Komut',
			'keyboardShortcuts.editor.commandHint' => 'Geçerli bir komut ya da ";" ile ayrılmış birden fazla komut girin',
			'keyboardShortcuts.editor.removeCommand' => 'Komutu Kaldır',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => '“${text}” hiçbir komutla eşleşmiyor',
			'keyboardShortcuts.editor.noShortcuts' => 'Henüz tuş yok',
			'keyboardShortcuts.file.importTitle' => 'Kısayolları İçe Aktar',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => '${platform} üzerinde yazılmış.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Dosya hangi klavyede yazıldığını belirtmiyor.',
			'keyboardShortcuts.file.translate' => 'Bu tuşların her biri bu klavyede hangi tuş olmalı?',
			'keyboardShortcuts.file.leaveOut' => 'O kısayolları dışarıda bırak',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Bu sürümde bilinmediği için dışarıda bırakıldı: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Kısayol olmadığı için dışarıda bırakıldı: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Uygulamanın kendine ayırdığı tuşlar olduğu için dışarıda bırakıldı: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'İçe aktarmadan sonra birden fazla komuta atanmış: ${keys}',
			'keyboardShortcuts.file.importAction' => 'İçe Aktar',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Bu build\'in süresi doldu',
			'expiredBuild.body' => 'Lütfen ham2k.com adresini ziyaret edip daha yeni bir sürüm edinin.',
			'expiredBuild.visit' => 'ham2k.com\'u ziyaret et',
			'expiredBuild.dismiss' => 'Yine de devam et',
			'staleness.codePushFloorTitle' => 'Önemli bir güncelleme bekliyor',
			'staleness.codePushFloorBody' => 'Bu sürümde henüz sizde olmayan bir düzeltme var.',
			'staleness.restartToApply' => 'Etkinleşmesi için uygulamayı yeniden başlatın.',
			'staleness.quitAndReopen' => 'Etkinleşmesi için uygulamadan çıkıp yeniden açın.',
			'staleness.reopenToApply' => 'Etkinleşmesi için uygulamayı kapatıp yeniden açın.',
			'staleness.ignoreForNow' => 'Şimdilik yok say',
			'spotting.noQsoYet' => 'Henüz spotlanacak loglanmış bir QSO yok.',
			'spotting.setFrequencyFirst' => 'Önce bir frekans ayarlayın.',
			'spotting.nothingToSpot' => 'Spotlanacak bir şey yok — burada hiçbir uzantı spotlama sunmuyor.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => '"${source}" ile eşleşen spot kaynağı yok — yüklü olanlar: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" burada spotlama yapmıyor — mevcut olanlar: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Kendinizi ${sources} üzerinden spotlamak istiyor musunuz?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Kendinizi ${sources} üzerinden "${comment}" yorumuyla spotlamak istiyor musunuz?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Kendi spotunuz ${sources} üzerinden gönderiliyor…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Kendi spotunuz ${sources} üzerinden gönderiliyor: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Son loglanan QSO ${sources} üzerinden spotlansın mı?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Son loglanan QSO ${sources} üzerinden "${comment}" yorumuyla spotlansın mı?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Son QSO ${sources} üzerinden spotlanıyor…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Son QSO ${sources} üzerinden spotlanıyor: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => '${call}, ${sources} üzerinden spotlansın mı?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => '${call}, ${sources} üzerinden "${comment}" yorumuyla spotlansın mı?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => '${call}, ${sources} üzerinden spotlanıyor…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => '${call}, ${sources} üzerinden spotlanıyor: ${comment}',
			'spotting.incompleteCall' => 'Eksik bir çağrı spotlanamaz — önce çağrı işaretini tamamlayın.',
			'spotting.notACall' => ({required Object call}) => '${call} spotlanamaz — bu bir çağrı işareti değil.',
			'spotting.needsLiveTime' => 'Spotlar yalnızca canlı zamanda gönderilir.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} başarısız: ${message}',
			'spotting.unknownError' => 'bilinmeyen hata',
			'spotting.notSent' => 'Spot gönderilmedi.',
			'spotting.allSkipped' => 'Spot gönderilmedi: tüm spot kaynakları atladı.',
			'spotting.notRefreshedOffline' => 'Bağlantı yok — spotlar yenilenmedi',
			'spotting.noDestination' => 'Spot gönderilmedi: bunu alan bir hedef yok — Spotlama ayarlarındaki Hedefler bölümüne bakın.',
			'spotting.noAutoDestination' => 'Otomatik yeniden spotları alan bir hedef yok — Spotlama ayarlarındaki Hedefler bölümüne bakın.',
			'dataFiles.downloading' => 'İndiriliyor…',
			'dataFiles.upToDate' => 'Zaten güncel',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => '${name} indirilemedi',
			'dataFiles.downloadFailedWebHint' => 'Bu bir ağ sorunu olabilir veya bu bağlantının sunucusu web tarayıcısından doğrudan indirmeyi desteklemiyor olabilir. Masaüstü veya mobil uygulamayı ya da farklı bir barındırma yerini deneyin.',
			'dataFiles.downloadTimedOut' => 'Sunucunun yanıt vermesi çok uzun sürdü. Daha sonra tekrar deneyin.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} bir hatayla yanıt verdi (HTTP ${status}). Daha sonra tekrar deneyin.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} bu dosyayı sağlayamadı (HTTP ${status}). Adresinin hâlâ doğru olduğunu kontrol edin.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host}, bu uzantının indirme yapabileceği bir adres değil.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} dosya yerine başka bir şeyle yanıt verdi — genellikle bir Wi-Fi ağının giriş sayfası. İnternete bağlandığınızda tekrar deneyin.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM\'de ${stem} için çağrı geçmişi dosyası yok.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => '${stem} için N1MM çağrı geçmişi indirilemedi. Daha sonra tekrar deneyin.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => '${name} işlenemedi',
			'dataFiles.importTooSmall' => ({required Object existing, required Object imported}) => 'İndirilen dosyada bu cihazdaki ${existing} kayıttan yalnızca ${imported} tanesi vardı, bu yüzden dışarıda kalanlar korundu. Ayarlar › Çevrimdışı Veri bölümünden yenilerseniz yine de kabul edilir.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${label} için ${count} kayıt içe aktarıldı.', other: '${label} için ${count} kayıt içe aktarıldı.', ), 
			'dataFiles.importedData' => ({required Object label}) => '${label} için veriler içe aktarıldı.',
			'dataFiles.cleanedUpTitle' => 'Uzantı verileri temizlendi',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Artık yüklü olmayan uzantılara ait ${count} veri dosyasının verileri kaldırıldı.', other: 'Artık yüklü olmayan uzantılara ait ${count} veri dosyasının verileri kaldırıldı.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} kayıt',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} kayıt', other: '${count} kayıt', ), 
			'dataFiles.definitionUnavailable' => 'Dosyanın kaynağı bir tanım sağlamadı — uzantısı yeniden başlıyor veya yanlış yapılandırılmış olabilir. Birazdan tekrar deneyin.',
			'updates.updateAvailable' => 'Güncelleme mevcut',
			'updates.newVersionAvailable' => ({required Object version}) => 'Yeni bir sürüm (${version}) mevcut.',
			'updates.getIt' => 'İndir',
			'updates.ok' => 'Tamam',
			'updates.updateReady' => 'Güncelleme hazır',
			'updates.restartToApply' => 'Bir güncelleme indirildi. Etkinleşmesi için yeniden başlatın.',
			'updates.appliesNextLaunch' => 'Bir güncelleme indirildi. Uygulamayı bir sonraki açışınızda etkinleşecek.',
			'updates.restartNow' => 'Şimdi yeniden başlat',
			'updates.reloadToUpdate' => 'Bu sayfanın daha yeni bir sürümü mevcut. Almak için sayfayı yeniden yükleyin.',
			'updates.reloadNow' => 'Şimdi yeniden yükle',
			'updates.checkForUpdates' => 'Güncellemeleri Kontrol Et',
			'updates.checkingForUpdates' => 'Güncellemeler kontrol ediliyor…',
			'updates.upToDate' => 'Güncel',
			'updates.checkFailed' => 'Güncellemeler kontrol edilemedi',
			'updates.automaticChecks' => 'Otomatik kontrol et',
			'updates.automaticChecksDescription' => 'Uygulamayı bir sonraki başlatışınızdan itibaren arka planda yeni sürümleri ara',
			'extensionService.runtimeNotReady' => 'Uzantı çalışma ortamı hazır değil.',
			'extensionService.testFailed' => ({required Object error}) => 'Test başarısız: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => '${identity} olarak bağlı',
			'extensionService.invalidFieldConfiguration' => 'Geçersiz alan yapılandırması',
			'extensionService.invalidValue' => 'Geçersiz değer',
			'extensionService.validationError' => ({required Object error}) => 'Doğrulama hatası: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'İşlem başarısız: ${error}',
			'extensionService.commandFailed' => 'Komut çalıştırılamadı',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} ayarları değiştiremez: kurulumda bunun için izin istemedi',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} telsizi kontrol edemez: kurulumda bunun için izin istemedi',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} bunu çalıştıramaz: bu, uygulamanın kendi geliştirici komutlarından biri',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name}, ${setting} ayarını ${value} olarak değiştirdi',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name}, ${layout} düzenine geçti',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name}, ${layout} düzenini ekledi',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name}, ${layout} düzenini değiştirdi',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name}, ${layout} düzenini kaldırdı',
			'extensionService.changedTheme' => ({required Object name}) => '${name} renkleri değiştirdi',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} renklerinizi geri getirdi',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} bir ayarı değiştiremedi',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} düzenleri değiştiremedi',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} renkleri değiştiremedi',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Raporlar şu anda gönderilemiyor',
			'extensionService.stashUnavailable' => 'Ham2K File Stash\'e şu anda ulaşılamıyor',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => '${names} aktivite aramasına yanıt vermedi, bu yüzden bazı sonuçlar eksik olabilir.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Bazı aktivite uzantıları aramaya yanıt vermedi, bu yüzden bazı sonuçlar eksik olabilir.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} zamanlayıcılarında çok fazla zaman harcadı. Zamanlayıcılar, uzantılar yeniden başlayana kadar durduruldu.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => '${name} uzantısının zamanlayıcıları sürekli başarısız oldu. Zamanlayıcılar, uzantılar yeniden başlayana kadar durduruldu.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} bir zamanlayıcıda takıldı. Zamanlayıcıları, uzantılar yeniden başlayana kadar durduruldu.',
			'gpsFollower.noPermissionTitle' => 'Canlı GPS konumu duraklatıldı',
			'gpsFollower.noPermission' => 'Bu cihazın konumu belirlenemiyor. Operasyonun konumunu canlı tutmak için konum erişimine izin verin.',
			'operationLocationScreen.title' => 'Operasyon Konumu',
			'operationLocationScreen.selectedLocation' => 'Seçilen Konum',
			'operationLocationScreen.gridSquare' => 'Maidenhead Grid Square Konum Bulucu',
			'operationLocationScreen.gridInvalid' => 'FN31pr gibi 4, 6, 8 veya 10 karakter gerekir',
			'operationLocationScreen.suggestedLocations' => 'Önerilen Konumlar',
			'operationLocationScreen.deviceGps' => 'Cihaz GPS',
			'operationLocationScreen.peerGps' => ({required Object device}) => '${device} cihazından GPS',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => '${receiver} alıcısından GPS',
			'operationLocationScreen.liveGps' => 'Canlı GPS konumu',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => 'Şu an ${grid} — her 5 dakikada bir güncelleniyor',
			'operationLocationScreen.locating' => 'Yer Tespiti Yapılıyor…',
			'operationLocationScreen.gpsUnavailable' => 'Konum kullanılamıyor',
			'operationLocationScreen.permissionDenied' => 'Konum izni reddedildi',
			'operationLocationScreen.permissionBlocked' => 'Konum izni engellendi',
			'operationLocationScreen.moreDetails' => 'Daha Fazla Ayrıntı',
			'operationLocationScreen.stateOrProvince' => 'Eyalet veya İl (isteğe bağlı)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Aktivite kontrolleri kullanılamıyor',
			'operationLocationScreen.controlsUnavailableReason' => 'Bu referanslar hâlâ kullanılabilir; yalnızca aktivitelerine ulaşılamadı.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Tekrar dene',
			'operationLocationScreen.county' => 'İlçe (isteğe bağlı)',
			'versionLabel.version' => ({required Object version}) => 'Sürüm ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Yama ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Henüz bildirim yok',
			'notices.webStorageInMemory' => 'Bu tarayıcı kalıcı depolama sağlayamadı — log yalnızca bellekte duruyor ve bu sekme kapandığında KAYBOLACAK. Güncel bir Chrome, Firefox, Safari veya Edge kullanın.',
			'notices.webStorageUnreliable' => 'Bu tarayıcı birden fazla sekmeyle güvenli olmayan yedek bir depolama kullanıyor — tek bir sekme açık tutun ve senkronizasyonu açık bırakın.',
			'notices.logFromNewerBuildTitle' => 'Bu log daha yeni bir sürüm gerektiriyor',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Logunuz bu uygulamanın daha yeni bir sürümüyle yazılmış (depolama sürümü ${storage}; bu sürüm ${understood} sürümünü anlıyor), bu yüzden açılamıyor ve yeni temaslar kaydedilmeyecek. Daha yeni sürümü yeniden yükleyin — ya da bu build\'i çalıştırmak istediyseniz onu farklı bir veri klasörüne yönlendirin. Log şurada: ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Logunuz bu uygulamanın daha yeni bir sürümüyle yazılmış (depolama sürümü ${storage}; bu sürüm ${understood} sürümünü anlıyor), bu yüzden açılamıyor ve yeni temaslar kaydedilmeyecek. Bunun yerine bu logu o daha yeni sürümle açın.',
			'notices.uncleanQuit' => 'Bu uygulama geçen sefer kaydetmeyi bitirmeden kapandı, bu yüzden en son değişiklikleriniz eksik olabilir.',
			'notices.unfinishedImportTitle' => 'Bir içe aktarma tamamlanmadı',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Bu uygulama ${filename} dosyasını içe aktarmayı bitirmeden kapandı, bu yüzden dosyadaki ${total} temasın bazıları eksik olabilir. Kalanları eklemek için dosyayı yeniden içe aktarın: logda zaten bulunan temaslar eşleştirilir, iki kez eklenmez.',
			'notices.quitDuringImportTitle' => 'Bir içe aktarma hâlâ sürüyor',
			'notices.quitDuringImport' => ({required Object filename, required Object total, required Object written}) => '${filename} hâlâ içe aktarılıyor (${total} temastan ${written} tanesi). Şimdi çıkarsanız içe aktarma orada durur.',
			'notices.quitDuringImportKeep' => 'İçe aktarmaya devam et',
			'notices.quitDuringImportQuit' => 'Yine de çık',
			'notices.preferencesRestoredTitle' => 'Ayarlar bir yedekten geri yüklendi',
			'notices.preferencesRestored' => 'Ayarlar dosyası okunamadı, bu yüzden uygulama onun son sağlam kopyasını geri yükledi. Önceki oturumunuzda değiştirdiğiniz şeyleri yeniden ayarlamanız gerekebilir. Okunamayan dosya, shared_preferences.corrupt-….json adıyla yanında saklanıyor.',
			'notices.preferencesResetTitle' => 'Ayarlar sıfırlandı',
			'notices.preferencesReset' => 'Ayarlar dosyası okunamadı ve geri dönülecek bir yedek yoktu, bu yüzden uygulama varsayılan ayarlarıyla başladı. Okunamayan dosya, uygulamanın veri klasöründe shared_preferences.corrupt-….json adıyla saklanıyor.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} otomatik olarak bağlanmadı',
			'notices.autoConnectHeld' => ({required Object name}) => 'Bu uygulama ${name} telsizine en son bağlanmaya başladığında yanıt vermeyi bıraktı, bu yüzden aynı şeyi yeniden riske atmamak için bu kez ona dokunmadı. Telsizin açık ve kablosunun takılı olduğunu kontrol edin, ardından Ayarlar\'da onun için Bağlan\'a basın.',
			'notices.keychainMoveTitle' => 'Bazı şifreler taşınamadı',
			'notices.keychainMove' => 'Ham2K Power Logger artık şifrelerini ve giriş bilgilerini anahtar zincirinde kendi adı altında saklıyor, ancak sizinkilerin bazıları henüz oraya taşınamadı. Siz bir seçim yapana kadar onları bulundukları yerde kullanmaya devam ediyor. Yeniden denemek için Tekrar dene\'ye basın — macOS giriş anahtar zinciri şifrenizi isteyebilir — ya da onlar olmadan devam edin ve gerektiğinde yeniden girin.',
			'notices.keychainMoveRetry' => 'Tekrar dene',
			'notices.keychainMoveContinue' => 'Onlar olmadan devam et',
			'notices.syncAccountReplacedTitle' => 'Bu Mac yeni bir hesapla senkronize ediliyor',
			'notices.so2rSplit' => ({required Object radio}) => 'Telsiz ${radio}, SO2R altında split çalışıyor.',
			'notices.so2rSplitEnd' => 'Split\'i bitir',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Uygulama, şifrelerini anahtar zincirine taşırken bu Mac\'in senkronizasyon kimliğini aktaramadı, bu yüzden senkronizasyon sunucusu onu yeni bir hesaba (#${account}) yerleştirdi ve logunuz şimdi orada senkronize ediliyor. Bunun yerine önceki hesabınızla (#${previous}) senkronize etmek için Senkronizasyon ayarlarında bu Mac\'i ona yeniden bağlayın.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anonim Hesap (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (onay bekleniyor)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (onay bekleniyor - #${id})',
			'deepLink.needsAnOperation' => 'Önce bir operasyon başlatın, ardından o teması tekrar gönderin',
			'deepLink.waitingInOperation' => 'O temas, bu ekranın arkasındaki operasyonda bekliyor',
			'deepLink.waitingInChasing' => 'O temas, bu ekranın arkasında Avlama\'da bekliyor',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Bu cihazda ${refs} için aktivite yok, bu yüzden bu referanslar dışarıda bırakıldı',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Aktivitelerinize ulaşılamadı, bu yüzden ${refs} dışarıda bırakıldı — o bağlantıyı tekrar deneyin',
			'deepLink.askTitle' => ({required Object sender}) => '${sender} uygulamasından bağlantı',
			'deepLink.askTitleUnknown' => 'Başka bir uygulamadan bağlantı',
			'deepLink.askTune' => ({required Object where}) => 'Telsiz ${where} frekansına ayarlansın mı?',
			'deepLink.askQso' => ({required Object calls}) => '${calls} için temas bilgileri doldurulsun mu?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => '${calls} için temas bilgileri doldurulsun ve telsiz ${where} frekansına ayarlansın mı?',
			'deepLink.askOperation' => ({required Object refs}) => 'Gerekirse yeni bir tane başlatılarak ${refs} için operasyon açılsın mı?',
			'deepLink.askJoin' => 'Bu bağlantının ait olduğu paylaşılan operasyona katılma isteği gönderilsin mi?',
			'deepLink.askRemember' => ({required Object sender}) => '${sender} uygulamasından gelen bağlantılar için bir daha sorma',
			'deepLink.askRememberUnknown' => 'Başka uygulamalardan gelen bağlantılar için bir daha sorma',
			'deepLink.allow' => 'İzin Ver',
			'deepLink.deny' => 'Reddet',
			'confirmDevice.title' => 'Bir Cihazı Onayla',
			'confirmDevice.codePrompt' => 'Bu hesaba katılmak isteyen cihazda gösterilen kodu girin.',
			'confirmDevice.code' => 'Kod',
			'confirmDevice.lookUp' => 'Sorgula',
			'confirmDevice.codeNotFound' => 'Bu kodla eşleşen istek yok. Kodların süresi 10 dakika sonra dolar — diğer cihazdan yeni bir kod isteyin.',
			'confirmDevice.linkExpired' => 'Bu bağlantının süresi doldu. Diğer cihazdan yeni bir QR kodu göstermesini isteyin.',
			'confirmDevice.areYouSure' => ({required Object device}) => '${device} bu hesaba bağlansın mı?',
			'confirmDevice.unnamedDevice' => 'adsız bir cihaz',
			'confirmDevice.grantWarning' => 'Bu hesaptaki her operasyonu ve QSO\'yu okuyabilecek ve değiştirebilecek.',
			'confirmDevice.needsSyncTitle' => 'Bu cihaz henüz senkronize olmuyor',
			'confirmDevice.needsSyncText' => 'Başka bir cihazı kabul edebilmesi için Ham2K Log Filer senkronizasyonunu açın ve bu cihazı bir hesaba bağlayın.',
			'confirmDevice.malformedRequest' => 'Senkronizasyon sunucusu bu uygulamanın okuyamadığı bir istek gönderdi. Diğer cihazdan tekrar denemesini isteyin.',
			'confirmDevice.linkIt' => 'Cihazı Bağla',
			'switchAccounts.noAccountDetails' => 'Henüz hesap ayrıntısı yok',
			'switchAccounts.currentAccount' => 'Mevcut hesap',
			'switchAccounts.otherAccounts' => 'Diğer hesaplar',
			'switchAccounts.linkToAnother' => 'Başka bir hesaba bağla',
			'switchAccounts.linkWithSibling' => 'Başka bir Ham2K uygulamasıyla bağla',
			'switchAccounts.linkWithPolo' => 'Eski sürümdeki hesapla bağla',
			'switchAccounts.linkWithSiblingDescription' => 'Yüklü başka bir Ham2K uygulamanız var. Orada kullanılan hesapla bağlayın.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'İsteği ${app} içinde onaylayın, ardından buraya geri dönün.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => '${app} uygulamasını yeniden aç',
			'switchAccounts.siblingNoGrant' => 'Olmadı mı? Yeniden açın ya da geri dönüp başka bir yolla bağlayın.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => '${app} açılamadı.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Bağlantının süresi doldu ve yenisi hazır — ${app} uygulamasını yeniden açın.',
			'switchAccounts.tryAgain' => 'Tekrar dene',
			'switchAccounts.linkWithQr' => 'QR koduyla bağla',
			'switchAccounts.linkWithQrDescription' => 'Hesabı zaten kullanan bir cihazdan tarayın',
			'switchAccounts.linkWithEmail' => 'E-posta adresiyle bağla',
			'switchAccounts.linkWithEmailDescription' => 'Bir kod veya e-posta bağlantısıyla onaylayın',
			'switchAccounts.enterEmailPrompt' => 'Bu cihazın kullanmasını istediğiniz hesabın e-posta adresini girin.',
			'switchAccounts.emailAddress' => 'E-posta adresi',
			'switchAccounts.linkAccount' => 'Hesabı bağla',
			'switchAccounts.copiedCode' => 'Kod panoya kopyalandı',
			'switchAccounts.copyCode' => 'Kodu kopyala',
			'switchAccounts.codePrompt' => ({required Object email}) => '${email} ile zaten bağlı bir cihazda Ham2K uygulamasını açın ve isteği onaylamak için bu kodu girin:',
			'switchAccounts.waitingForConfirmation' => 'Onay bekleniyor…',
			'switchAccounts.sendEmailInstead' => 'Bunun yerine onay e-postası gönder',
			'switchAccounts.emailSent' => ({required Object email}) => '${email} adresine bir e-posta gönderildi. Bu cihazı bağlamak için e-postayı açıp isteği onaylayın.',
			'switchAccounts.resendEmail' => 'E-postayı yeniden gönder',
			'switchAccounts.qrPrompt' => 'Bu QR kodunu, istediğiniz hesaba zaten bağlı bir cihazdan tarayın — örneğin telefonunuzdaki bir Ham2K uygulamasıyla.',
			'switchAccounts.serverUnreachable' => 'Senkronizasyon sunucusuna ulaşılamadı. Daha sonra tekrar deneyin.',
			'switchAccounts.emailRequired' => 'Bağlamak için bir e-posta adresi girin.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => '${email} için hesap bulunamadı.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Senkronizasyon sunucusu isteği reddetti: ${error}',
			'switchAccounts.noLinkCode' => 'Senkronizasyon sunucusu bir bağlantı kodu döndürmedi. Daha sonra tekrar deneyin.',
			'switchAccounts.noConfirmationCode' => 'Senkronizasyon sunucusu bir onay kodu göndermedi. Daha sonra tekrar deneyin.',
			'switchAccounts.switchNotAccepted' => 'Bu hesap geçişi kabul etmedi. Bunun yerine bir e-posta adresiyle bağlamayı deneyin.',
			'switchAccounts.requestFailed' => 'Senkronizasyon sunucusuyla iletişimde bir şeyler ters gitti. Daha sonra tekrar deneyin.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} QSO', other: '${count} QSO', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} operasyon', other: '${count} operasyon', ), 
			'qsonImport.title' => 'QSON Operasyonu İçe Aktar',
			'qsonImport.description' => 'Geliştirici Modu\'nun burada veya PoLo\'da dışa aktardığı türden bir QSON dosyasından yeni bir operasyon oluşturun.',
			'qsonImport.importing' => ({required Object filename}) => '${filename} içe aktarılıyor…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'İçe aktarılacak dosya açılamadı: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} UTF-8 metin değil, dolayısıyla bir QSON dosyası değil',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} bir JSON dosyası değil, dolayısıyla bir QSON dosyası değil',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} bir QSON operasyonu içermiyor',
			'qsonImport.busy' => 'Zaten bir içe aktarma çalışıyor. Başka birini başlatmadan önce bitmesini bekleyin.',
			'adifImport.title' => 'ADIF\'ten QSO İçe Aktar',
			'adifImport.reading' => ({required Object filename}) => '${filename} okunuyor…',
			'adifImport.comparing' => ({required Object filename}) => '${filename} önceki içe aktarmalarla karşılaştırılıyor…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} kayıt', other: '${formatted} kayıt', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${total} kayıt, ${unique} benzersiz QSO', other: '${total} kayıt, ${unique} benzersiz QSO', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesi zaten logunuzda', other: '${formatted} tanesi zaten logunuzda', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Bu dosya ${date} tarihinde zaten içe aktarılmıştı',
			'adifImport.downloadCopy' => 'İndir',
			'adifImport.copyUnavailable' => ({required Object filename}) => '${filename} dosyasının kopyası indirilemedi.',
			'adifImport.noCopyKept' => ({required Object filename}) => '${filename} dosyasının kopyası saklanmıyor.',
			'adifImport.copySaved' => ({required Object location}) => '${location} konumuna kaydedildi',
			'adifImport.copySavedNamed' => ({required Object names}) => '${names} kaydedildi',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesi logunuzdan silinmiş, bu yüzden yeniden içe aktarılmıyor', other: '${formatted} tanesi logunuzdan silinmiş, bu yüzden yeniden içe aktarılmıyor', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} QSO hangi çağrı işaretiyle yapıldığını belirtmiyor', other: '${formatted} QSO hangi çağrı işaretiyle yapıldığını belirtmiyor', ), 
			'adifImport.stationCallLabel' => 'Şu çağrı işaretiyle içe aktar',
			'adifImport.stationCallConfirm' => 'Devam et',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesi içe aktarılacak', other: '${formatted} tanesi içe aktarılacak', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} yeni temas', other: '${formatted} yeni temas', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesi mevcut bir temasla birleşecek', other: '${formatted} tanesi mevcut temaslarla birleşecek', ), 
			'adifImport.showChanges' => 'Değişiklikleri göster',
			'adifImport.hideChanges' => 'Değişiklikleri gizle',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(boş)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} boş alan dolduruldu', other: '${formatted} boş alan dolduruldu', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 've ${count} temas daha', other: 've ${formatted} temas daha', ), 
			'adifImport.noReplacements' => 'Logunuzdaki hiçbir değerin üzerine yazılmıyor',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesi içe aktarılamaz (çağrı işareti yok)', other: '${formatted} tanesi içe aktarılamaz (çağrı işareti yok)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesinin daha yakından incelenmesi gerekiyor', other: '${formatted} tanesinin daha yakından incelenmesi gerekiyor', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} temas için referanslar ve onaylar okunamadı', other: '${formatted} temas için referanslar ve onaylar okunamadı', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} temas için ${programs} referansları veya onayları eksik olabilir', other: '${formatted} temas için ${programs} referansları veya onayları eksik olabilir', ), 
			'adifImport.stackingTypesUnknown' => 'Birleştirilen temaslar bir referansı kaybedebilir — aktiviteler hangi türlerin birlikte sayılabildiğini bildiremedi. Bunu önlemek için iptal edip yeniden deneyin.',
			'adifImport.nothingToImport' => 'Bu dosyada içe aktarılabilecek bir şey yok',
			'adifImport.confirm' => 'İçe Aktar',
			'adifImport.importing' => ({required Object filename}) => '${filename} içe aktarılıyor…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${filename} dosyasından ${count} temas içe aktarıldı', other: '${filename} dosyasından ${formatted} temas içe aktarıldı', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => '${filename} içe aktarılamadı: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} bir ADIF dosyasına benzemiyor',
			'adifImport.needsManage' => 'Bu paylaşılan operasyona yalnızca sahibi veya bir yöneticisi dosya içe aktarabilir',
			'adifImport.needsAccountManage' => 'Bu hesaba yalnızca sahibi veya bir yöneticisi dosya içe aktarabilir',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Uyarı: bu ADIF\'te ${calls} çağrılarına ait QSO\'lar var, ancak devam ederseniz ${station} olarak içe aktarılacaklar.',
			'adifImport.stationCallJoin' => ' ve ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} tanesinin tarihi yok ve içe aktarılamaz', other: '${formatted} tanesinin tarihi yok ve içe aktarılamaz', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Bu dosya ${refs} aktivasyonunu kaydediyor.',
			'adifImport.addActivation' => 'Bu operasyona ekle',
			'adifImport.recordFailed' => ({required Object filename}) => '${filename} dosyasının içe aktarıldığına dair kayıt saklanamadı, bu yüzden dosyayı yeniden içe aktarırsanız daha önce içe aktarıldığı söylenmeyecek.',
			'adifImport.shortfall' => ({required Object planned, required Object written}) => '${planned} kayıttan yalnızca ${written} tanesi uygulanabildi — siz karar verirken log değişti.',
			'adifImport.busy' => 'Zaten bir içe aktarma çalışıyor. Başka birini başlatmadan önce bitmesini bekleyin.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} dosyasında ${limit} QSO\'dan fazla var; bir operasyon tek seferde en fazla bu kadarını içe aktarabilir.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} dosyasında ${limit} QSO\'dan fazla var. Bir operasyona ADIF içe aktarmak, büyük bir logu getirmek için değil, birkaç QSO eklemek içindir — bunun için Loglar görünümünü kullanın. Eminseniz geliştirici modu yine de içe aktarmanıza izin verir.',
			'adifImport.importAnyway' => 'Yine de içe aktar',
			'offline.statusOffline' => 'İnternet: ÇEVRİMDIŞI',
			'offline.statusOnline' => 'İnternet: bağlı',
			'offline.noRoute' => 'Hiç ağ bağlantısı yok.',
			'offline.unreachable' => 'Ağ açık, ancak hiçbir sunucu yanıt vermiyor — çoğu zaman bir tarayıcıda bekleyen bir giriş sayfasının işareti.',
			'offline.reachable' => 'Tüm hizmetler beklendiği gibi yanıt veriyor.',
			'offline.whatStops' => 'Sorgular, spotlar ve veri dosyaları duraklatıldı. Loglama ve yakındaki cihazlarla senkronizasyon devam ediyor.',
			'offline.servicesTitle' => 'Hizmetler',
			'offline.noServices' => 'Henüz hiçbir hizmet durum bildirmedi.',
			'offline.lastSuccess' => ({required Object when}) => 'Son yanıt ${when} önce',
			'offline.neverSucceeded' => 'Henüz yanıt vermedi',
			'offline.nextAttempt' => ({required Object when}) => 'Sonraki deneme ${when} sonra',
			'offline.nextAttemptNow' => 'Sonraki deneme zamanı geldi',
			'offline.retry' => 'Şimdi tekrar dene',
			'offline.retrying' => 'Deneniyor…',
			'offline.retryReached' => 'Yeniden çevrimiçi.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Hâlâ yanıt yok.',
			'offline.retryNotAttempted' => 'Şu anda gönderilecek bir şey yok.',
			'offline.retryThrottled' => 'Az önce denendi — biraz bekleyin.',
			'offline.retryDisabled' => 'Senkronizasyon kapalı, bu yüzden yoklama yapılacak bir şey yok.',
			'offline.syncService' => 'Ham2K LoFi senkronizasyonu',
			'offline.retryInFlight' => 'Zaten deneniyor — bekleyin.',
			'exportSettings.defaultsDescription' => 'Tüm dışa aktarımlar için temel ayarlar; referans aktiviteleri ve diğer aktiviteler için ayrı dosya adı ve başlık şablonlarıyla. Her dışa aktarma türü kendi varsayılanlarını veya özel ayarlarını sağlayabilir.',
			'exportSettings.referenceActivities' => 'Referans Aktiviteleri',
			'exportSettings.otherActivities' => 'Diğer Aktiviteler',
			'exportSettings.adifFields' => 'ADIF Alanları',
			'exportSettings.loadFailed' => 'Dışa aktarma ayarları yüklenemedi.',
			'exportSettings.retry' => 'Tekrar dene',
			'exportSettings.compactFileNamesDescriptionOn' => 'Kısa dosya adları kullanılıyor, örneğin N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Açıklayıcı dosya adları kullanılıyor, örneğin 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'ADIF dosyalarına adlar, adresler, e-postalar, notlar ve kesin konumlar dahil ediliyor.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Adlar, adresler, e-postalar ve notlar çıkarılıyor; konumlar altı karakterli grid\'lerle sınırlanıyor.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Çağrı işareti sorgu hizmetlerinden gelen bilgiler dahil ediliyor.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Çağrı işareti sorgu hizmetlerinden gelen bilgiler çıkarılıyor; elle girilen değerler korunuyor.',
			'exportSettings.customTemplatesDescriptionOn' => 'Özel şablonlarınız etkin ve aşağıda düzenlenebilir.',
			'exportSettings.customTemplatesDescriptionOff' => 'Varsayılan şablonlar etkin. Özel şablonlarınız daha sonra için saklanıyor.',
			'exportSettings.type' => 'Dışa aktarma türü',
			'exportSettings.defaults' => 'Varsayılanlar',
			'exportSettings.includeLookupData' => 'Sorgu verilerini dahil et',
			'exportSettings.customTemplates' => 'Özel şablonlar',
			'exportSettings.filenameTemplate' => 'Dosya adı şablonu',
			'exportSettings.compactFilenameTemplate' => 'Kısa dosya adı şablonu',
			'exportSettings.titleTemplate' => 'Başlık şablonu',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO Notları',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO Yorumları',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL Mesajı',
			'exportSettings.shared' => 'Ayarlar, bu dışa aktarma türünü kullanan her uzantıya uygulanır.',
			'templateEditor.previewLabel' => 'Önizleme:',
			'templateEditor.reset' => 'Sıfırla',
			'templateEditor.docs' => 'Şablon Belgeleri',
			'templateEditor.preview' => 'Örnek önizleme',
			'templateEditor.reference' => 'Şablon referansı',
			'templateEditor.attributes' => 'Mevcut Öznitelikler',
			'templateEditor.filters' => 'Filtreler',
			'templateEditor.flowControl' => 'Akış Kontrolü',
			'templateEditor.unavailable' => 'Uzantılar hazır olana kadar önizleme kullanılamaz.',
			'templateEditor.empty' => '(boş çıktı)',
			'fileOpen.dropHint' => 'Dosyanızı buraya bırakın',
			'fileOpen.chooseTitle' => ({required Object filename}) => '${filename} dosyasını aç',
			'fileOpen.cannotOpen' => ({required Object filename}) => '${filename} açılamıyor',
			'fileOpen.cannotOpenDetail' => 'Bu dosyanın içeriğini tanımıyoruz',
			'fileOpen.installExtension' => 'Uzantıyı yükle',
			'fileOpen.importKeyboardShortcuts' => 'Klavye kısayolu seti olarak içe aktar',
			'fileOpen.importCwMessages' => 'CW mesaj seti olarak içe aktar',
			'fileOpen.importVoiceMessages' => 'Sesli mesaj seti olarak içe aktar',
			'fileOpen.importTheme' => 'Tema olarak içe aktar',
			'fileOpen.importIntoLogs' => 'Loglar görünümüne içe aktar',
			'fileOpen.importInto' => ({required Object name}) => '${name} içine aktar',
			'fileOpen.importAsOperation' => 'Yeni operasyon olarak içe aktar',
			'fileOpen.importLayoutInto' => ({required Object view}) => '${view} düzeni olarak içe aktar',
			'fileOpen.importChaseClaims' => 'Avlama görünümüne içe aktar',
			'sharedOperations.joined' => 'Paylaşılan bir operasyona katıldınız',
			'sharedOperations.joinedFor' => ({required Object owner}) => '${owner} tarafından paylaşılan bir operasyona katıldınız',
			'sharedOperations.asked' => 'Katılma isteği gönderdiniz. Sahibi veya bir yönetici karar verecek',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => '${title} operasyonuna katılma isteği gönderdiniz. ${owner} veya bir yönetici karar verecek',
			'sharedOperations.unknownCode' => 'Bu katılım koduna sahip paylaşılan operasyon yok',
			'sharedOperations.removed' => 'Bu cihaz o operasyondan çıkarıldı',
			'sharedOperations.rateLimited' => 'Çok fazla deneme. Daha sonra tekrar deneyin',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Çok fazla deneme. ${count} dakika sonra tekrar deneyin', other: 'Çok fazla deneme. ${count} dakika sonra tekrar deneyin', ), 
			'sharedOperations.ownOperation' => 'Bu sizin operasyonlarınızdan biri',
			'sharedOperations.unexpected' => 'Katılınamadı: yanıt anlaşılamadı',
			'sharedOperations.noAccount' => 'Paylaşılan bir operasyona katılmak için Ayarlar\'dan senkronizasyonu açın',
			'sharedOperations.failed' => ({required Object error}) => 'Katılınamadı: ${error}',
			'sharedOperations.unavailable' => 'Katılmak için senkronizasyon sunucusuna ulaşılamadı',
			'sharedOperations.noNearby' => 'Yakında bu katılım koduna sahip cihaz yok ve senkronizasyon sunucusuna ulaşılamıyor',
			'sharedOperations.request' => ({required Object call}) => '${call} katılmak istiyor',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call}, ${title} operasyonuna katılmak istiyor',
			'sharedOperations.requestOpen' => 'Aç',
			'sharedOperations.joinedTo' => ({required Object title}) => '${title} operasyonuna katıldınız',
			'sharedOperations.declinedFor' => ({required Object owner}) => '${owner} tarafından paylaşılan operasyona katılma isteğiniz reddedildi',
			'sharedOperations.declined' => 'Paylaşılan bir operasyona katılma isteğiniz reddedildi',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => '${title}, ${device} cihazından kurtarılsın mı?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Paylaşılan operasyonunuz ${device} cihazından kurtarılsın mı?',
			'sharedOperations.recover' => 'Kurtar',
			'sharedOperations.recoverLater' => 'Şimdi değil',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Cihazlarınız uzaktayken üyeler ${title} operasyonunu sakladı',
			'sharedOperations.proposed.keptAny' => 'Cihazlarınız uzaktayken üyeler paylaşılan operasyonlarınızdan birini sakladı',
			'sharedOperations.proposed.review' => 'İncele',
			'sharedOperations.proposed.title' => 'Üyelerin sakladıkları',
			'sharedOperations.proposed.body' => 'Cihazlarınız uzaktayken üyelerin cihazları bu paylaşılan operasyonu sakladı. Sakladıkları her şeyle birlikte loglarınıza eklemek için kabul edin.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'İstasyon: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${count} temas', other: '${count} temas', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Saklayanlar: ${calls}',
			'sharedOperations.proposed.accept' => 'Kabul et',
			'sharedOperations.proposed.unreadable' => 'Üyelerin sakladıkları okunamadı. Daha sonra tekrar deneyin',
			'sharedOperations.proposed.gone' => 'Bu operasyon için bekleyen bir şey artık yok',
			'sharedOperations.proposed.notTaken' => 'Bu operasyon loglarınıza eklenemedi',
			'sharedOperations.proposed.noRecord' => 'Üyeler temasları sakladı ama operasyonun kendisini saklamadı. Senkronize olduklarında tekrar deneyin',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} sona erdi. Loglarınızda bir kopyası saklansın mı?',
			'sharedOperations.ended.offerAny' => 'Paylaşılan bir operasyon sona erdi. Loglarınızda bir kopyası saklansın mı?',
			'sharedOperations.ended.keep' => 'Kopya sakla',
			'sharedOperations.ended.noThanks' => 'Hayır, teşekkürler',
			'sharedOperations.ended.notKept' => ({required Object title}) => '${title} için kopya saklanamadı. Tekrar denensin mi?',
			'sharedOperations.ended.untitled' => 'paylaşılan bir operasyon',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => '${title} bu cihazdan kaldırıldı: paylaşımı sona erdi',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => '${title} bu cihazdan kaldırıldı: operasyondan çıkarıldınız',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => '${title} bu cihazdan kaldırıldı: operasyondan ayrıldınız',
			'sharedOperations.noAnswer' => 'Bu katılım koduna sahip yakındaki cihaz yanıt vermedi. Tekrar deneyin',
			'sharedOperations.refused.title' => 'Değişiklik kaydedilmedi',
			'sharedOperations.refused.sharingEnded' => 'Bu paylaşılan operasyon sona erdi. Hâlâ okuyabilirsiniz ama değiştiremezsiniz',
			'sharedOperations.refused.notAdmitted' => 'Bu cihaz şu anda bu paylaşılan operasyona katılmıyor, bu yüzden onu değiştiremez',
			'sharedOperations.refused.noMaker' => 'Bu paylaşılan operasyona loglamak için senkronizasyon açık ve hesabınıza bağlı olmalı',
			'sharedOperations.refused.viewOnly' => 'Bu paylaşılan operasyonu görüntüleyebilirsiniz ama ona loglayamazsınız',
			'sharedOperations.refused.notOwnContact' => 'Bu paylaşılan operasyonda yalnızca bu cihazın logladığı temasları değiştirebilirsiniz',
			'sharedOperations.refused.needsManage' => 'Bunu yalnızca bu paylaşılan operasyonun sahibi veya bir yöneticisi değiştirebilir',
			'sharedOperations.refused.needsOwner' => 'Bunu yalnızca bu paylaşılan operasyonun sahibi değiştirebilir',
			'diagInfo.title' => 'Tanılama Bilgileri',
			'diagInfo.gathering' => 'Tanılama bilgileri toplanıyor…',
			'diagInfo.copy' => 'Kopyala',
			'diagInfo.copied' => 'Tanılama bilgileri panoya kopyalandı',
			'diagInfo.send' => 'Sunucuya gönder',
			'diagInfo.sent' => 'Gönderildi. Teşekkürler!',
			'diagInfo.notSent' => 'Bu build rapor gönderemez. Metni kopyalayıp bize kendiniz gönderin',
			'diagInfo.sendFailed' => 'Gönderilemedi. Metni kopyalayıp bize kendiniz gönderin',
			'diagInfo.offline' => 'Çevrimdışısınız. Metni kopyalayıp bize kendiniz gönderin',
			'diagInfo.copyFailed' => 'Kopyalanamadı. Metni seçip kendiniz kopyalayın',
			'wrapped.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.close' => 'Wrapped\'i kapat',
			'wrapped.previous' => 'Önceki slayt',
			'wrapped.next' => 'Sonraki slayt',
			'wrapped.shareMessage' => ({required Object year}) => 'Ham2K Power Logger ile havada geçen ${year} yılım #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Slayt paylaşılamadı. Tekrar deneyin.',
			'wrapped.saveFailed' => ({required Object error}) => 'Slayt kaydedilemedi: ${error}',
			'wrapped.copyFailed' => 'Görüntü panoya kopyalanamadı. Tekrar deneyin.',
			'wrapped.footer.whose' => ({required Object call}) => '${call} için',
			'wrapped.intro.kicker' => 'Havadaki',
			'wrapped.intro.onTheAir' => 'yılınız',
			'wrapped.intro.counting' => ({required Object percent}) => 'Frekansa ayarlanıyor… %${percent}',
			'wrapped.intro.error' => 'Logunuz okunamadı',
			'wrapped.intro.notEnough' => ({required Object year, required Object count}) => 'Wrapped için ${year} yılında ${count} QSO gerekiyor',
			'wrapped.intro.swipe' => 'Yılınızı açmak için yukarı kaydırın!',
			'wrapped.intro.swipeDesktop' => 'Yılınızı açmak için aşağı kaydırın!',
			'wrapped.totals.kicker' => 'Bu yıl logladığınız',
			'wrapped.totals.qsos' => 'QSO',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} operasyonda', other: '${fmtCount} operasyonda', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} günde', other: '${fmtCount} farklı günde', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'bir saatten fazla havada', other: '${fmtCount} saatten fazla havada', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'bir dakikadan fazla havada', other: '${fmtCount} dakikadan fazla havada', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} dakika', other: '${fmtCount} dakika', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} saat', other: '${fmtCount} saat', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Bu da ${every} başına bir QSO demek,',
			'wrapped.totals.allYear' => 'tüm yıl boyunca.',
			'wrapped.bandsModes.kicker' => 'Kadrandaki eviniz',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSO', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} CW QSO ile', other: '${fmtCount} CW QSO ile', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} telefon QSO\'su ile', other: '${fmtCount} telefon QSO\'su ile', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} dijital QSO ile', other: '${fmtCount} dijital QSO ile', ), 
			'wrapped.bandsModes.cwPersona' => 'bir CW ustasısınız',
			'wrapped.bandsModes.phonePersona' => 'eterin sesisiniz',
			'wrapped.bandsModes.dataPersona' => 'bir dijital sihirbazsınız',
			'wrapped.activations.kicker' => 'Sahaya çıkıp aktive ettiğiniz',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} tamamlanmış ${program} aktivasyonunda', other: '${fmtCount} tamamlanmış ${program} aktivasyonunda', ), 
			'wrapped.activations.favorite' => 'En sevdiğiniz yer',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} aktivasyon', other: '${fmtCount} aktivasyon', ), 
			'wrapped.hunting.kicker' => 'Öbür taraftan avladığınız',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} ${program} QSO\'sunda', other: '${fmtCount} ${program} QSO\'sunda', ), 
			'wrapped.hunting.favorite' => 'Hep geri döndüğünüz',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.programRefs' => ({required Object program, required Object unit}) => '${program} ${unit}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'park', other: 'park', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'zirve', other: 'zirve', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'doğa koruma alanı', other: 'doğa koruma alanı', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'zirve', other: 'zirve', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'sığınak', other: 'sığınak', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'deniz feneri', other: 'deniz feneri', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'deniz feneri', other: 'deniz feneri', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'kale', other: 'kale', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'kale', other: 'kale', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'kale', other: 'kale', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'göl', other: 'göl', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'silo', other: 'silo', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'kule', other: 'kule', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'değirmen', other: 'değirmen', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'yer', other: 'yer', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'gmina', other: 'gmina', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'referans', other: 'referans', ), 
			'wrapped.people.kicker' => 'Çalıştığınız',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'farklı istasyon', other: 'farklı istasyon', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} tanesiyle yalnızca bir kez',
			'wrapped.people.bestie' => 'Havadaki en yakın dostunuz',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'Birlikte ${fmtCount} QSO', other: 'Birlikte ${fmtCount} QSO', ), 
			'wrapped.people.regulars' => 'Hızlı aramanızdaki diğerleri',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO', ), 
			'wrapped.dxcc.kicker' => 'Sinyallerinizin ulaştığı',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'DXCC varlığı', other: 'DXCC varlığı', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} kıtada', other: '${fmtCount} kıtada', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} tanesi logunuzda yeni',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 've ${fmtCount} daha',
			'wrapped.dxcc.mostWorked' => 'En çok çalışılan',
			'wrapped.map.kicker' => 'QSO\'larınızın düştüğü',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'grid karesi', other: 'grid karesi', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: '${fmtCount} Maidenhead alanında', other: '${fmtCount} Maidenhead alanında', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 've ${fmtCount} grid karesinden çalıştınız', other: 've ${fmtCount} grid karesinden çalıştınız', ), 
			'wrapped.distance.kicker' => 'Sinyallerinizin kat ettiği',
			'wrapped.distance.km' => 'kilometre',
			'wrapped.distance.miles' => 'mil',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Bu, Ay\'a ${fmtCount} yolculuk demek',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Bu, Dünya\'nın çevresinde ${fmtCount} tur demek',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Bu, Dünya\'nın çevresinin %${percent} kadarı demek',
			'wrapped.distance.longest' => 'En uzun QSO\'nuzun ulaştığı',
			'wrapped.time.kicker' => 'Çalışma saatleriniz diyor ki',
			'wrapped.time.nightOwl' => 'Gece Kuşu',
			'wrapped.time.nightOwlLine' => 'Bantlar karanlıktan sonra daha iyi',
			'wrapped.time.earlyBird' => 'Şafak Devriyesi',
			'wrapped.time.earlyBirdLine' => 'Kahvaltıdan önce havada',
			'wrapped.time.lunchBreak' => 'Öğle Arası Operatörü',
			'wrapped.time.lunchBreakLine' => 'Bir elde sandviç, diğerinde mikrofon',
			'wrapped.time.weekendWarrior' => 'Hafta Sonu Savaşçısı',
			'wrapped.time.weekendWarriorLine' => 'Cumartesi ve pazar günleri telsize ait',
			'wrapped.time.anytime' => 'Her An Operatörü',
			'wrapped.time.anytimeLine' => 'Telsiz için her saat iyi bir saat',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'En iyi saat: ${fmtCount} QSO, ${date} saat ${time}', other: 'En iyi saat: ${fmtCount} QSO, ${date} saat ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('tr'))(count, one: 'En yoğun gün: ${date}, ${fmtCount} QSO', other: 'En yoğun gün: ${date}, ${fmtCount} QSO', ), 
			'wrapped.endings.kicker' => 'Çalıştığınız çağrı işaretlerinin bittiği harfler',
			'wrapped.endings.kickerAll' => 'Her harfle biten çağrı işaretleri,',
			'wrapped.endings.aToZ' => 'A\'dan Z\'ye',
			'wrapped.endings.ofLetters' => ({required Object total}) => '${total} harf içinden',
			'wrapped.endings.all' => 'Hiçbiri eksik değil.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Hâlâ eksik: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Bulunacak ${fmtCount} harf daha var',
			'wrapped.endings.nextYear' => 'Gelecek yıl için bir hedef',
			'wrapped.support.weWantTo' => 'İçtenlikle',
			'wrapped.support.thankYou' => 'Teşekkür Ederiz',
			'wrapped.support.trusting' => 'tüm bu QSO\'lar için Ham2K\'ye güvendiğiniz için!',
			'wrapped.support.isSupporter' => ({required Object year}) => 've ${year} destekçisi olduğunuz için teşekkürler!',
			'wrapped.support.moreHelp' => 'Ama bu projeyi sürdürmek için her zaman daha fazla yardıma ihtiyacımız var.',
			'wrapped.support.isSubscriber' => 've abone olduğunuz için teşekkürler!',
			'wrapped.support.badgeToo' => ({required Object year}) => '${year} rozetini de ister misiniz?',
			'wrapped.support.lastChance' => ({required Object year}) => '${year} rozetini almak için son şansınız',
			'wrapped.support.openSource' => 'Bu uygulama ücretsiz ve açık kaynaklıdır.',
			'wrapped.support.relyOnYou' => 'Bu projeyi sürdürmek için sizin gibi kullanıcıların desteğine güveniyoruz!',
			'wrapped.support.sharingHelps' => 'Bugün değil mi? Wrapped\'inizi paylaşmak da yardımcı olur.',
			'wrapped.support.become' => ({required Object year}) => '${year} Destekçisi Ol',
			'wrapped.support.contributeMore' => 'Daha fazla katkı sağla',
			'wrapped.notice.title' => 'Geri dönüp bakma zamanı',
			'wrapped.notice.text' => ({required Object year}) => '${year} yılınıza',
			'wrapped.notice.go' => 'Hadi başlayalım!',
			'wrapped.settingsRow.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.settingsRow.description' => 'Amatör telsizde geçen yılınız!',
			_ => null,
		};
	}
}
