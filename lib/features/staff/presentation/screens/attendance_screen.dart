library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../providers/staff_list_provider.dart';
import '../providers/staff_action_provider.dart';
import '../providers/staff_details_provider.dart';
import '../../../../core/theme/app_colors.dart';

class AttendanceScreen extends ConsumerStatefulWidget {
  const AttendanceScreen({super.key});

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  DateTime _selectedDate = DateTime.now();
  final Map<String, String> _statuses = {}; // staffId -> status
  final Map<String, String> _notes = {}; // staffId -> note
  bool _isSubmitting = false;

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _statuses.clear();
        _notes.clear();
      });
    }
  }

  Future<void> _submit() async {
    setState(() => _isSubmitting = true);

    // Save attendance for each updated staff member
    for (final entry in _statuses.entries) {
      final staffId = entry.key;
      final status = entry.value;
      final note = _notes[staffId];

      await ref.read(staffActionProvider.notifier).recordAttendance(
            staffId: staffId,
            date: _selectedDate,
            status: status,
            note: note?.trim().isEmpty == true ? null : note,
          );
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Attendance recorded successfully!'),
        backgroundColor: AppColors.incomeDark,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateFmt = DateFormat('EEEE, dd MMMM yyyy');
    final staffAsync = ref.watch(staffListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Attendance'),
      ),
      body: staffAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (staffMembers) {
          if (staffMembers.isEmpty) {
            return Center(
              child: Text(
                'Please add staff members first.',
                style: GoogleFonts.inter(color: AppColors.grey500),
              ),
            );
          }

          return Column(
            children: [
              // Date Selector Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.grey50,
                  border: Border(
                    bottom: BorderSide(
                      color: isDark ? AppColors.darkDivider : AppColors.grey200,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        dateFmt.format(_selectedDate),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _selectDate,
                      icon: const Icon(Icons.calendar_today_outlined, size: 16),
                      label: const Text('Change Date'),
                    ),
                  ],
                ),
              ),

              // Staff Attendance Register List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: staffMembers.length,
                  itemBuilder: (context, index) {
                    final member = staffMembers[index];

                    // Read current day status from staff details if loaded,
                    // or fallback to whatever status is stored in local map.
                    return Consumer(
                      builder: (context, ref, _) {
                        final logsAsync = ref.watch(staffAttendanceLogProvider(member.id));
                        
                        return logsAsync.maybeWhen(
                          data: (logs) {
                            final dateStr = _selectedDate.toIso8601String().split('T').first;
                            final dayLog = logs.where((l) => l.date.toIso8601String().split('T').first == dateStr);
                            
                            final initialStatus = dayLog.isNotEmpty ? dayLog.first.status : 'present';
                            final currentStatus = _statuses[member.id] ?? initialStatus;
                            
                            // Initialize local state map
                            if (!_statuses.containsKey(member.id)) {
                              _statuses[member.id] = initialStatus;
                              if (dayLog.isNotEmpty && dayLog.first.note != null) {
                                _notes[member.id] = dayLog.first.note!;
                              }
                            }

                            return _AttendanceRow(
                              name: member.name,
                              status: currentStatus,
                              noteCtrl: TextEditingController(text: _notes[member.id]),
                              onStatusChanged: (newStatus) {
                                setState(() {
                                  _statuses[member.id] = newStatus;
                                });
                              },
                              onNoteChanged: (newNote) {
                                _notes[member.id] = newNote;
                              },
                            );
                          },
                          orElse: () => _AttendanceRow(
                            name: member.name,
                            status: _statuses[member.id] ?? 'present',
                            noteCtrl: TextEditingController(),
                            onStatusChanged: (newStatus) {
                              setState(() {
                                _statuses[member.id] = newStatus;
                              });
                            },
                            onNoteChanged: (newNote) {
                              _notes[member.id] = newNote;
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // Save Button Strip
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : Colors.white,
                  border: Border(
                    top: BorderSide(
                      color: isDark ? AppColors.darkDivider : AppColors.grey200,
                    ),
                  ),
                ),
                child: FilledButton(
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
                      : const Text('Save Attendance'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AttendanceRow extends StatelessWidget {
  const _AttendanceRow({
    required this.name,
    required this.status,
    required this.noteCtrl,
    required this.onStatusChanged,
    required this.onNoteChanged,
  });

  final String name;
  final String status;
  final TextEditingController noteCtrl;
  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String> onNoteChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.grey200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Status Toggles SegmentedButton
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'present',
                    label: Text('P', style: TextStyle(fontSize: 11)),
                  ),
                  ButtonSegment(
                    value: 'half_day',
                    label: Text('HD', style: TextStyle(fontSize: 11)),
                  ),
                  ButtonSegment(
                    value: 'paid_holiday',
                    label: Text('PH', style: TextStyle(fontSize: 11)),
                  ),
                  ButtonSegment(
                    value: 'absent',
                    label: Text('A', style: TextStyle(fontSize: 11)),
                  ),
                ],
                selected: {status},
                onSelectionChanged: (set) => onStatusChanged(set.first),
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                showSelectedIcon: false,
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Remarks Note input
          TextFormField(
            controller: noteCtrl,
            decoration: const InputDecoration(
              hintText: 'Add remarks / note (optional)',
              isDense: true,
              prefixIcon: Icon(Icons.comment_outlined, size: 14),
              contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            ),
            style: GoogleFonts.inter(fontSize: 12),
            onChanged: onNoteChanged,
          ),
        ],
      ),
    );
  }
}
