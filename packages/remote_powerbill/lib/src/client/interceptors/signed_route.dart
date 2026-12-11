import 'package:dio/dio.dart';
import 'package:remote_powerbill/src/enums/endpoint_path.dart';

/// Where a request goes, in the two forms the signing interceptors need.
extension SignedRoute on RequestOptions {
  /// The path and query exactly as they go on the wire. The server rebuilds
  /// this string, and any difference, a re-ordered query included, fails the
  /// signature.
  String get wireUri {
    final target = uri;
    return target.hasQuery ? '${target.path}?${target.query}' : target.path;
  }

  /// Whether the server demands a device signature on this request. The base
  /// URL's own path, if it has one, is not part of the endpoint.
  bool get mustBeSigned {
    final base = Uri.parse(baseUrl).path;
    final prefix = base.endsWith('/')
        ? base.substring(0, base.length - 1)
        : base;
    final path = uri.path;
    final relative = path.startsWith(prefix)
        ? path.substring(prefix.length)
        : path;
    return EndpointPath.isSigned(relative);
  }
}
