import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_ads/google_ads.dart';

part 'google_ads_state.dart';

final class GoogleAdsCubit extends Cubit<GoogleAdsState> {
  GoogleAdsCubit(GoogleAdsDatasource googleAdsDatasource)
    : _googleAdsDatasource = googleAdsDatasource,
      super(AdLoading());
  final GoogleAdsDatasource _googleAdsDatasource;

  Future<void> init() => _googleAdsDatasource.init();

  Future<void> showAd(bool isIos, int width) async {
    try {
      final bannerAd = await _googleAdsDatasource.bannerAd(
        isIos: isIos,
        adWidth: width,
        listener: BannerAdListener(
          onAdFailedToLoad: (ad, error) => emit(AdFailure(error.message)),
        ),
      );
      await bannerAd.load();
      emit(AdLoaded(ad: bannerAd, bannerAd: bannerAd));
    } on Exception catch (e) {
      emit(AdFailure(e.toString()));
    }
  }
}
