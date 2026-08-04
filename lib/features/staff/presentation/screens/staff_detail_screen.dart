library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/staff_member_entity.dart';
import '../providers/staff_details_provider.dart';
import '../widgets/add_advance_bottom_sheet.dart';
import '../widgets/salary_run_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';

class StaffDetailScreen extends ConsumerWidget {
  const StaffDetailScreen({super.key, required this.staffId});

  final String staffId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final memberAsync = ref.watch(staffMemberDetailsProvider(staffId));
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return memberAsync.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(body: Center(child: Text('Error: $err'))),
      data: (member) {
        if (member == null) {
          return const Scaffold(body: Center(child: Text('Staff member not found')));
        }

        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: AppBar(
              title: Text(member.name),
              bottom: const TabBar(
                tabs: [
                  Tab(text: 'Attendance'),
                  Tab(text: 'Advances'),
                  Tab(text: 'Salary Runs'),
                ],
              ),
            ),
            body: Column(
              children: [
                // Quick Info Header Banner
                Container(
                  padding: const EdgeInsets.all(16),
                  color: isDark ? AppColors.darkCard : AppColors.grey100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Phone: ${member.phone}',
                            style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey500),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Joined: ${DateFormat('dd MMM yyyy').format(member.joiningDate)}',
                            style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey400),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Base Salary',
                            style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Rs. ${NumberFormat('#,##,##0').format(member.salary)} / mo',
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Tab views
                Expanded(
                  child: TabBarView(
                    children: [
                      _AttendanceTab(staffId: staffId),
                      _AdvancesTab(staffId: staffId),
                      _SalaryRunsTab(member: member),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AttendanceTab extends ConsumerWidget {
  const _AttendanceTab({required this.staffId});
  final String staffId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(staffAttendanceLogProvider(staffId));
    final fmt = DateFormat('dd MMM yyyy');

    return logsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (logs) {
        if (logs.isEmpty) {
          return Center(
            child: Text(
              'No attendance logs recorded.',
              style: GoogleFonts.inter(color: AppColors.grey400),
            ),
          );
        }

        // Stats calculations
        final presentCount = logs.where((l) => l.status == 'present').length;
        final halfDayCount = logs.where((l) => l.status == 'half_day').length;
        final holidayCount = logs.where((l) => l.status == 'paid_holiday').length;
        final absentCount = logs.where((l) => l.status == 'absent').length;

        return Column(
          children: [
            // Attendance Summary chips
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _MiniChip(label: 'Present: $presentCount', color: AppColors.incomeDark),
                    const SizedBox(width: 8),
                    _MiniChip(label: 'Half-Day: $halfDayCount', color: AppColors.warningDark),
                    const SizedBox(width: 8),
                    _MiniChip(label: 'Paid Holiday: $holidayCount', color: Colors.blueAccent),
                    const SizedBox(width: 8),
                    _MiniChip(label: 'Absent: $absentCount', color: AppColors.expenseDark),
                  ],
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: logs.length,
                itemBuilder: (context, i) {
                  final log = logs[i];

                  Color pillColor;
                  String pillLabel;
                  switch (log.status) {
                    case 'present':
                      pillColor = AppColors.incomeDark;
                      pillLabel = 'Present';
                      break;
                    case 'half_day':
                      pillColor = AppColors.warningDark;
                      pillLabel = 'Half Day';
                      break;
                    case 'paid_holiday':
                      pillColor = Colors.blueAccent;
                      pillLabel = 'Paid Holiday';
                      break;
                    default:
                      pillColor = AppColors.expenseDark;
                      pillLabel = 'Absent';
                  }

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(fmt.format(log.date), style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                    subtitle: log.note != null ? Text(log.note!, style: GoogleFonts.inter(fontSize: 12)) : null,
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: pillColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        pillLabel,
                        style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.bold, color: pillColor),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AdvancesTab extends ConsumerWidget {
  const _AdvancesTab({required this.staffId});
  final String staffId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final advancesAsync = ref.watch(staffSalaryAdvancesProvider(staffId));
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    return Scaffold(
      body: advancesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (list) {
          if (list.isEmpty) {
            return Center(
              child: Text(
                'No advances recorded.',
                style: GoogleFonts.inter(color: AppColors.grey400),
              ),
            );
          }

          final totalPaid = list.fold(0.0, (sum, adv) => sum + adv.amount);

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                color: AppColors.warning.withValues(alpha: 0.08),
                child: Text(
                  'Total Outstanding Advances: Rs. ${fmt.format(totalPaid)}',
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.warningDark),
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: list.length,
                  itemBuilder: (context, i) {
                    final adv = list[i];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(dateFmt.format(adv.advanceDate), style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                      subtitle: Text('Recorded: ${dateFmt.format(adv.createdAt)}', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                      trailing: Text(
                        'Rs. ${fmt.format(adv.amount)}',
                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.expenseDark),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (context) => AddAdvanceBottomSheet(staffId: staffId),
          );
        },
        icon: const Icon(Icons.payment_rounded),
        label: const Text('Record Advance'),
      ),
    );
  }
}

class _SalaryRunsTab extends ConsumerWidget {
  const _SalaryRunsTab({required this.member});
  final StaffMemberEntity member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final runsAsync = ref.watch(staffSalaryRunsProvider(member.id));
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    final monthNames = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    return Scaffold(
      body: runsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (list) {
          if (list.isEmpty) {
            return Center(
              child: Text(
                'No salary runs processed.',
                style: GoogleFonts.inter(color: AppColors.grey400),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: list.length,
            itemBuilder: (context, i) {
              final run = list[i];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  '${monthNames[run.month - 1]} ${run.year}',
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                subtitle: Text('Processed: ${dateFmt.format(run.createdAt)}', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                trailing: Text(
                  'Rs. ${fmt.format(run.netSalary)}',
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.incomeDark),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (context) => SalaryRunBottomSheet(member: member),
          );
        },
        icon: const Icon(Icons.assessment_outlined),
        label: const Text('Process Salary'),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  const _MiniChip({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
