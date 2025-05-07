enum EndpointsEnum {
  fetchPowerbills('/api/powerbills'),
  gdpr('/public/gdpr/gdpr.html');

  const EndpointsEnum(this.path);

  final String path;
}
