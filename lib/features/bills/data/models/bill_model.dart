// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/bill_entity.dart';

part 'bill_model.freezed.dart';
part 'bill_model.g.dart';

@freezed
class BillModel with _$BillModel {
  const factory BillModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'bill_number') required String billNumber,
    @JsonKey(name: 'party_id') required String partyId,
    required String status,
    @JsonKey(name: 'due_date') required DateTime dueDate,
    String? notes,
    required double amount,
    @JsonKey(name: 'amount_paid') required double amountPaid,
    @JsonKey(name: 'is_deleted') required bool isDeleted,
  }) = _BillModel;

  factory BillModel.fromJson(Map<String, dynamic> json) =>
      _$BillModelFromJson(json);

  const BillModel._();

  BillEntity toEntity() => BillEntity(
        id: id,
        businessId: businessId,
        createdAt: createdAt,
        billNumber: billNumber,
        partyId: partyId,
        status: status,
        dueDate: dueDate,
        notes: notes,
        amount: amount,
        amountPaid: amountPaid,
        isDeleted: isDeleted,
      );
}
