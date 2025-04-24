enum EndpointsEnum {
  fetchPowerbills('/api/powerbills');

  const EndpointsEnum(this.path);

  final String path;
}
