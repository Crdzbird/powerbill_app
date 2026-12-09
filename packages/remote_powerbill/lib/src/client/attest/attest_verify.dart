import 'dart:typed_data';

import 'package:remote_powerbill/src/models/api_envelope.dart';
import 'package:remote_powerbill/src/models/api_error.dart';
import 'package:remote_powerbill/src/models/attest_token.dart';

/// The verify call, as `PowerbillApiClient.attestVerify` makes it.
typedef AttestVerify =
    Future<(ApiError?, ApiEnvelope<AttestToken>?)> Function({
      required String platform,
      required String challengeId,
      String? keyId,
      String? assertion,
      String? integrityToken,
      Uint8List? deviceKey,
      List<Uint8List>? keyAttestation,
    });
