library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../domain/repositories/kyc_repository.dart';
import '../datasources/kyc_remote_datasource.dart';

class KycRepositoryImpl implements KycRepository {
  const KycRepositoryImpl(this._dataSource);
  final KycRemoteDataSource _dataSource;

  @override
  Future<(String?, Failure?)> uploadKycImage({
    required List<int> imageBytes,
    required String fileName,
  }) async {
    final uid = Supabase.instance.client.auth.currentUser?.id;
    if (uid == null) return (null, const AuthFailure(message: 'Not authenticated'));
    try {
      final path = await _dataSource.uploadKycImage(
        uid: uid,
        imageBytes: imageBytes,
        fileName: fileName,
      );
      return (path, null);
    } on ServerException catch (e) {
      return (null, ServerFailure(message: e.message));
    }
  }

  @override
  Future<Failure?> submitKyc({
    required String fullNameExtracted,
    required String cnicNumber,
    required String frontImagePath,
    required String backImagePath,
    required String selfieImagePath,
    required bool isBusiness,
    String? businessName,
    String? businessType,
    String? businessCategory,
    String? address,
  }) async {
    final uid = Supabase.instance.client.auth.currentUser?.id;
    if (uid == null) return const AuthFailure(message: 'User not logged in');

    try {
      await _dataSource.submitKyc(
        userId: uid,
        fullNameExtracted: fullNameExtracted,
        cnicNumber: cnicNumber,
        frontImagePath: frontImagePath,
        backImagePath: backImagePath,
        selfieImagePath: selfieImagePath,
        isBusiness: isBusiness,
        businessName: businessName,
        businessType: businessType,
        businessCategory: businessCategory,
        address: address,
      );
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    }
  }
}
