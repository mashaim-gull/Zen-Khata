/// kyc_status_screen.dart
///
/// Shown when the user's KYC submission is pending admin review
/// (or was rejected/needs resubmission).

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/zenvyro_footer.dart';
import '../providers/auth_provider.dart';
import '../providers/sign_in_provider.dart';

/// Shown when the user has submitted KYC but it is not yet approved.
class KycStatusScreen extends ConsumerWidget {
  const KycStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Determine exact state based on the auth provider
    final authStateAsync = ref.watch(appAuthStateProvider);
    final authState = authStateAsync.valueOrNull ?? AppAuthState.kycPending;
    
    final isRejected = authState == AppAuthState.kycRejected;
    final isPending = authState == AppAuthState.kycPending;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Animated Icon
                      Icon(
                        isRejected ? Icons.error_outline : Icons.hourglass_top_rounded,
                        size: 100,
                        color: isRejected ? AppColors.error : AppColors.blueMid,
                      )
                          .animate(onPlay: (controller) => controller.repeat(reverse: true))
                          .scaleXY(end: 1.1, duration: 1500.ms, curve: Curves.easeInOut)
                          .elevation(end: 10, color: AppColors.blueMid.withValues(alpha: 0.3)),
                      
                      const SizedBox(height: 32),
                      
                      Text(
                        isRejected ? 'KYC Rejected' : 'Under Review',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: isRejected ? AppColors.error : AppColors.blueMid,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      Text(
                        isRejected 
                            ? 'Your identity verification was rejected by an administrator. Please ensure your documents are clear and try again.'
                            : 'Your identity verification is currently being reviewed by an administrator. This usually takes 1-2 hours during business days.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      
                      const SizedBox(height: 48),

                      if (isRejected)
                        ElevatedButton.icon(
                          onPressed: () {
                            // Clear rejection state in db if needed, or just sign out and restart
                            ref.read(signInNotifierProvider.notifier).signOut();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Resubmit KYC'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blueMid,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          ),
                        ),
                      
                      if (isPending)
                        OutlinedButton.icon(
                          onPressed: () {
                            ref.read(signInNotifierProvider.notifier).signOut();
                          },
                          icon: const Icon(Icons.logout),
                          label: const Text('Sign Out'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: ZenvyroFooter(),
            ),
          ],
        ),
      ),
    );
  }
}
