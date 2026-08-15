import 'package:app/presentation/widgets/html/generic_webview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewBuilder extends StatelessWidget {
  const WebviewBuilder({
    super.key,
    this._html = '',
    this._url = '',
    this._height,
    this._width,
    this._onHttpError,
    this._onPageFinished,
    this._onProgress,
    this._onWebResourceError,
    this._onPageStarted,
  });

  factory WebviewBuilder.fromUrl({
    required String url,
    double? height,
    double? width,
    ValueSetter<HttpResponseError>? onHttpError,
    ValueSetter<String>? onPageFinished,
    ValueSetter<int>? onProgress,
    ValueSetter<WebResourceError>? onWebResourceError,
    ValueSetter<String>? onPageStarted,
    Key? key,
  }) => WebviewBuilder(
    key: key,
    url: url,
    height: height,
    width: width,
    onHttpError: onHttpError,
    onPageFinished: onPageFinished,
    onProgress: onProgress,
    onWebResourceError: onWebResourceError,
    onPageStarted: onPageStarted,
  );

  factory WebviewBuilder.fromHtml({
    required String html,
    double? height,
    double? width,
    Key? key,
  }) => WebviewBuilder(key: key, html: html, height: height, width: width);

  final String _html;
  final String _url;
  final double? _height;
  final double? _width;

  final ValueSetter<HttpResponseError>? _onHttpError;
  final ValueSetter<String>? _onPageFinished;
  final ValueSetter<int>? _onProgress;
  final ValueSetter<WebResourceError>? _onWebResourceError;
  final ValueSetter<String>? _onPageStarted;

  @override
  Widget build(BuildContext context) {
    if (_html.isNotEmpty) {
      return SizedBox(
        height: _height,
        width: _width,
        child: CustomScrollView(
          primary: false,
          slivers: [
            SliverToBoxAdapter(child: GenericWebView.fromHtml(html: _html)),
          ],
        ),
      );
    }
    return SizedBox(
      height: _height,
      width: _width,
      child: CustomScrollView(
        primary: false,
        slivers: [
          SliverFillRemaining(
            child: GenericWebView.fromUrl(
              url: _url,
              onHttpError: _onHttpError,
              onPageFinished: _onPageFinished,
              onProgress: _onProgress,
              onWebResourceError: _onWebResourceError,
              onPageStarted: _onPageStarted,
            ),
          ),
        ],
      ),
    );
  }
}
