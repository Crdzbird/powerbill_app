import 'package:remote_powerbill/src/enums/endpoints_enum.dart';

/// Matches request paths against the [EndpointsEnum] templates.
extension EndpointPath on EndpointsEnum {
  /// Whether [requestPath] is this endpoint. Each `{name}` segment of the
  /// template stands for any one non-empty segment.
  bool matches(String requestPath) {
    final template = path.split('/');
    final actual = requestPath.split('/');
    if (template.length != actual.length) return false;
    for (var i = 0; i < template.length; i++) {
      final part = template[i];
      final placeholder = part.startsWith('{') && part.endsWith('}');
      if (placeholder && actual[i].isNotEmpty) continue;
      if (part != actual[i]) return false;
    }
    return true;
  }

  /// Whether a request to [requestPath], relative to the base URL, must carry
  /// a device signature.
  static bool isSigned(String requestPath) => EndpointsEnum.values.any(
    (endpoint) => endpoint.signed && endpoint.matches(requestPath),
  );
}
