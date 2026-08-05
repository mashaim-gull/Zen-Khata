library;

import '../../../../core/error/failures.dart';
import '../entities/cash_entry_entity.dart';

abstract class CashBookRepository {
  Future<List<CashEntryEntity>> getCashEntries(String businessId);
  Future<Failure?> addCashEntry({
    required String businessId,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  });
  Future<Failure?> updateCashEntry({
    required String id,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  });
  Future<Failure?> softDeleteCashEntry(String id);
  Future<Failure?> restoreCashEntry(String id);
  Future<String?> uploadReceipt({
    required String uid,
    required List<int> bytes,
    required String fileName,
  });
}
