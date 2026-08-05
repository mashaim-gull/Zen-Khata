library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/party_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/party_repository.dart';
import '../datasources/party_remote_datasource.dart';

class PartyRepositoryImpl implements PartyRepository {
  const PartyRepositoryImpl(this._dataSource);
  final PartyRemoteDataSource _dataSource;

  @override
  Future<String?> getOrCreateBusiness() async {
    try {
      return await _dataSource.getOrCreateBusiness();
    } on ServerException {
      return null;
    }
  }

  @override
  Future<List<PartyEntity>> getParties(String businessId) async {
    try {
      final models = await _dataSource.getParties(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<PartyEntity?> getParty(String partyId) async {
    try {
      final model = await _dataSource.getParty(partyId);
      return model?.toEntity();
    } on ServerException {
      return null;
    }
  }

  @override
  Future<Failure?> addParty({
    required String businessId,
    required String name,
    required String type,
    String? phone,
    required double openingBalance,
  }) async {
    try {
      await _dataSource.addParty(
        businessId: businessId,
        name: name,
        type: type,
        phone: phone,
        openingBalance: openingBalance,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateParty({
    required String id,
    required String name,
    required String type,
    String? phone,
  }) async {
    try {
      await _dataSource.updateParty(
        id: id,
        name: name,
        type: type,
        phone: phone,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> softDeleteParty(String id) async {
    try {
      await _dataSource.softDeleteParty(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<TransactionEntity>> getPartyLedger(String partyId) async {
    try {
      final models = await _dataSource.getPartyLedger(partyId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addTransaction({
    required String businessId,
    required String partyId,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.addTransaction(
        businessId: businessId,
        partyId: partyId,
        type: type,
        amount: amount,
        description: description,
        imagePath: imagePath,
        entryDate: entryDate,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateTransaction({
    required String id,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.updateTransaction(
        id: id,
        type: type,
        amount: amount,
        description: description,
        imagePath: imagePath,
        entryDate: entryDate,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> softDeleteTransaction(String id) async {
    try {
      await _dataSource.softDeleteTransaction(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> restoreTransaction(String id) async {
    try {
      await _dataSource.restoreTransaction(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<String?> uploadReceipt({required String uid, required List<int> bytes, required String fileName}) async {
    try {
      return await _dataSource.uploadReceipt(
        uid: uid,
        imageBytes: bytes,
        fileName: fileName,
      );
    } on ServerException {
      return null;
    }
  }
}
