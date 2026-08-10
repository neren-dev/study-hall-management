class ChartPoint {
  final DateTime date;
  final int value;

  const ChartPoint({required this.date, required this.value});
}

enum TimeGrouping { day, month }

extension TimeGroupingX on TimeGrouping {
  String get getName => switch (this) {
    TimeGrouping.day => 'Days',
    TimeGrouping.month => 'Months',
  };

  String get averageTitle => switch (this) {
    TimeGrouping.day => 'Average / Day',
    TimeGrouping.month => 'Average / Month',
  };

  String get highestTitle => switch (this) {
    TimeGrouping.day => 'Highest Day',
    TimeGrouping.month => 'Highest Month',
  };

  String get lowestTitle => switch (this) {
    TimeGrouping.day => 'Lowest Day',
    TimeGrouping.month => 'Lowest Month',
  };
}
