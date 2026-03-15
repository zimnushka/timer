extension DateTimeExtension on Duration {
  String twoSymbols(int value) {
    return ('$value').padLeft(2, '0');
  }

  String toFormattingText() {
    final days = inDays;
    final hours = (this - Duration(days: days)).inHours;
    final minutes = (this - Duration(days: days, hours: hours)).inMinutes;
    final seconds = (this - Duration(days: days, hours: hours, minutes: minutes)).inSeconds;

    if (inDays > 0) {
      return '$days:${twoSymbols(hours)}:${twoSymbols(minutes)}:${twoSymbols(seconds)}';
    } else if (inHours > 0) {
      return '${twoSymbols(hours)}:${twoSymbols(minutes)}:${twoSymbols(seconds)}';
    } else {
      return '${twoSymbols(minutes)}:${twoSymbols(seconds)}';
    }
  }
}
