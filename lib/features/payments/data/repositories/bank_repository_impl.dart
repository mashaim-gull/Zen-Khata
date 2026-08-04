library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/bank_account_entity.dart';
import '../../domain/repositories/bank_repository.dart';
import '../datasources/bank_remote_datasource.dart';
import '../models/bank_account_model.dart';

class BankRepositoryImpl implements BankRepository {
  const BankRepositoryImpl(this._dataSource);
  final BankRemoteDataSource _dataSource;

  @override
  Future<List<BankAccountEntity>> getBankAccounts(String businessId) async {
    try {
      final models = await _dataSource.getBankAccounts(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> addBankAccount(BankAccountEntity account) async {
    try {
      final model = BankAccountModel.fromEntity(account);
      await _dataSource.addBankAccount(model);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateBankBalance(String id, double newBalance) async {
    try {
      await _dataSource.updateBankBalance(id, newBalance);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> deleteBankAccount(String id) async {
    try {
      await _dataSource.deleteBankAccount(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }
}
