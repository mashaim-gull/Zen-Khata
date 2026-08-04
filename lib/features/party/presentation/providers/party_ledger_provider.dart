library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/party_entity.dart';
import 'party_repository_provider.dart';
import 'party_list_provider.dart';

part 'party_ledger_provider.g.dart';

@riverpod
class PartyLedger extends _$PartyLedger {
  @override
  Future<List<TransactionEntity>> build(String partyId) async {
    final repo = ref.watch(partyRepositoryProvider);
    return await repo.getPartyLedger(partyId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    ref.invalidate(partyListProvider); // to update total balances on home screen
  }
}

@riverpod
Future<PartyEntity?> currentParty(Ref ref, String partyId) async {
  final repo = ref.watch(partyRepositoryProvider);
  return await repo.getParty(partyId);
}
