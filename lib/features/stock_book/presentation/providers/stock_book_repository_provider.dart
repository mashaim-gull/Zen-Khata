library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/stock_book_repository.dart';
import '../../data/datasources/stock_book_remote_datasource.dart';
import '../../data/repositories/stock_book_repository_impl.dart';

part 'stock_book_repository_provider.g.dart';

@Riverpod(keepAlive: true)
StockBookRepository stockBookRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return StockBookRepositoryImpl(StockBookRemoteDataSource(client));
}
