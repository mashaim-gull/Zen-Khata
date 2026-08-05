library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/stock_item_entity.dart';
import '../../domain/entities/stock_movement_entity.dart';
import '../../domain/repositories/stock_book_repository.dart';
import '../datasources/stock_book_remote_datasource.dart';

class StockBookRepositoryImpl implements StockBookRepository {
  const StockBookRepositoryImpl(this._dataSource);
  final StockBookRemoteDataSource _dataSource;

  @override
  Future<List<StockItemEntity>> getStockItems(String businessId) async {
    try {
      final models = await _dataSource.getStockItems(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<StockItemEntity?> getStockItem(String itemId) async {
    try {
      final model = await _dataSource.getStockItem(itemId);
      return model?.toEntity();
    } on ServerException {
      return null;
    }
  }

  @override
  Future<Failure?> addStockItem({
    required String businessId,
    required String name,
    required String unit,
    required double openingStock,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    try {
      await _dataSource.addStockItem(
        businessId: businessId,
        name: name,
        unit: unit,
        openingStock: openingStock,
        lowStockThreshold: lowStockThreshold,
        costPrice: costPrice,
        sellingPrice: sellingPrice,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<StockMovementEntity>> getItemMovements(String itemId) async {
    try {
      final models = await _dataSource.getItemMovements(itemId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addStockMovement({
    required String businessId,
    required String itemId,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.addStockMovement(
        businessId: businessId,
        itemId: itemId,
        type: type,
        quantity: quantity,
        description: description,
        entryDate: entryDate,
      );
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }

  @override
  Future<Failure?> updateStockItem({
    required String id,
    required String name,
    required String unit,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    try {
      await _dataSource.updateStockItem(
        id: id,
        name: name,
        unit: unit,
        lowStockThreshold: lowStockThreshold,
        costPrice: costPrice,
        sellingPrice: sellingPrice,
      );
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }

  @override
  Future<Failure?> softDeleteStockItem(String id) async {
    try {
      await _dataSource.softDeleteStockItem(id);
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }

  @override
  Future<Failure?> updateStockMovement({
    required String id,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    try {
      await _dataSource.updateStockMovement(
        id: id,
        type: type,
        quantity: quantity,
        description: description,
        entryDate: entryDate,
      );
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }

  @override
  Future<Failure?> softDeleteStockMovement(String id) async {
    try {
      await _dataSource.softDeleteStockMovement(id);
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }
}
