import 'package:google_mobile_ads/google_mobile_ads.dart';

part 'google_ads.dart';

sealed class GoogleAdsDatasource {
  Future<void> init();
  Future<BannerAd> bannerAd({
    required BannerAdListener listener,
    AdRequest request = const AdRequest(),
    bool isIos = false,
    int adWidth = 320,
    AdSize adSize = AdSize.banner,
    String iosAdUnitId = '',
    String androidAdUnitId = '',
  });
}
