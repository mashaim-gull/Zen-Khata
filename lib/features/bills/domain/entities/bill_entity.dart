library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_entity.freezed.dart';

@freezed
class BillEntity with _$BillEntity {
  const factory BillEntity({
    required String id,
    required String businessId,
    required DateTime createdAt,
    required String billNumber,
    required String partyId,
    required String status, // 'unpaid' | 'partial' | 'paid'
    required DateTime dueDate,
    String? notes,
    required double amount,
    required double amountPaid,
    required bool isDeleted,
  }) = _BillEntity;
}
