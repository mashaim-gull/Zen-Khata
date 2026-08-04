library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../routing/route_names.dart';
import '../../../../shared/widgets/zenvyro_footer.dart';
import '../providers/sign_in_provider.dart';

class EmailInputScreen extends ConsumerStatefulWidget {
  const EmailInputScreen({super.key});

  @override
  ConsumerState<EmailInputScreen> createState() => _EmailInputScreenState();
}

class _EmailInputScreenState extends ConsumerState<EmailInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();

    final success = await ref.read(signInNotifierProvider.notifier).sendOtp(email);
    if (success && mounted) {
      context.push(RouteNames.otpVerify, extra: email);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signInNotifierProvider);

    ref.listen<SignInState>(signInNotifierProvider, (previous, next) {
      if (next.failure != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.failure!.message),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      const Center(
                        child: FlutterLogo(size: 80),
                      ).animate().fade().scale(delay: 200.ms),
                      const SizedBox(height: 24),
                      Center(
                        child: Text(
                          AppConstants.appName,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: AppColors.blueDark,
                                fontWeight: FontWeight.w900,
                              ),
                        ).animate().fade(delay: 300.ms).slideY(begin: 0.2),
                      ),
                      const SizedBox(height: 48),

                      Text(
                        "Let's get started!",
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ).animate().fade(delay: 400.ms),
                      const SizedBox(height: 8),
                      Text(
                        'Please enter your email address',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.black54,
                            ),
                      ).animate().fade(delay: 500.ms),
                      const SizedBox(height: 32),

                      // Email input
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.email,
                        decoration: const InputDecoration(
                          hintText: 'you@example.com',
                          prefixIcon: Padding(
                            padding: EdgeInsets.all(14.0),
                            child: Icon(Icons.email_outlined),
                          ),
                          border: OutlineInputBorder(),
                        ),
                      ).animate().fade(delay: 600.ms),
                      
                      const SizedBox(height: 32),

                      // Submit button
                      FilledButton(
                        onPressed: state.isLoading ? null : _submit,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(56),
                          backgroundColor: AppColors.blueMid,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: state.isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                              )
                            : const Text('Continue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ).animate().fade(delay: 700.ms),
                    ],
                  ),
                ),
              ),
            ),
            const ZenvyroFooter(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
