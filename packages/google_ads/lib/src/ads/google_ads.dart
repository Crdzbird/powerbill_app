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
    String iosAdUnitId = '',
    String androidAdUnitId = '',
  }) async {
    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      adWidth,
    );
    return BannerAd(
      size: size ?? adSize,
      adUnitId: isIos ? iosAdUnitId : androidAdUnitId,
      listener: listener,
      request: request,
    );
  }
}
