library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'party_repository_provider.dart';

part 'business_provider.g.dart';

@Riverpod(keepAlive: true)
class Business extends _$Business {
  @override
  Future<String?> build() async {
    final repo = ref.watch(partyRepositoryProvider);
    return await repo.getOrCreateBusiness();
  }
}
