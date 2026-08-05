library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/cash_entry_entity.dart';
import '../../domain/repositories/cash_book_repository.dart';
import '../datasources/cash_book_remote_datasource.dart';

class CashBookRepositoryImpl implements CashBookRepository {
  const CashBookRepositoryImpl(this._dataSource);
  final CashBookRemoteDataSource _dataSource;

  @override
  Future<List<CashEntryEntity>> getCashEntries(String businessId) async {
    try {
      final models = await _dataSource.getCashEntries(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addCashEntry({
    required String businessId,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.addCashEntry(
        businessId: businessId,
        type: type,
        amount: amount,
        category: category,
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
  Future<Failure?> updateCashEntry({
    required String id,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.updateCashEntry(
        id: id,
        type: type,
        amount: amount,
        category: category,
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
  Future<Failure?> softDeleteCashEntry(String id) async {
    try {
      await _dataSource.softDeleteCashEntry(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> restoreCashEntry(String id) async {
    try {
      await _dataSource.restoreCashEntry(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<String?> uploadReceipt({
    required String uid,
    required List<int> bytes,
    required String fileName,
  }) async {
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
