library;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/failures.dart';
import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/entities/bill_item_entity.dart';
import 'bills_repository_provider.dart';
import 'bills_list_provider.dart';

part 'bills_action_provider.g.dart';

@Riverpod(keepAlive: true)
class BillsAction extends _$BillsAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> createBill({
    required String billNumber,
    required String partyId,
    required DateTime dueDate,
    String? notes,
    required double amount,
    required double amountPaid,
    required List<Map<String, dynamic>> itemsList, // contains description, quantity, unitPrice
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final billId = const Uuid().v4();
    final status = amountPaid == amount
        ? 'paid'
        : (amountPaid > 0 ? 'partial' : 'unpaid');

    final bill = BillEntity(
      id: billId,
      businessId: businessId,
      createdAt: DateTime.now(),
      billNumber: billNumber,
      partyId: partyId,
      status: status,
      dueDate: dueDate,
      notes: notes,
      amount: amount,
      amountPaid: amountPaid,
      isDeleted: false,
    );

    final items = itemsList.map((i) {
      return BillItemEntity(
        id: const Uuid().v4(),
        billId: billId,
        quantity: (i['quantity'] as num).toDouble(),
        description: i['description'] as String,
        unitPrice: (i['unitPrice'] as num).toDouble(),
      );
    }).toList();

    final repo = ref.read(billsRepositoryProvider);
    final failure = await repo.createBill(bill, items);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(billsListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updatePayment({
    required String billId,
    required double newAmountPaid,
    required double totalAmount,
  }) async {
    state = const AsyncLoading();

    final status = newAmountPaid == totalAmount
        ? 'paid'
        : (newAmountPaid > 0 ? 'partial' : 'unpaid');

    final repo = ref.read(billsRepositoryProvider);
    final failure = await repo.updateBillPaymentStatus(billId, status, newAmountPaid);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(billsListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updateBill({
    required BillEntity existingBill,
    required String billNumber,
    required String partyId,
    required DateTime dueDate,
    String? notes,
    required double amount,
    required double amountPaid,
    required List<Map<String, dynamic>> itemsList,
  }) async {
    state = const AsyncLoading();

    final status = amountPaid == amount
        ? 'paid'
        : (amountPaid > 0 ? 'partial' : 'unpaid');

    final updatedBill = existingBill.copyWith(
      billNumber: billNumber,
      partyId: partyId,
      status: status,
      dueDate: dueDate,
      notes: notes,
      amount: amount,
      amountPaid: amountPaid,
    );

    final items = itemsList.map((i) {
      return BillItemEntity(
        id: i['id'] as String? ?? const Uuid().v4(),
        billId: existingBill.id,
        quantity: (i['quantity'] as num).toDouble(),
        description: i['description'] as String,
        unitPrice: (i['unitPrice'] as num).toDouble(),
      );
    }).toList();

    final repo = ref.read(billsRepositoryProvider);
    final failure = await repo.updateBill(updatedBill, items);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(billsListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> softDeleteBill(String billId) async {
    state = const AsyncLoading();

    final repo = ref.read(billsRepositoryProvider);
    final failure = await repo.softDeleteBill(billId);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(billsListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
