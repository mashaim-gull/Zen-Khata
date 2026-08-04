library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/staff_member_entity.dart';
import '../../domain/entities/attendance_entity.dart';
import '../../domain/entities/salary_advance_entity.dart';
import '../../domain/entities/salary_run_entity.dart';
import '../../domain/repositories/staff_repository.dart';
import '../datasources/staff_remote_datasource.dart';
import '../models/staff_member_model.dart';

class StaffRepositoryImpl implements StaffRepository {
  const StaffRepositoryImpl(this._dataSource);
  final StaffRemoteDataSource _dataSource;

  @override
  Future<List<StaffMemberEntity>> getStaff(String businessId) async {
    try {
      final models = await _dataSource.getStaff(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addStaffMember(StaffMemberEntity member) async {
    try {
      final model = StaffMemberModel(
        id: member.id,
        businessId: member.businessId,
        createdAt: member.createdAt,
        name: member.name,
        phone: member.phone,
        salary: member.salary,
        joiningDate: member.joiningDate,
        isActive: member.isActive,
      );
      await _dataSource.addStaffMember(model);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<AttendanceEntity>> getStaffAttendance(String staffId) async {
    try {
      final models = await _dataSource.getStaffAttendance(staffId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> recordAttendance({
    required String staffId,
    required DateTime date,
    required String status,
    String? note,
  }) async {
    try {
      await _dataSource.recordAttendance(
        staffId: staffId,
        date: date,
        status: status,
        note: note,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<SalaryAdvanceEntity>> getSalaryAdvances(String staffId) async {
    try {
      final models = await _dataSource.getSalaryAdvances(staffId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addSalaryAdvance({
    required String staffId,
    required double amount,
    required DateTime date,
  }) async {
    try {
      await _dataSource.addSalaryAdvance(
        staffId: staffId,
        amount: amount,
        date: date,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<SalaryRunEntity>> getSalaryRuns(String staffId) async {
    try {
      final models = await _dataSource.getSalaryRuns(staffId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> runSalary({
    required String staffId,
    required double netSalary,
    required int month,
    required int year,
  }) async {
    try {
      await _dataSource.runSalary(
        staffId: staffId,
        netSalary: netSalary,
        month: month,
        year: year,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }
}
