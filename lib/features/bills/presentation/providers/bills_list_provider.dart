library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/entities/bill_item_entity.dart';
import 'bills_repository_provider.dart';

part 'bills_list_provider.g.dart';

@riverpod
class BillsList extends _$BillsList {
  @override
  Future<List<BillEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(billsRepositoryProvider);
    return repo.getBills(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

@riverpod
Future<List<BillItemEntity>> billItems(Ref ref, String billId) async {
  final repo = ref.watch(billsRepositoryProvider);
  return repo.getBillItems(billId);
}

@riverpod
Future<BillEntity?> billDetails(Ref ref, String billId) async {
  final list = await ref.watch(billsListProvider.future);
  return list.firstWhere((b) => b.id == billId);
}
