library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';
import '../models/staff_member_model.dart';
import '../models/attendance_model.dart';
import '../models/salary_advance_model.dart';
import '../models/salary_run_model.dart';

class StaffRemoteDataSource {
  const StaffRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<List<StaffMemberModel>> getStaff(String businessId) async {
    try {
      final res = await _client
          .from('staff_members')
          .select()
          .eq('business_id', businessId)
          .order('name', ascending: true);
      return (res as List).map((e) => StaffMemberModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addStaffMember(StaffMemberModel member) async {
    try {
      await _client.from('staff_members').insert({
        'id': member.id,
        'business_id': member.businessId,
        'name': member.name,
        'phone': member.phone,
        'salary': member.salary,
        'joining_date': member.joiningDate.toIso8601String().split('T').first,
        'is_active': member.isActive,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<AttendanceModel>> getStaffAttendance(String staffId) async {
    try {
      final res = await _client
          .from('attendance')
          .select()
          .eq('staff_id', staffId)
          .order('date', ascending: false);
      return (res as List).map((e) => AttendanceModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> recordAttendance({
    required String staffId,
    required DateTime date,
    required String status,
    String? note,
  }) async {
    try {
      final dateStr = date.toIso8601String().split('T').first;
      
      // Perform upsert since staff attendance is unique per staff per date.
      // We look up if there is an existing record for the date and staff_id, and update it.
      // PostgREST upsert requires a unique constraint. If there's no constraint,
      // we can do a select then insert/update.
      final existing = await _client
          .from('attendance')
          .select('id')
          .eq('staff_id', staffId)
          .eq('date', dateStr)
          .maybeSingle();

      if (existing != null) {
        await _client.from('attendance').update({
          'status': status,
          'note': note,
        }).eq('id', existing['id']);
      } else {
        await _client.from('attendance').insert({
          'staff_id': staffId,
          'date': dateStr,
          'status': status,
          'note': note,
        });
      }
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<SalaryAdvanceModel>> getSalaryAdvances(String staffId) async {
    try {
      final res = await _client
          .from('salary_advances')
          .select()
          .eq('staff_id', staffId)
          .order('advance_date', ascending: false);
      return (res as List).map((e) => SalaryAdvanceModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addSalaryAdvance({
    required String staffId,
    required double amount,
    required DateTime date,
  }) async {
    try {
      await _client.from('salary_advances').insert({
        'staff_id': staffId,
        'amount': amount,
        'advance_date': date.toIso8601String().split('T').first,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<SalaryRunModel>> getSalaryRuns(String staffId) async {
    try {
      final res = await _client
          .from('salary_runs')
          .select()
          .eq('staff_id', staffId)
          .order('created_at', ascending: false);
      return (res as List).map((e) => SalaryRunModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> runSalary({
    required String staffId,
    required double netSalary,
    required int month,
    required int year,
  }) async {
    try {
      await _client.from('salary_runs').insert({
        'staff_id': staffId,
        'net_salary': netSalary,
        'month': month,
        'year': year,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
