// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/bill_item_entity.dart';

part 'bill_item_model.freezed.dart';
part 'bill_item_model.g.dart';

@freezed
class BillItemModel with _$BillItemModel {
  const factory BillItemModel({
    required String id,
    @JsonKey(name: 'bill_id') required String billId,
    required double quantity,
    required String description,
    @JsonKey(name: 'unit_price') required double unitPrice,
  }) = _BillItemModel;

  factory BillItemModel.fromJson(Map<String, dynamic> json) =>
      _$BillItemModelFromJson(json);

  const BillItemModel._();

  BillItemEntity toEntity() => BillItemEntity(
        id: id,
        billId: billId,
        quantity: quantity,
        description: description,
        unitPrice: unitPrice,
      );
}
