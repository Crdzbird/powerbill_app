part of 'google_ads_cubit.dart';

sealed class GoogleAdsState extends Equatable {
  const GoogleAdsState();

  @override
  List<Object> get props => [];
}

final class AdLoading extends GoogleAdsState {}

final class AdLoaded extends GoogleAdsState {
  const AdLoaded({required this.ad, required this.bannerAd});

  final Ad ad;
  final BannerAd bannerAd;

  @override
  List<Object> get props => [ad, bannerAd];
}

final class AdFailure extends GoogleAdsState {
  const AdFailure(this.message);

  final String message;

  @override
  List<Object> get props => [message];
}
