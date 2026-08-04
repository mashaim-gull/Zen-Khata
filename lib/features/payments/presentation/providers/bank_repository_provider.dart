library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/bank_repository.dart';
import '../../data/datasources/bank_remote_datasource.dart';
import '../../data/repositories/bank_repository_impl.dart';

part 'bank_repository_provider.g.dart';

@Riverpod(keepAlive: true)
BankRepository bankRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return BankRepositoryImpl(BankRemoteDataSource(client));
}
