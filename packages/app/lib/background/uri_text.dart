import 'dart:convert';
import 'dart:io';

/// Fetches [uri] as UTF-8 text, or null if anything at all goes wrong.
///
/// Short timeouts on purpose. This runs behind a sheet nobody asked for, so a
/// store that is slow to answer should cost the launch nothing and produce no
/// prompt, which is what every failure here already means.
Future<String?> readUriText(Uri uri) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 5);
  try {
    final request = await client.getUrl(uri);
    final response = await request.close().timeout(const Duration(seconds: 5));
    if (response.statusCode != HttpStatus.ok) return null;
    return await response.transform(utf8.decoder).join();
  } on Object {
    return null;
  } finally {
    client.close(force: true);
  }
}
