// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/party_entity.dart';

part 'party_model.freezed.dart';
part 'party_model.g.dart';

@freezed
class PartyModel with _$PartyModel {
  const factory PartyModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    required String type,
    required String name,
    String? phone,
    @JsonKey(name: 'opening_balance') required double openingBalance,
    required double balance,
    @JsonKey(name: 'is_archived') required bool isArchived,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PartyModel;

  factory PartyModel.fromJson(Map<String, dynamic> json) => _$PartyModelFromJson(json);

  const PartyModel._();

  PartyEntity toEntity() => PartyEntity(
        id: id,
        businessId: businessId,
        type: type,
        name: name,
        phone: phone,
        openingBalance: openingBalance,
        balance: balance,
        isArchived: isArchived,
        createdAt: createdAt,
      );
}
