library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/expense_repository.dart';
import '../../data/datasources/expense_remote_datasource.dart';
import '../../data/repositories/expense_repository_impl.dart';

part 'expense_repository_provider.g.dart';

@Riverpod(keepAlive: true)
ExpenseRepository expenseRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return ExpenseRepositoryImpl(ExpenseRemoteDataSource(client));
}
