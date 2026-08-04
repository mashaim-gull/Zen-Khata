library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/app_lock_provider.dart';

class PinScreen extends ConsumerStatefulWidget {
  /// True if user is setting up PIN for the first time. False if unlocking.
  const PinScreen({super.key, required this.isSetup});
  final bool isSetup;

  @override
  ConsumerState<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends ConsumerState<PinScreen> {
  String _pin = '';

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
    if (widget.isSetup) {
      await notifier.setupPin(_pin);
    } else {
      final success = await notifier.unlockWithPin(_pin);
      if (!success) {
        setState(() => _pin = '');
      }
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

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Text(
              widget.isSetup ? "Let's set your login PIN" : "Enter your login PIN",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            
            // PIN Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                final isFilled = index < _pin.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isFilled ? AppColors.blueMid : Colors.grey[300],
                  ),
                );
              }),
            ),
            
            const Spacer(),
            
            // Keypad
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.5,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                if (index == 9) return const SizedBox();
                if (index == 11) {
                  return IconButton(
                    onPressed: _onBackspace,
                    icon: const Icon(Icons.backspace_outlined, size: 28),
                  );
                }
                final number = index == 10 ? '0' : '${index + 1}';
                return InkWell(
                  onTap: () => _onKeypadTap(number),
                  borderRadius: BorderRadius.circular(40),
                  child: Center(
                    child: Text(
                      number,
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.blueMid),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
