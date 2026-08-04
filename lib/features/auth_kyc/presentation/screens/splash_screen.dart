/// splash_screen.dart
///
/// First screen the app shows.  Handles:
///   1. Animated Zenvyro Labs brand intro (logo fade + scale).
///   2. Watching [appAuthStateProvider] to determine where to redirect.
///   3. "Powered by Zenvyro Labs" footer.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../routing/route_names.dart';
import '../../../../shared/widgets/zenvyro_footer.dart';
import '../providers/auth_provider.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    // Allow the animation to play for at least 2.5 s before navigating.
    Future.delayed(const Duration(milliseconds: 2500), _navigate);
  }

  Future<void> _navigate() async {
    if (_navigated || !mounted) return;
    _navigated = true;

    final authState = await ref.read(appAuthStateProvider.future);

    if (!mounted) return;
    switch (authState) {
      case AppAuthState.unauthenticated:
      case AppAuthState.loading:
        context.go(RouteNames.emailInput);
      case AppAuthState.kycNotSubmitted:
        context.go(RouteNames.profileSetup);
      case AppAuthState.kycPending:
      case AppAuthState.kycRejected:
        context.go(RouteNames.kycStatus);
      case AppAuthState.admin:
        context.go(RouteNames.adminDashboard);
      case AppAuthState.authenticated:
        context.go(RouteNames.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        child: SafeArea(
          child: Column(
            children: [
              // ── Brand logo centred in expanded space ─────────────────
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo container — replace with actual SVG/PNG asset
                      // when Zenvyro branding assets are available.
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1.5,
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'ZK',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -1,
                            ),
                          ),
                        ),
                      )
                          .animate()
                          .scale(
                            duration: 700.ms,
                            curve: Curves.elasticOut,
                          )
                          .fadeIn(duration: 400.ms),

                      const SizedBox(height: 24),

                      // App name
                      Text(
                        AppConstants.appName,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      )
                          .animate(delay: 300.ms)
                          .fadeIn(duration: 600.ms)
                          .slideY(begin: 0.3, end: 0),

                      const SizedBox(height: 8),

                      // Tagline
                      Text(
                        'Your Digital Business Ledger',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.8),
                          letterSpacing: 0.2,
                        ),
                      )
                          .animate(delay: 500.ms)
                          .fadeIn(duration: 600.ms),

                      const SizedBox(height: 40),

                      // Loading indicator
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ).animate(delay: 800.ms).fadeIn(),
                    ],
                  ),
                ),
              ),

              // ── Footer ───────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: const ZenvyroFooter(color: Colors.white),
              ).animate(delay: 1000.ms).fadeIn(),
            ],
          ),
        ),
      ),
    );
  }
}
