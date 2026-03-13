extension DateTimeExtension on DateTime {
  int get lastDayOfMonth => DateTime(year, month + 1, 0).day;

  DateTime get lastDateOfMonth => DateTime(year, month + 1, 0);

  String get timestamp => DateTime.utc(year, month, day, hour, minute, second, millisecond, microsecond).toIso8601String();

  DateTime get asUtc => DateTime.utc(year, month, day, hour, minute, second, millisecond, microsecond);

  DateTime get dateOnly => DateTime(year, month, day);
}
