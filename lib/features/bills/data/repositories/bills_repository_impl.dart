library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/bill_entity.dart';
import '../../domain/entities/bill_item_entity.dart';
import '../../domain/repositories/bills_repository.dart';
import '../datasources/bills_remote_datasource.dart';
import '../models/bill_model.dart';
import '../models/bill_item_model.dart';

class BillsRepositoryImpl implements BillsRepository {
  const BillsRepositoryImpl(this._dataSource);
  final BillsRemoteDataSource _dataSource;

  @override
  Future<List<BillEntity>> getBills(String businessId) async {
    try {
      final models = await _dataSource.getBills(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<List<BillItemEntity>> getBillItems(String billId) async {
    try {
      final models = await _dataSource.getBillItems(billId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> createBill(BillEntity bill, List<BillItemEntity> items) async {
    try {
      final billModel = BillModel(
        id: bill.id,
        businessId: bill.businessId,
        createdAt: bill.createdAt,
        billNumber: bill.billNumber,
        partyId: bill.partyId,
        status: bill.status,
        dueDate: bill.dueDate,
        notes: bill.notes,
        amount: bill.amount,
        amountPaid: bill.amountPaid,
        isDeleted: bill.isDeleted,
      );
      final itemModels = items.map((i) => BillItemModel(
        id: i.id,
        billId: i.billId,
        quantity: i.quantity,
        description: i.description,
        unitPrice: i.unitPrice,
      )).toList();

      await _dataSource.createBill(billModel, itemModels);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateBillPaymentStatus(String billId, String status, double amountPaid) async {
    try {
      await _dataSource.updateBillPaymentStatus(billId, status, amountPaid);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateBill(BillEntity bill, List<BillItemEntity> items) async {
    try {
      final billModel = BillModel(
        id: bill.id,
        businessId: bill.businessId,
        createdAt: bill.createdAt,
        billNumber: bill.billNumber,
        partyId: bill.partyId,
        status: bill.status,
        dueDate: bill.dueDate,
        notes: bill.notes,
        amount: bill.amount,
        amountPaid: bill.amountPaid,
        isDeleted: bill.isDeleted,
      );
      final itemModels = items.map((i) => BillItemModel(
        id: i.id,
        billId: i.billId,
        quantity: i.quantity,
        description: i.description,
        unitPrice: i.unitPrice,
      )).toList();

      await _dataSource.updateBill(billModel, itemModels);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> softDeleteBill(String id) async {
    try {
      await _dataSource.softDeleteBill(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }
}
