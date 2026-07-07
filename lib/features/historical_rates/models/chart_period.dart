/// Supported time ranges for the historical exchange rate chart.
enum ChartPeriod {
  sevenDays(days: 7, label: '7D'),
  thirtyDays(days: 30, label: '30D'),
  ninetyDays(days: 90, label: '90D'),
  oneYear(days: 365, label: '1Y');

  const ChartPeriod({required this.days, required this.label});

  final int days;
  final String label;

  static const List<ChartPeriod> valuesOrdered = [
    ChartPeriod.sevenDays,
    ChartPeriod.thirtyDays,
    ChartPeriod.ninetyDays,
    ChartPeriod.oneYear,
  ];
}
