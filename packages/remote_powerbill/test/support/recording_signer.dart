import 'dart:typed_data';

import 'package:remote_powerbill/remote_powerbill.dart';

/// Records what it was asked to sign and answers with headers that name the
/// timestamp, so wiring can be checked without a key.
final class RecordingSigner implements AppSigner {
  /// Every request signed: method, URI and timestamp.
  final calls = <({String method, String uri, int timestamp})>[];

  /// Every body signed.
  final bodies = <Uint8List>[];

  @override
  Future<Map<String, String>> headersFor({
    required String method,
    required String requestUri,
    required Uint8List body,
    required int timestamp,
  }) async {
    calls.add((method: method, uri: requestUri, timestamp: timestamp));
    bodies.add(body);
    return {
      DeviceKeySigner.signatureHeader: 'signature-$timestamp',
      DeviceKeySigner.timestampHeader: '$timestamp',
    };
  }
}
