library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_item_entity.freezed.dart';

@freezed
class BillItemEntity with _$BillItemEntity {
  const factory BillItemEntity({
    required String id,
    required String billId,
    required double quantity,
    required String description,
    required double unitPrice,
  }) = _BillItemEntity;
}
