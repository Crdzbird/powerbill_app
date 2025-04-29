import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:power_bill/enums/lottie_enum.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';

class LoattieLoaderWidget extends StatelessWidget {
  const LoattieLoaderWidget(
    LottieEnum lottieEnum, {
    super.key,
    double? height,
    double? width,
    BoxFit fit = BoxFit.contain,
    bool loop = false,
    bool animate = true,
  }) : _lottieEnum = lottieEnum,
       _height = height,
       _width = width,
       _fit = fit,
       _loop = loop,
       _animate = animate;

  final LottieEnum _lottieEnum;
  final double? _height;
  final double? _width;
  final BoxFit _fit;
  final bool _loop;
  final bool _animate;

  @override
  Widget build(BuildContext context) => Lottie.asset(
    _lottieEnum.path,
    height: _height,
    width: _width,
    backgroundLoading: true,
    fit: _fit,
    bundle: context.assetBundle,
    filterQuality: FilterQuality.high,
    repeat: _loop,
    animate: _animate,
    errorBuilder: (_, __, ___) => const CircularProgressIndicator.adaptive(),
    renderCache: RenderCache.raster,
    key: key,
  );
}
