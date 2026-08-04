library;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/failures.dart';
import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/staff_member_entity.dart';
import 'staff_repository_provider.dart';
import 'staff_list_provider.dart';
import 'staff_details_provider.dart';

part 'staff_action_provider.g.dart';

@Riverpod(keepAlive: true)
class StaffAction extends _$StaffAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> addStaffMember({
    required String name,
    required String phone,
    required double salary,
    required DateTime joiningDate,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final id = const Uuid().v4();
    final member = StaffMemberEntity(
      id: id,
      businessId: businessId,
      createdAt: DateTime.now(),
      name: name,
      phone: phone,
      salary: salary,
      joiningDate: joiningDate,
      isActive: true,
    );

    final repo = ref.read(staffRepositoryProvider);
    final failure = await repo.addStaffMember(member);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(staffListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> recordAttendance({
    required String staffId,
    required DateTime date,
    required String status,
    String? note,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(staffRepositoryProvider);
    final failure = await repo.recordAttendance(
      staffId: staffId,
      date: date,
      status: status,
      note: note,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(staffAttendanceLogProvider(staffId).notifier).refresh();
    ref.read(staffListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> addSalaryAdvance({
    required String staffId,
    required double amount,
    required DateTime date,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(staffRepositoryProvider);
    final failure = await repo.addSalaryAdvance(
      staffId: staffId,
      amount: amount,
      date: date,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(staffSalaryAdvancesProvider(staffId).notifier).refresh();
    ref.read(staffListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> runSalary({
    required String staffId,
    required double netSalary,
    required int month,
    required int year,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(staffRepositoryProvider);
    final failure = await repo.runSalary(
      staffId: staffId,
      netSalary: netSalary,
      month: month,
      year: year,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(staffSalaryRunsProvider(staffId).notifier).refresh();
    ref.read(staffListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
