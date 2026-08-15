import 'package:app/models/enums/image_enum.dart';
import 'package:app/models/extensions/build_context_extension.dart';
import 'package:app/models/extensions/widget_extension.dart';
import 'package:material_ui/material_ui.dart';

class AssetImageWidget extends StatelessWidget {
  const AssetImageWidget(
    ImageEnum imageEnum, {
    super.key,
    this._height,
    this._width,
    this._fit = BoxFit.contain,
    this._opacity = 1.0,
    this._semanticsLabel,
    this._gradient,
  }) : _imageEnum = imageEnum;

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
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.error_outline),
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
        errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.error_outline),
      ),
    );
  }
}
