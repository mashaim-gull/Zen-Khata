import 'package:flutter_test/flutter_test.dart';

double calculateSuggestedSalary({
  required double baseSalary,
  required double presentDays,
  required double halfDays,
  required double paidHolidays,
  required double absentDays,
  required double advancesAmount,
  required int month,
  required int year,
}) {
  final totalLoggedDays = presentDays + halfDays + paidHolidays + absentDays;
  final daysInMonth = DateTime(year, month + 1, 0).day;
  final double divisor = totalLoggedDays > 0 ? totalLoggedDays : daysInMonth.toDouble();

  final double wageDays = presentDays + paidHolidays + (0.5 * halfDays);
  
  double suggestedBase = baseSalary;
  if (totalLoggedDays > 0) {
    suggestedBase = baseSalary * (wageDays / divisor);
  }

  final double finalSuggested = (suggestedBase - advancesAmount).clamp(0, double.infinity);
  return finalSuggested;
}

void main() {
  group('Payroll Suggested Salary Calculation Unit Tests', () {
    test('Calculates correctly with present, paid_holiday and half_day', () {
      // Setup:
      // Base Salary = 30,000
      // 20 present days, 2 paid holidays, 2 half days, 6 absent days = 30 total logged days.
      // Advances = 2,000
      // wageDays = 20 (present) + 2 (paid holidays) + 0.5 * 2 (half days) = 23 days.
      // Expected base = 30,000 * (23 / 30) = 23,000.
      // Expected suggested net = 23,000 - 2,000 (advances) = 21,000.
      final suggested = calculateSuggestedSalary(
        baseSalary: 30000,
        presentDays: 20,
        halfDays: 2,
        paidHolidays: 2,
        absentDays: 6,
        advancesAmount: 2000,
        month: 8, // September (0-indexed month check, or standard month 8 = August)
        year: 2026,
      );

      expect(suggested, equals(21000.0));
    });

    test('Zero logged days defaults to calendar days divisor and returns full salary', () {
      final suggested = calculateSuggestedSalary(
        baseSalary: 25000,
        presentDays: 0,
        halfDays: 0,
        paidHolidays: 0,
        absentDays: 0,
        advancesAmount: 0,
        month: 8,
        year: 2026,
      );

      expect(suggested, equals(25000.0));
    });

    test('Advances exceeding pro-rated wage clamp suggested to zero', () {
      final suggested = calculateSuggestedSalary(
        baseSalary: 10000,
        presentDays: 10,
        halfDays: 0,
        paidHolidays: 0,
        absentDays: 20, // 10 present out of 30 logged -> pro-rated wage = 3,333.33
        advancesAmount: 5000, // exceeds 3,333.33
        month: 8,
        year: 2026,
      );

      expect(suggested, equals(0.0));
    });
  });
}
