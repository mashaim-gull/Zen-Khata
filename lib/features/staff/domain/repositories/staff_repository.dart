library;

import '../../../../core/error/failures.dart';
import '../entities/staff_member_entity.dart';
import '../entities/attendance_entity.dart';
import '../entities/salary_advance_entity.dart';
import '../entities/salary_run_entity.dart';

abstract class StaffRepository {
  Future<List<StaffMemberEntity>> getStaff(String businessId);
  Future<Failure?> addStaffMember(StaffMemberEntity member);
  Future<List<AttendanceEntity>> getStaffAttendance(String staffId);
  Future<Failure?> recordAttendance({
    required String staffId,
    required DateTime date,
    required String status,
    String? note,
  });
  Future<List<SalaryAdvanceEntity>> getSalaryAdvances(String staffId);
  Future<Failure?> addSalaryAdvance({
    required String staffId,
    required double amount,
    required DateTime date,
  });
  Future<List<SalaryRunEntity>> getSalaryRuns(String staffId);
  Future<Failure?> runSalary({
    required String staffId,
    required double netSalary,
    required int month,
    required int year,
  });
}
