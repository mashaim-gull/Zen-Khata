library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/staff_member_entity.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/salary_advance_entity.dart';
import '../../domain/entities/salary_run_entity.dart';
import 'staff_repository_provider.dart';
import 'staff_list_provider.dart';

part 'staff_details_provider.g.dart';

@riverpod
Future<StaffMemberEntity?> staffMemberDetails(Ref ref, String staffId) async {
  final list = await ref.watch(staffListProvider.future);
  return list.firstWhere((s) => s.id == staffId);
}

@riverpod
class StaffAttendanceLog extends _$StaffAttendanceLog {
  @override
  Future<List<AttendanceEntity>> build(String staffId) async {
    final repo = ref.watch(staffRepositoryProvider);
    return repo.getStaffAttendance(staffId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

@riverpod
class StaffSalaryAdvances extends _$StaffSalaryAdvances {
  @override
  Future<List<SalaryAdvanceEntity>> build(String staffId) async {
    final repo = ref.watch(staffRepositoryProvider);
    return repo.getSalaryAdvances(staffId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

@riverpod
class StaffSalaryRuns extends _$StaffSalaryRuns {
  @override
  Future<List<SalaryRunEntity>> build(String staffId) async {
    final repo = ref.watch(staffRepositoryProvider);
    return repo.getSalaryRuns(staffId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
