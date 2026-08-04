// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/cash_entry_entity.dart';

part 'cash_entry_model.freezed.dart';
part 'cash_entry_model.g.dart';

@freezed
class CashEntryModel with _$CashEntryModel {
  const factory CashEntryModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    required String type,
    required double amount,
    required String category,
    String? description,
    @JsonKey(name: 'image_path') String? imagePath,
    @JsonKey(name: 'entry_date') required DateTime entryDate,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_deleted') required bool isDeleted,
  }) = _CashEntryModel;

  factory CashEntryModel.fromJson(Map<String, dynamic> json) =>
      _$CashEntryModelFromJson(json);

  const CashEntryModel._();

  CashEntryEntity toEntity() => CashEntryEntity(
        id: id,
        businessId: businessId,
        type: type,
        amount: amount,
        category: category,
        description: description,
        imagePath: imagePath,
        entryDate: entryDate,
        createdAt: createdAt,
        isDeleted: isDeleted,
      );
}
