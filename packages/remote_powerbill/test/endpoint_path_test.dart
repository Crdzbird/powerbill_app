import 'package:flutter_test/flutter_test.dart';
import 'package:remote_powerbill/remote_powerbill.dart';

void main() {
  test('the signed endpoints are the routes the server guards', () {
    expect(
      EndpointsEnum.values.where((endpoint) => endpoint.signed).toSet(),
      {
        EndpointsEnum.fetchPowerbills,
        EndpointsEnum.powerbillById,
        EndpointsEnum.sources,
        EndpointsEnum.sourceByCode,
        EndpointsEnum.currentPrice,
        EndpointsEnum.cheapestPrice,
        EndpointsEnum.priceStats,
        EndpointsEnum.priceCompare,
        EndpointsEnum.generation,
      },
    );
  });

  test('a placeholder segment matches any one segment', () {
    expect(EndpointsEnum.powerbillById.matches('/api/powerbills/42'), isTrue);
    expect(EndpointsEnum.sourceByCode.matches('/api/sources/pvpc'), isTrue);
    expect(EndpointsEnum.powerbillById.matches('/api/powerbills/'), isFalse);
    expect(EndpointsEnum.powerbillById.matches('/api/powerbills'), isFalse);
    expect(
      EndpointsEnum.powerbillById.matches('/api/powerbills/42/x'),
      isFalse,
    );
  });

  test('only guarded paths are signed', () {
    expect(EndpointPath.isSigned('/api/powerbills'), isTrue);
    expect(EndpointPath.isSigned('/api/powerbills/7'), isTrue);
    expect(EndpointPath.isSigned('/api/prices/current'), isTrue);
    expect(EndpointPath.isSigned('/api/attest/challenge'), isFalse);
    expect(EndpointPath.isSigned('/api/attest/verify'), isFalse);
    expect(EndpointPath.isSigned('/api/legal/terms'), isFalse);
    expect(EndpointPath.isSigned('/api/refresh'), isFalse);
    expect(EndpointPath.isSigned('/health'), isFalse);
  });
}
