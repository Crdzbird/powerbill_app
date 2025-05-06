import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class GenericWebView extends StatefulWidget {
  const GenericWebView({
    String url = '',
    String html = '',
    super.key,
    ValueSetter<HttpResponseError>? onHttpError,
    ValueSetter<String>? onPageFinished,
    ValueSetter<int>? onProgress,
    ValueSetter<WebResourceError>? onWebResourceError,
    ValueSetter<String>? onPageStarted,
  }) : _url = url,
       _html = html,
       _onHttpError = onHttpError,
       _onPageFinished = onPageFinished,
       _onProgress = onProgress,
       _onWebResourceError = onWebResourceError,
       _onPageStarted = onPageStarted;

  factory GenericWebView.fromUrl({
    required String url,
    ValueSetter<HttpResponseError>? onHttpError,
    ValueSetter<String>? onPageFinished,
    ValueSetter<int>? onProgress,
    ValueSetter<WebResourceError>? onWebResourceError,
    ValueSetter<String>? onPageStarted,
    Key? key,
  }) => GenericWebView(
    key: key,
    url: url,
    onHttpError: onHttpError,
    onPageFinished: onPageFinished,
    onProgress: onProgress,
    onWebResourceError: onWebResourceError,
    onPageStarted: onPageStarted,
  );
  factory GenericWebView.fromHtml({required String html, Key? key}) =>
      GenericWebView(key: key, html: html);

  final String _url;
  final String _html;
  final ValueSetter<HttpResponseError>? _onHttpError;
  final ValueSetter<String>? _onPageFinished;
  final ValueSetter<int>? _onProgress;
  final ValueSetter<WebResourceError>? _onWebResourceError;
  final ValueSetter<String>? _onPageStarted;

  @override
  State<GenericWebView> createState() => _PmcWebViewState();
}

class _PmcWebViewState extends State<GenericWebView> {
  late final WebViewController _controller;
  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..enableZoom(true)
          ..setNavigationDelegate(
            NavigationDelegate(
              onHttpError: widget._onHttpError,
              onPageFinished: widget._onPageFinished,
              onProgress: widget._onProgress,
              onWebResourceError: widget._onWebResourceError,
              onPageStarted: widget._onPageStarted,
            ),
          );
    if (widget._html.isNotEmpty) _controller.loadHtmlString(widget._html);
    if (widget._url.isNotEmpty) {
      _controller.loadRequest(Uri.parse(widget._url));
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: WebViewWidget(
      controller: _controller,
      gestureRecognizers:
          <Factory<OneSequenceGestureRecognizer>>{}..add(
            Factory<VerticalDragGestureRecognizer>(
              () =>
                  VerticalDragGestureRecognizer()
                    ..onDown = (DragDownDetails dragDownDetails) {
                      _controller.getScrollPosition().then((value) {
                        if (value.dy == 0 &&
                            dragDownDetails.globalPosition.direction < 1) {
                          _controller.reload();
                        }
                      });
                    },
            ),
          ),
    ),
  );
}
