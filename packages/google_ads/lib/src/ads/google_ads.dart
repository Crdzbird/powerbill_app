part of 'google_ads_datasource.dart';

final class GoogleAds extends GoogleAdsDatasource {
  GoogleAds({required MobileAds mobileAds}) : _mobileAds = mobileAds;
  final MobileAds _mobileAds;

  @override
  Future<void> init() => _mobileAds.initialize();

  @override
  Future<BannerAd> bannerAd({
    required BannerAdListener listener,
    AdRequest request = const AdRequest(),
    bool isIos = false,
    int adWidth = 320,
    AdSize adSize = AdSize.banner,
  }) async {
    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      adWidth,
    );
    return BannerAd(
      size: size ?? adSize,
      adUnitId:
          isIos
              ? 'ca-app-pub-3437307038833129/3136713461'
              : 'ca-app-pub-3437307038833129/6507329873',
      listener: listener,
      request: request,
    );
  }
}
