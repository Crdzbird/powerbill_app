/// Envelope decoders for the collection endpoints.
///
/// These are top-level functions on purpose, and each one is spelled out
/// rather than folded into a shared generic. A closure cannot cross an isolate
/// boundary, so `decodeList(body, SomeType.fromMap)` written inline at a call
/// site is exactly the thing that cannot be handed to `compute`. Naming each
/// decoder is the price of being able to move it off the main thread at all.
///
/// Each returns null when the body is not a usable `{data, meta}` envelope,
/// which the caller turns into an `ApiError.malformed`.
library;

import 'package:remote_powerbill/src/models/api_envelope.dart';
import 'package:remote_powerbill/src/models/notification_topic.dart';
import 'package:remote_powerbill/src/models/powerbill.dart';
import 'package:remote_powerbill/src/models/price_source.dart';
import 'package:remote_powerbill/src/models/price_stats.dart';

/// Decodes an envelope of priced intervals.
ApiEnvelope<List<Powerbill>>? decodePowerbills(Object? body) =>
    ApiEnvelopeDecoder.decodeList(body, Powerbill.fromMap);

/// Decodes an envelope of per-source aggregates.
ApiEnvelope<List<PriceStats>>? decodePriceStats(Object? body) =>
    ApiEnvelopeDecoder.decodeList(body, PriceStats.fromMap);

/// Decodes an envelope of price sources.
ApiEnvelope<List<PriceSource>>? decodePriceSources(Object? body) =>
    ApiEnvelopeDecoder.decodeList(body, PriceSource.fromMap);

/// Top-level so it can cross an isolate boundary — a closure cannot.
ApiEnvelope<List<NotificationTopic>>? decodeNotificationTopics(Object? body) =>
    ApiEnvelopeDecoder.decodeList(body, NotificationTopic.fromMap);
