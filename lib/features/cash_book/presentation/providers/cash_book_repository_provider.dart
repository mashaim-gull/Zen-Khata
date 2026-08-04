library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/cash_book_repository.dart';
import '../../data/datasources/cash_book_remote_datasource.dart';
import '../../data/repositories/cash_book_repository_impl.dart';

part 'cash_book_repository_provider.g.dart';

@Riverpod(keepAlive: true)
CashBookRepository cashBookRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return CashBookRepositoryImpl(CashBookRemoteDataSource(client));
}
