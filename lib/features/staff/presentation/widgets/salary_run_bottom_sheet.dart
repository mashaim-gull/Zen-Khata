library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/staff_member_entity.dart';
import '../providers/staff_action_provider.dart';
import '../providers/staff_details_provider.dart';
import '../../../../core/theme/app_colors.dart';

class SalaryRunBottomSheet extends ConsumerStatefulWidget {
  const SalaryRunBottomSheet({
    super.key,
    required this.member,
  });

  final StaffMemberEntity member;

  @override
  ConsumerState<SalaryRunBottomSheet> createState() => _SalaryRunBottomSheetState();
}

class _SalaryRunBottomSheetState extends ConsumerState<SalaryRunBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _netSalaryCtrl = TextEditingController();

  late int _selectedMonth;
  late int _selectedYear;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = now.month;
    _selectedYear = now.year;
    _calculateAndSetSuggestedSalary();
  }

  @override
  void dispose() {
    _netSalaryCtrl.dispose();
    super.dispose();
  }

  // Attendance + Advance suggested payroll calculation
  Future<void> _calculateAndSetSuggestedSalary() async {
    // 1. Get attendance logs for month
    final attendanceLogs = await ref.read(staffAttendanceLogProvider(widget.member.id).future);
    
    // 2. Get advances logs
    final advances = await ref.read(staffSalaryAdvancesProvider(widget.member.id).future);

    // 3. Filter for selected month & year
    final monthAttendance = attendanceLogs.where((a) {
      return a.date.month == _selectedMonth && a.date.year == _selectedYear;
    });

    final monthAdvances = advances.where((adv) {
      return adv.advanceDate.month == _selectedMonth && adv.advanceDate.year == _selectedYear;
    });

    // Pro-rate salary calculation
    double presentDaysCount = 0;
    double halfDaysCount = 0;
    double paidHolidaysCount = 0;
    double absentDaysCount = 0;

    for (final a in monthAttendance) {
      switch (a.status) {
        case 'present':
          presentDaysCount++;
          break;
        case 'half_day':
          halfDaysCount++;
          break;
        case 'paid_holiday':
          paidHolidaysCount++;
          break;
        case 'absent':
          absentDaysCount++;
          break;
      }
    }

    final totalLoggedDays = presentDaysCount + halfDaysCount + paidHolidaysCount + absentDaysCount;
    
    // Total calendar days in selected month
    final daysInMonth = DateTime(_selectedYear, _selectedMonth + 1, 0).day;
    final double divisor = totalLoggedDays > 0 ? totalLoggedDays : daysInMonth.toDouble();

    // Suggested base = base_salary * (Present + PaidHolidays + 0.5 * Half) / divisor
    final double wageDays = presentDaysCount + paidHolidaysCount + (0.5 * halfDaysCount);
    
    double suggestedBase = widget.member.salary;
    if (totalLoggedDays > 0) {
      suggestedBase = widget.member.salary * (wageDays / divisor);
    }

    final double totalAdvancesAmount = monthAdvances.fold(0.0, (sum, adv) => sum + adv.amount);

    final double finalSuggested = (suggestedBase - totalAdvancesAmount).clamp(0, double.infinity);

    setState(() {
      _netSalaryCtrl.text = finalSuggested.toStringAsFixed(0);
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final netSalary = double.tryParse(_netSalaryCtrl.text.trim()) ?? 0;

    final failure = await ref.read(staffActionProvider.notifier).runSalary(
          staffId: widget.member.id,
          netSalary: netSalary,
          month: _selectedMonth,
          year: _selectedYear,
        );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message), backgroundColor: AppColors.expense),
      );
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final months = List.generate(12, (i) => i + 1);
    final years = [DateTime.now().year - 1, DateTime.now().year, DateTime.now().year + 1];

    final monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: AppColors.grey200,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                'Run Monthly Payroll',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),

              // Period Select Row
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _selectedMonth,
                      decoration: const InputDecoration(labelText: 'Salary Month'),
                      items: months.map((m) {
                        return DropdownMenuItem(
                          value: m,
                          child: Text(monthNames[m - 1]),
                        );
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => _selectedMonth = v);
                          _calculateAndSetSuggestedSalary();
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      initialValue: _selectedYear,
                      decoration: const InputDecoration(labelText: 'Salary Year'),
                      items: years.map((y) {
                        return DropdownMenuItem(
                          value: y,
                          child: Text(y.toString()),
                        );
                      }).toList(),
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => _selectedYear = v);
                          _calculateAndSetSuggestedSalary();
                        }
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Info note about calculations
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.grey50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isDark ? AppColors.darkDivider : AppColors.grey200,
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, color: Colors.blueAccent, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Zen Khata auto-calculates a suggested net salary based on present/half-days attendance minus any advances paid in this period.',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: AppColors.grey500,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Net Salary Output & Input Override
              TextFormField(
                controller: _netSalaryCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                decoration: const InputDecoration(
                  labelText: 'Net Salary to Pay *',
                  prefixText: 'Rs. ',
                  helperText: 'You can manually edit/override this amount.',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter salary amount';
                  final val = double.tryParse(v.trim());
                  if (val == null || val <= 0) return 'Invalid amount';
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Submit Button
              FilledButton(
                onPressed: _isSubmitting ? null : _submit,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Execute Salary Run'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
