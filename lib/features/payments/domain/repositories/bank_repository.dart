library;

import '../../../../core/error/failures.dart';
import '../entities/bank_account_entity.dart';

abstract class BankRepository {
  Future<List<BankAccountEntity>> getBankAccounts(String businessId);
  Future<Failure?> addBankAccount(BankAccountEntity account);
  Future<Failure?> updateBankBalance(String id, double newBalance);
  Future<Failure?> deleteBankAccount(String id);
}
