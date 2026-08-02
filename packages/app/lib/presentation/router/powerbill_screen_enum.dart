enum PowerbillScreenEnum {
  splash('/'),
  powerbillTabView('/powerbill'),
  dashboardTab('/powerbill/dashboard'),
  bestHoursTab('/powerbill/best_hours'),
  compareTab('/powerbill/compare'),
  settings('/settings'),
  dashboardDayTrend('/powerbill/dashboard/day_trend'),
  dashboardHistory('/powerbill/dashboard/history');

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
