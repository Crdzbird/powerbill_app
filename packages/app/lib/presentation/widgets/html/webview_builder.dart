import 'package:flutter/material.dart';
import 'package:power_bill/presentation/widgets/html/generic_webview.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebviewBuilder extends StatelessWidget {
  const WebviewBuilder({
    super.key,
    String html = '',
    String url = '',
    double? height,
    double? width,
    ValueSetter<HttpResponseError>? onHttpError,
    ValueSetter<String>? onPageFinished,
    ValueSetter<int>? onProgress,
    ValueSetter<WebResourceError>? onWebResourceError,
    ValueSetter<String>? onPageStarted,
  }) : _html = html,
       _url = url,
       _height = height,
       _width = width,
       _onHttpError = onHttpError,
       _onPageFinished = onPageFinished,
       _onProgress = onProgress,
       _onWebResourceError = onWebResourceError,
       _onPageStarted = onPageStarted;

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
