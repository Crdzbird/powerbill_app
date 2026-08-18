import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/transforms/mapper.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// The series the API returns when no `source` is requested.
///
/// `ree_pvpc` is the regulated tariff most users care about, and the one the
/// push notifications are based on.
const defaultSourceCode = 'ree_pvpc';

/// Converts between the cached [PowerbillEntity] and the wire [Powerbill].
///
/// Every field crosses one-for-one. In particular the pre-rendered display
/// fields are carried across verbatim rather than re-derived, so a row read
/// back out of the cache renders exactly like the one that came off the wire —
/// including on a device that is not in the publication timezone.
final class PowerbillTransformer
    with TransformMapper<PowerbillEntity, Powerbill> {
  @override
  Powerbill toDomain(PowerbillEntity entity) => Powerbill(
    id: entity.id,
    startsAt: entity.startsAt,
    endsAt: entity.endsAt,
    amount: entity.amount,
    amountLabel: entity.amountLabel,
    amountWithTax: entity.amountWithTax,
    amountWithTaxLabel: entity.amountWithTaxLabel,
    localDate: entity.localDate,
    localStartTime: entity.localStartTime,
    localEndTime: entity.localEndTime,
    hourLabel: entity.hourLabel,
    source: entity.sourceCode,
    cheapest: entity.cheapest,
  );

  @override
  PowerbillEntity toEntity(Powerbill domain) => PowerbillEntity(
    id: domain.id,
    // The foreign key into `price_sources`. Empty would violate it, so an
    // unattributed row is filed under the default series — which is what the
    // API returns when no `source` was requested.
    sourceCode: domain.source.isEmpty ? defaultSourceCode : domain.source,
    startsAt: domain.startsAt,
    endsAt: domain.endsAt,
    amount: domain.amount,
    amountLabel: domain.amountLabel,
    amountWithTax: domain.amountWithTax,
    amountWithTaxLabel: domain.amountWithTaxLabel,
    localDate: domain.localDate,
    localStartTime: domain.localStartTime,
    localEndTime: domain.localEndTime,
    hourLabel: domain.hourLabel,
    cheapest: domain.cheapest,
  );

  @override
  List<Powerbill> toDomainList(List<PowerbillEntity> entities) =>
      entities.map(toDomain).toList();

  @override
  List<PowerbillEntity> toEntityList(List<Powerbill> domains) =>
      domains.map(toEntity).toList();
}
