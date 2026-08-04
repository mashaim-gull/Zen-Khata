/// date_utils.dart
///
/// Application-level date/time formatting helpers.
/// All formats use the [intl] package so they locale-aware.

library;

import 'package:intl/intl.dart';

abstract final class ZenDateUtils {
  // ─── Display formats ──────────────────────────────────────────────────────

  /// e.g. "03 Aug 2026"
  static String fullDate(DateTime date) =>
      DateFormat('dd MMM yyyy').format(date);

  /// e.g. "Aug 2026"
  static String monthYear(DateTime date) =>
      DateFormat('MMM yyyy').format(date);

  /// e.g. "03 Aug"
  static String shortDate(DateTime date) =>
      DateFormat('dd MMM').format(date);

  /// e.g. "03/08/2026"
  static String numericDate(DateTime date) =>
      DateFormat('dd/MM/yyyy').format(date);

  /// e.g. "2:35 PM"
  static String time(DateTime date) => DateFormat('h:mm a').format(date);

  /// e.g. "03 Aug 2026, 2:35 PM"
  static String fullDateTime(DateTime date) =>
      DateFormat('dd MMM yyyy, h:mm a').format(date);

  // ─── Relative labels ─────────────────────────────────────────────────────

  /// Returns "Today", "Yesterday", or the full date.
  static String relativeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);
    if (d == today) return 'Today';
    if (d == today.subtract(const Duration(days: 1))) return 'Yesterday';
    return fullDate(date);
  }

  // ─── Range helpers ────────────────────────────────────────────────────────

  /// Start of the given day (midnight 00:00:00.000).
  static DateTime startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// End of the given day (23:59:59.999).
  static DateTime endOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day, 23, 59, 59, 999);

  /// Start of the month containing [date].
  static DateTime startOfMonth(DateTime date) =>
      DateTime(date.year, date.month);

  /// End of the month containing [date].
  static DateTime endOfMonth(DateTime date) =>
      DateTime(date.year, date.month + 1, 0, 23, 59, 59, 999);

  /// List of month start/end pairs for the last [n] months (newest first).
  static List<({DateTime start, DateTime end, String label})> lastNMonths(
      int n) {
    final result =
        <({DateTime start, DateTime end, String label})>[];
    var cursor = DateTime.now();
    for (var i = 0; i < n; i++) {
      final start = startOfMonth(cursor);
      final end = endOfMonth(cursor);
      result.add((start: start, end: end, label: monthYear(start)));
      cursor = DateTime(cursor.year, cursor.month - 1);
    }
    return result;
  }
}
