import 'package:intl/intl.dart';

String formatPercent(num value) => '${value.round()}%';
String formatUv(num value) => value.toStringAsFixed(1);
String formatClock(DateTime value) => DateFormat('h a').format(value);
String formatWeekday(DateTime value) => DateFormat('EEE').format(value);
String formatFullDay(DateTime value) => DateFormat('EEEE, MMM d').format(value);

String formatUpdatedAt(DateTime fetchedAt) {
  final diff = DateTime.now().difference(fetchedAt);
  if (diff.inMinutes <= 0) {
    return 'Updated just now';
  }
  if (diff.inMinutes < 60) {
    return 'Updated ${diff.inMinutes}m ago';
  }
  if (diff.inHours < 24) {
    return 'Updated ${diff.inHours}h ago';
  }
  return 'Updated ${DateFormat('MMM d, h:mm a').format(fetchedAt)}';
}
