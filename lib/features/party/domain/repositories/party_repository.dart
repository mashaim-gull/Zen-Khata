library;

import '../../../../core/error/failures.dart';
import '../entities/party_entity.dart';
import '../entities/transaction_entity.dart';

abstract class PartyRepository {
  Future<String?> getOrCreateBusiness();
  Future<List<PartyEntity>> getParties(String businessId);
  Future<PartyEntity?> getParty(String partyId);
  Future<Failure?> addParty({
    required String businessId,
    required String name,
    required String type,
    String? phone,
    required double openingBalance,
  });
  Future<List<TransactionEntity>> getPartyLedger(String partyId);
  Future<Failure?> addTransaction({
    required String businessId,
    required String partyId,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  });
  Future<Failure?> updateParty({
    required String id,
    required String name,
    required String type,
    String? phone,
  });
  Future<Failure?> softDeleteParty(String id);
  Future<Failure?> updateTransaction({
    required String id,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  });
  Future<Failure?> softDeleteTransaction(String id);
  Future<Failure?> restoreTransaction(String id);
  Future<String?> uploadReceipt({required String uid, required List<int> bytes, required String fileName});
}
