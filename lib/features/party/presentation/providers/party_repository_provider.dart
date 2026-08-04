library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/party_repository.dart';
import '../../data/datasources/party_remote_datasource.dart';
import '../../data/repositories/party_repository_impl.dart';

part 'party_repository_provider.g.dart';

@Riverpod(keepAlive: true)
PartyRepository partyRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return PartyRepositoryImpl(PartyRemoteDataSource(client));
}
