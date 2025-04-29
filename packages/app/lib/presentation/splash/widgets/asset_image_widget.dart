import 'package:flutter/material.dart';
import 'package:power_bill/enums/image_enum.dart';
import 'package:power_bill/presentation/extensions/build_context_extension.dart';
import 'package:power_bill/presentation/extensions/widget_extension.dart';

class AssetImageWidget extends StatelessWidget {
  const AssetImageWidget(
    ImageEnum imageEnum, {
    super.key,
    double? height,
    double? width,
    BoxFit fit = BoxFit.contain,
    double opacity = 1.0,
    String? semanticsLabel,
    Gradient? gradient,
  }) : _imageEnum = imageEnum,
       _height = height,
       _width = width,
       _fit = fit,
       _opacity = opacity,
       _semanticsLabel = semanticsLabel,
       _gradient = gradient;

  final ImageEnum _imageEnum;
  final double? _height;
  final double? _width;
  final BoxFit _fit;
  final double _opacity;
  final String? _semanticsLabel;
  final Gradient? _gradient;

  @override
  Widget build(BuildContext context) {
    if (_gradient != null) {
      return AnimatedOpacity(
        opacity: _opacity,
        duration: Durations.medium2,
        child: Image.asset(
          _imageEnum.path,
          height: _height,
          width: _width,
          fit: _fit,
          semanticLabel: _semanticsLabel,
          bundle: DefaultAssetBundle.of(context),
          errorBuilder:
              (context, error, stackTrace) => const Icon(Icons.error_outline),
        ).gradient(gradient: _gradient),
      );
    }
    return AnimatedOpacity(
      opacity: _opacity,
      duration: Durations.medium2,
      child: Image.asset(
        _imageEnum.path,
        height: _height,
        width: _width,
        fit: _fit,
        semanticLabel: _semanticsLabel,
        bundle: context.assetBundle,
        errorBuilder:
            (context, error, stackTrace) => const Icon(Icons.error_outline),
      ),
    );
  }
}
