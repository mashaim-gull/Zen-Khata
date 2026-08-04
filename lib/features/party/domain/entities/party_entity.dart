library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'party_entity.freezed.dart';

@freezed
class PartyEntity with _$PartyEntity {
  const factory PartyEntity({
    required String id,
    required String businessId,
    required String type,
    required String name,
    String? phone,
    required double openingBalance,
    required double balance,
    required bool isArchived,
    required DateTime createdAt,
  }) = _PartyEntity;
}
