library;

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/app_lock_provider.dart';
import '../providers/sign_in_provider.dart';

class OtpVerifyScreen extends ConsumerStatefulWidget {
  const OtpVerifyScreen({super.key, required this.email});
  final String email;

  @override
  ConsumerState<OtpVerifyScreen> createState() => _OtpVerifyScreenState();
}

class _OtpVerifyScreenState extends ConsumerState<OtpVerifyScreen> {
  final _otpController = TextEditingController();
  Timer? _timer;
  int _secondsLeft = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _secondsLeft = 60;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        setState(() => _canResend = true);
        timer.cancel();
      }
    });
  }

  Future<void> _verify() async {
    final token = _otpController.text.trim();
    if (token.length != 6) return;

    final success = await ref.read(signInNotifierProvider.notifier).verifyOtp(widget.email, token);
    
    if (success && mounted) {
      // Force PIN reset logic on successful re-auth
      await ref.read(appLockNotifierProvider.notifier).resetLockout();
      // Wait for app_router to naturally redirect based on auth state, 
      // but if we are here we have a session.
      // We don't push manually here, GoRouter's redirect will catch the session change
      // and redirect to pin setup.
    }
  }

  Future<void> _resend() async {
    final success = await ref.read(signInNotifierProvider.notifier).sendOtp(widget.email);
    if (success && mounted) {
      _startTimer();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signInNotifierProvider);

    ref.listen<SignInState>(signInNotifierProvider, (previous, next) {
      if (next.failure != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.failure!.message), backgroundColor: AppColors.error),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Verify OTP')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('We sent a 6-digit code to ${widget.email}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 32),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, letterSpacing: 8),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '------',
              ),
              onChanged: (v) {
                if (v.length == 6) _verify();
              },
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: state.isLoading ? null : _verify,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                backgroundColor: AppColors.blueMid,
              ),
              child: state.isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Verify', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: _canResend ? _resend : null,
              child: Text(_canResend ? 'Resend OTP' : 'Resend in $_secondsLeft s'),
            ),
          ],
        ),
      ),
    );
  }
}
