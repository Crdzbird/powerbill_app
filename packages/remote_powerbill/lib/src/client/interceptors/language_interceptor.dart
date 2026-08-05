import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/client/language/api_language.dart';

/// Tells the API which language to answer in, on every request.
///
/// The server resolves the `lang` query parameter first, then this header,
/// then Spanish. Nothing in the app sends `lang`, so this is the only thing
/// standing between a Catalan user and a Spanish push notification.
///
/// ## Why a header and not a query parameter
///
/// The requests are signed, and the signature covers the request URI exactly
/// as it goes on the wire. A query parameter added by an interceptor would be
/// appended *after* the client computed the signature over the URI without it,
/// and every call would fail verification. A header is outside the signed
/// string, so it can be attached here.
///
/// It is also what `Vary: X-Language` on the legal endpoints keys on, so a
/// cache keyed by URL alone cannot serve one language's terms to another.
final class LanguageInterceptor extends Interceptor {
  /// Reads the tag afresh per request, rather than capturing one at
  /// construction: the client outlives any particular language choice, and
  /// the user can change it from Settings at any point.
  const LanguageInterceptor({String? Function()? tag}) : _tag = tag;

  final String? Function()? _tag;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Absent rather than empty when the app has not resolved a locale yet.
    // An empty header is a value the server has to decide what to do with;
    // no header is the case it already documents a fallback for.
    if ((_tag ?? () => ApiLanguage.tag)() case final tag?) {
      options.headers['X-Language'] = tag;
    }
    handler.next(options);
  }
}
