library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/bills_repository.dart';
import '../../data/datasources/bills_remote_datasource.dart';
import '../../data/repositories/bills_repository_impl.dart';

part 'bills_repository_provider.g.dart';

@Riverpod(keepAlive: true)
BillsRepository billsRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return BillsRepositoryImpl(BillsRemoteDataSource(client));
}
