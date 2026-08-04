/// number_utils.dart
///
/// Currency and number formatting helpers for Zen Khata.

library;

import 'package:intl/intl.dart';

abstract final class ZenNumberUtils {
  // ─── Currency ─────────────────────────────────────────────────────────────

  /// Formats [amount] as Pakistani Rupees with thousands separator.
  /// e.g. 1234567.5 → "Rs. 12,34,567.50"
  static String pkrFormat(double amount) {
    // Pakistan uses South Asian numbering (lakh/crore grouping).
    // NumberFormat with 'en_IN' locale gives correct comma placement.
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: 'Rs. ',
      decimalDigits: 2,
    );
    return formatter.format(amount);
  }

  /// Short compact form for large numbers shown on summary cards.
  /// e.g. 1234567 → "1.23M" or "12.3L"
  static String compact(double amount) {
    if (amount.abs() >= 10000000) {
      return '${(amount / 10000000).toStringAsFixed(2)}Cr';
    } else if (amount.abs() >= 100000) {
      return '${(amount / 100000).toStringAsFixed(2)}L';
    } else if (amount.abs() >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toStringAsFixed(0);
  }

  /// Formats [amount] with thousands separator, no currency symbol.
  /// e.g. 1234567.5 → "12,34,567.50"
  static String withCommas(double amount, {int decimals = 2}) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '',
      decimalDigits: decimals,
    );
    return formatter.format(amount).trim();
  }

  /// Parses a formatted string (with commas) back to a [double].
  /// Returns 0.0 if parsing fails.
  static double parse(String value) {
    final cleaned = value.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  // ─── Percentage ───────────────────────────────────────────────────────────

  /// e.g. 0.1234 → "12.34%"
  static String percent(double fraction, {int decimals = 1}) {
    return '${(fraction * 100).toStringAsFixed(decimals)}%';
  }

  // ─── Balance sign helper ──────────────────────────────────────────────────

  /// Prefixes a formatted amount with "+" or "−" based on sign.
  static String signed(double amount, {String symbol = 'Rs. '}) {
    final prefix = amount >= 0 ? '+' : '−';
    return '$prefix$symbol${withCommas(amount.abs())}';
  }
}
