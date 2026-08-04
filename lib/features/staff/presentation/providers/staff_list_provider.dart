library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/staff_member_entity.dart';
import 'staff_repository_provider.dart';

part 'staff_list_provider.g.dart';

@riverpod
class StaffList extends _$StaffList {
  @override
  Future<List<StaffMemberEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(staffRepositoryProvider);
    return repo.getStaff(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
