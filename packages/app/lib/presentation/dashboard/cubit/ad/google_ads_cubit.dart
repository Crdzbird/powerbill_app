import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';

part 'google_ads_state.dart';

final class GoogleAdsCubit extends Cubit<GoogleAdsState> {
  GoogleAdsCubit(GoogleAdsDatasource googleAdsDatasource)
    : _googleAdsDatasource = googleAdsDatasource,
      super(AdLoading());
  final GoogleAdsDatasource _googleAdsDatasource;
  BannerAd? _bannerAd;

  Future<void> init() => _googleAdsDatasource.init();

  Future<void> showAd(
    int width, {
    bool isIos = false,
    String androidAdUnitId = '',
    String iosAdUnitId = '',
  }) async {
    try {
      if (_bannerAd != null) return;
      _bannerAd = await _googleAdsDatasource.bannerAd(
        isIos: isIos,
        adWidth: width,
        iosAdUnitId: iosAdUnitId,
        androidAdUnitId: androidAdUnitId,
        listener: BannerAdListener(
          onAdFailedToLoad: (ad, error) => emit(AdFailure(error.message)),
        ),
      );
      await _bannerAd?.load();
      emit(AdLoaded(ad: _bannerAd!, bannerAd: _bannerAd!));
    } on Exception catch (e) {
      emit(AdFailure(e.toString()));
    }
  }

  @override
  Future<void> close() async {
    await _bannerAd?.dispose();
    return super.close();
  }
}
