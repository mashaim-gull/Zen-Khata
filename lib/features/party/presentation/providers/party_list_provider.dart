library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/party_entity.dart';
import 'business_provider.dart';
import 'party_repository_provider.dart';

part 'party_list_provider.g.dart';

@riverpod
class PartyList extends _$PartyList {
  @override
  Future<List<PartyEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(partyRepositoryProvider);
    return await repo.getParties(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
