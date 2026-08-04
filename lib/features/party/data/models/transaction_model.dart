// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/transaction_entity.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'party_id') required String partyId,
    required String type,
    required double amount,
    String? description,
    @JsonKey(name: 'image_path') String? imagePath,
    required String source,
    String? category,
    @JsonKey(name: 'entry_date') required DateTime entryDate,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_deleted') required bool isDeleted,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);

  const TransactionModel._();

  TransactionEntity toEntity() => TransactionEntity(
        id: id,
        businessId: businessId,
        partyId: partyId,
        type: type,
        amount: amount,
        description: description,
        imagePath: imagePath,
        source: source,
        category: category,
        entryDate: entryDate,
        createdAt: createdAt,
        isDeleted: isDeleted,
      );
}
