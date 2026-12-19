/// Small date helpers so we do not need the `intl` package.
class DateHelpers {
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// Example: 14 Mar 2026
  static String format(DateTime date) =>
      '${date.day} ${_months[date.month - 1]} ${date.year}';

  static String month(DateTime date) => _months[date.month - 1];

  /// Whole days from today to [date]. Negative means the date has passed.
  static int daysFromToday(DateTime date) {
    final now = DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    final target = DateTime.utc(date.year, date.month, date.day);
    return target.difference(today).inDays;
  }

  /// Friendly text such as "Today", "Tomorrow" or "In 3 days".
  static String relative(DateTime date) {
    final days = daysFromToday(date);
    if (days < -1) return '${-days} days overdue';
    if (days == -1) return '1 day overdue';
    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    return 'In $days days';
  }
}
