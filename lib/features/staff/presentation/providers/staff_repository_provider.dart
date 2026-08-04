library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../domain/repositories/staff_repository.dart';
import '../../data/datasources/staff_remote_datasource.dart';
import '../../data/repositories/staff_repository_impl.dart';

part 'staff_repository_provider.g.dart';

@Riverpod(keepAlive: true)
StaffRepository staffRepository(Ref ref) {
  final client = ref.watch(supabaseClientProvider);
  return StaffRepositoryImpl(StaffRemoteDataSource(client));
}
