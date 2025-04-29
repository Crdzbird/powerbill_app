import 'package:local_powerbill/local_powerbill.dart';
import 'package:powerbill_repository/src/transforms/mapper.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

/// A transformer that converts between [PowerbillEntity] and [Powerbill].
/// It implements the [TransformMapper] interface.
/// - [toDomain] converts a [PowerbillEntity] to a [Powerbill].
/// - [toEntity] converts a [Powerbill] to a [PowerbillEntity].
/// - [toDomainList] converts a list of [PowerbillEntity] to a list [Powerbill].
/// - [toEntityList] converts a list of [Powerbill] to a list [PowerbillEntity].
final class PowerbillTransformer
    with TransformMapper<PowerbillEntity, Powerbill> {
  @override
  Powerbill toDomain(PowerbillEntity entity) => Powerbill(
    id: entity.id,
    start: entity.start,
    end: entity.end,
    amount: entity.amount,
    cheapest: entity.cheapest,
    currency: entity.currency,
    date: entity.date,
    ivaAmount: entity.ivaAmount,
  );

  @override
  PowerbillEntity toEntity(Powerbill domain) => PowerbillEntity(
    id: domain.id,
    start: domain.start,
    end: domain.end,
    amount: domain.amount,
    cheapest: domain.cheapest,
    currency: domain.currency,
    date: domain.date,
    ivaAmount: domain.ivaAmount,
  );

  @override
  List<Powerbill> toDomainList(List<PowerbillEntity> entities) =>
      entities.map(toDomain).toList();

  @override
  List<PowerbillEntity> toEntityList(List<Powerbill> domains) =>
      domains.map(toEntity).toList();
}
