/// sign_in_provider.dart
library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failures.dart';
import 'auth_provider.dart';

part 'sign_in_provider.g.dart';

class SignInState {
  const SignInState({this.isLoading = false, this.failure, this.otpSent = false});

  final bool isLoading;
  final Failure? failure;
  final bool otpSent;

  SignInState copyWith({bool? isLoading, Failure? failure, bool clearFailure = false, bool? otpSent}) {
    return SignInState(
      isLoading: isLoading ?? this.isLoading,
      failure: clearFailure ? null : (failure ?? this.failure),
      otpSent: otpSent ?? this.otpSent,
    );
  }
}

@riverpod
class SignInNotifier extends _$SignInNotifier {
  @override
  SignInState build() => const SignInState();

  Future<bool> sendOtp(String email) async {
    state = state.copyWith(isLoading: true, clearFailure: true, otpSent: false);
    final repo = ref.read(authRepositoryProvider);
    final failure = await repo.signInWithOtp(email: email);

    if (failure != null) {
      state = state.copyWith(isLoading: false, failure: failure);
      return false;
    }

    state = state.copyWith(isLoading: false, otpSent: true);
    return true;
  }

  Future<bool> verifyOtp(String email, String token) async {
    state = state.copyWith(isLoading: true, clearFailure: true);
    final repo = ref.read(authRepositoryProvider);
    final failure = await repo.verifyOtp(email: email, token: token);

    if (failure != null) {
      state = state.copyWith(isLoading: false, failure: failure);
      return false;
    }

    ref.invalidate(appAuthStateProvider);
    state = state.copyWith(isLoading: false);
    return true;
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    ref.invalidate(appAuthStateProvider);
  }

  void clearFailure() => state = state.copyWith(clearFailure: true);
}
