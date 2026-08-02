import 'dart:async';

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
    _controller = WebViewController();
    // Every WebViewController setter is asynchronous. The old cascade fired
    // them without awaiting, so configuration and the first load raced; this
    // sequences them and starts loading only once the delegate is attached.
    unawaited(_configure());
  }

  /// Applies the controller settings, then loads whichever source was given.
  Future<void> _configure() async {
    await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await _controller.enableZoom(true);
    await _controller.setNavigationDelegate(
      NavigationDelegate(
        onHttpError: widget._onHttpError,
        onPageFinished: widget._onPageFinished,
        onProgress: widget._onProgress,
        onWebResourceError: widget._onWebResourceError,
        onPageStarted: widget._onPageStarted,
      ),
    );
    if (widget._html.isNotEmpty) {
      await _controller.loadHtmlString(widget._html);
    }
    if (widget._url.isNotEmpty) {
      await _controller.loadRequest(Uri.parse(widget._url));
    }
  }

  /// Reloads when the user drags down from the very top — a pull to refresh.
  Future<void> _reloadIfAtTop(DragDownDetails details) async {
    final position = await _controller.getScrollPosition();
    if (position.dy == 0 && details.globalPosition.direction < 1) {
      await _controller.reload();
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
                    ..onDown = (dragDownDetails) =>
                        unawaited(_reloadIfAtTop(dragDownDetails)),
            ),
          ),
    ),
  );
}
