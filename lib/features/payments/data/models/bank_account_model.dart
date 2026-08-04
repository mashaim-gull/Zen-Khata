// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/bank_account_entity.dart';

part 'bank_account_model.freezed.dart';
part 'bank_account_model.g.dart';

@freezed
class BankAccountModel with _$BankAccountModel {
  const factory BankAccountModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'bank_name') required String bankName,
    required String branch,
    required double balance,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _BankAccountModel;

  factory BankAccountModel.fromJson(Map<String, dynamic> json) =>
      _$BankAccountModelFromJson(json);

  const BankAccountModel._();

  BankAccountEntity toEntity() => BankAccountEntity(
        id: id,
        businessId: businessId,
        bankName: bankName,
        branch: branch,
        balance: balance,
        createdAt: createdAt,
      );

  factory BankAccountModel.fromEntity(BankAccountEntity entity) => BankAccountModel(
        id: entity.id,
        businessId: entity.businessId,
        bankName: entity.bankName,
        branch: entity.branch,
        balance: entity.balance,
        createdAt: entity.createdAt,
      );
}
