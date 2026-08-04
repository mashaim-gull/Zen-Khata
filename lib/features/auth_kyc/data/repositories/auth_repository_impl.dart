library;

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);
  final AuthRemoteDataSource _dataSource;

  @override
  Future<Failure?> signInWithOtp({
    required String email,
  }) async {
    try {
      await _dataSource.signInWithOtp(email: email);
      return null;
    } on ServerException catch (e) {
      return AuthFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> verifyOtp({
    required String email,
    required String token,
  }) async {
    try {
      await _dataSource.verifyOtp(email: email, token: token);
      return null;
    } on ServerException catch (e) {
      return AuthFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> resendOtp({required String email}) async {
    try {
      await _dataSource.resendOtp(email: email);
      return null;
    } on ServerException catch (e) {
      return AuthFailure(message: e.message);
    }
  }

  @override
  Future<void> signOut() => _dataSource.signOut();

  @override
  Future<ProfileEntity?> getCurrentProfile() async {
    try {
      final model = await _dataSource.getCurrentProfile();
      return model?.toEntity();
    } on ServerException {
      return null;
    }
  }
}
