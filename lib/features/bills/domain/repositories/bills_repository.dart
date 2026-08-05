library;

import '../../../../core/error/failures.dart';
import '../entities/bill_entity.dart';
import '../entities/bill_item_entity.dart';

abstract class BillsRepository {
  Future<List<BillEntity>> getBills(String businessId);
  Future<List<BillItemEntity>> getBillItems(String billId);
  Future<Failure?> createBill(BillEntity bill, List<BillItemEntity> items);
  Future<Failure?> updateBillPaymentStatus(String billId, String status, double amountPaid);
  Future<Failure?> updateBill(BillEntity bill, List<BillItemEntity> items);
  Future<Failure?> softDeleteBill(String id);
}
