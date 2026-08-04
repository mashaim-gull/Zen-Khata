library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_entity.freezed.dart';

@freezed
class TransactionEntity with _$TransactionEntity {
  const factory TransactionEntity({
    required String id,
    required String businessId,
    required String partyId,
    required String type, // 'debit' or 'credit'
    required double amount,
    String? description,
    String? imagePath,
    required String source,
    String? category,
    required DateTime entryDate,
    required DateTime createdAt,
    required bool isDeleted,
  }) = _TransactionEntity;
}
