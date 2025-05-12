enum PowerbillScreenEnum {
  splash('/'),
  dashboard('/dashboard'),
  settings('/dashboard/settings'),
  dayTrend('/dashboard/day_trend');

  const PowerbillScreenEnum(this.path);
  final String path;

  String get initSlash => '/$path';

  String getSegments(int number) {
    final parts = path.split('/');
    if (number <= parts.length) {
      return parts.getRange(parts.length - number, parts.length).join('/');
    }
    return '';
  }
}
