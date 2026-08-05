import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/biometric_service.dart';
import '../../../settings/presentation/providers/settings_provider.dart';
import '../providers/app_lock_provider.dart';

class AppLockScreen extends ConsumerStatefulWidget {
  const AppLockScreen({super.key});

  @override
  ConsumerState<AppLockScreen> createState() => _AppLockScreenState();
}

class _AppLockScreenState extends ConsumerState<AppLockScreen> {
  String _pin = '';

  @override
  void initState() {
    super.initState();
    // Auto-trigger biometrics on next frame if enabled
    WidgetsBinding.instance.addPostFrameCallback((_) => _autoAuthenticate());
  }

  Future<void> _autoAuthenticate() async {
    final lockEnabled = ref.read(appLockEnabledNotifierProvider);
    if (!lockEnabled) return;

    final bioService = ref.read(biometricServiceProvider);
    final available = await bioService.isBiometricAvailable;
    if (available) {
      final success = await bioService.authenticate('Unlock Zen Khata');
      if (success) {
        ref.read(appLockNotifierProvider.notifier).unlockWithBiometrics();
      }
    }
  }

  void _onKeypadTap(String value) {
    if (_pin.length < 4) {
      setState(() => _pin += value);
      if (_pin.length == 4) {
        _submit();
      }
    }
  }

  void _onBackspace() {
    if (_pin.isNotEmpty) {
      setState(() => _pin = _pin.substring(0, _pin.length - 1));
    }
  }

  Future<void> _submit() async {
    final notifier = ref.read(appLockNotifierProvider.notifier);
    final success = await notifier.unlockWithPin(_pin);
    if (!success) {
      setState(() => _pin = '');
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AppLockState>(appLockNotifierProvider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error!), backgroundColor: AppColors.error),
        );
      }
    });

    final lockEnabled = ref.watch(appLockEnabledNotifierProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.blueDark, AppColors.blueMid],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Lock Icon Header
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline_rounded,
                  size: 64,
                  color: Colors.white,
                ),
              )
                  .animate(onPlay: (controller) => controller.repeat(reverse: true))
                  .scale(end: const Offset(1.08, 1.08), duration: 2.seconds, curve: Curves.easeInOut)
                  .then()
                  .fadeIn(),
              
              const SizedBox(height: 24),
              Text(
                "App Locked",
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Verify your identity to continue",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 48),

              // PIN Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  final isFilled = index < _pin.length;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white70, width: 2),
                      color: isFilled ? Colors.white : Colors.transparent,
                    ),
                  );
                }),
              ),

              const Spacer(),

              // Numeric Keypad with Biometrics in position 9
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.3,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                ),
                itemCount: 12,
                itemBuilder: (context, index) {
                  if (index == 9) {
                    // Biometric unlock shortcut button
                    if (!lockEnabled) return const SizedBox.shrink();
                    return InkWell(
                      onTap: _autoAuthenticate,
                      borderRadius: BorderRadius.circular(40),
                      child: const Center(
                        child: Icon(
                          Icons.fingerprint_rounded,
                          size: 36,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
                  if (index == 11) {
                    return IconButton(
                      onPressed: _onBackspace,
                      icon: const Icon(Icons.backspace_outlined, size: 28, color: Colors.white),
                    );
                  }
                  final number = index == 10 ? '0' : '${index + 1}';
                  return InkWell(
                    onTap: () => _onKeypadTap(number),
                    borderRadius: BorderRadius.circular(40),
                    child: Center(
                      child: Text(
                        number,
                        style: GoogleFonts.inter(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
