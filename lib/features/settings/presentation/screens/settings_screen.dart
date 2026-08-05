/// settings_screen.dart
///
/// User-facing settings: profile edit, PIN change, biometrics toggle,
/// theme preference, and account actions.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import 'package:zen_khata/l10n/app_localizations.dart';
import '../../../auth_kyc/presentation/providers/sign_in_provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  bool _editMode = false;
  bool _isSaving = false;
  Map<String, dynamic>? _profileData;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) return;
    try {
      final data = await client
          .from('profiles')
          .select('full_name, email, phone, address, biometric_enabled')
          .eq('id', userId)
          .single();
      if (mounted) {
        setState(() {
          _profileData = data;
          _nameController.text = (data['full_name'] as String?) ?? '';
          _phoneController.text = (data['phone'] as String?) ?? '';
          _addressController.text = (data['address'] as String?) ?? '';
        });
        
        // Cache the biometric state in local settings provider
        ref.read(appLockEnabledNotifierProvider.notifier).setLockEnabled(
              data['biometric_enabled'] as bool? ?? false,
            );
      }
    } catch (_) {}
  }

  Future<void> _saveProfile() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Full name cannot be empty.')),
      );
      return;
    }

    setState(() => _isSaving = true);
    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) return;

    try {
      await client.from('profiles').update({
        'full_name': name,
        'phone': _phoneController.text.trim().isEmpty
            ? null
            : _phoneController.text.trim(),
        'address': _addressController.text.trim().isEmpty
            ? null
            : _addressController.text.trim(),
      }).eq('id', userId);

      if (mounted) {
        setState(() {
          _editMode = false;
          _isSaving = false;
          _profileData = {
            ..._profileData ?? {},
            'full_name': name,
            'phone': _phoneController.text.trim(),
            'address': _addressController.text.trim(),
          };
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully.'),
            backgroundColor: AppColors.kycApproved,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Update failed: ${e.toString()}'),
              backgroundColor: AppColors.error),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeNotifierProvider);
    final biometricEnabled = ref.watch(appLockEnabledNotifierProvider);
    final locale = ref.watch(appLocaleNotifierProvider);
    final l10n = AppLocalizations.of(context)!;

    final email = (_profileData?['email'] as String?) ?? '—';
    final name = (_nameController.text.isEmpty
        ? (_profileData?['full_name'] as String?) ?? '?'
        : _nameController.text);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.settings,
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (_editMode)
            TextButton(
              onPressed: _isSaving ? null : _saveProfile,
              child: _isSaving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Save',
                      style: TextStyle(fontWeight: FontWeight.w700)),
            )
          else
            TextButton(
              onPressed: () => setState(() => _editMode = true),
              child: const Text('Edit'),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Profile Section ──────────────────────────────────────────────
          _SectionHeader('Profile'),
          const SizedBox(height: 12),

          // Avatar + name row
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor:
                      AppColors.blueMid.withValues(alpha: 0.12),
                  child: Text(
                    name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: GoogleFonts.inter(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: AppColors.blueMid,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  email,
                  style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.grey500),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 300.ms),

          const SizedBox(height: 20),

          _SettingsCard(
            children: [
              _ProfileField(
                label: 'Full Name',
                controller: _nameController,
                enabled: _editMode,
                icon: Icons.person_outline_rounded,
              ),
              const Divider(height: 1),
              _ProfileField(
                label: 'Phone',
                controller: _phoneController,
                enabled: _editMode,
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const Divider(height: 1),
              _ProfileField(
                label: 'Address',
                controller: _addressController,
                enabled: _editMode,
                icon: Icons.location_on_outlined,
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ── Security Section ─────────────────────────────────────────────
          _SectionHeader('Security'),
          const SizedBox(height: 12),

          _SettingsCard(
            children: [
              _SettingsTile(
                icon: Icons.pin_outlined,
                label: 'Change PIN',
                subtitle: 'Update your app unlock PIN',
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  // Navigate to pin setup — reuses the existing PinScreen
                  Navigator.of(context).pushNamed('/auth/pin-setup');
                },
              ),
              const Divider(height: 1),
              _SettingsTile(
                icon: Icons.fingerprint_rounded,
                label: l10n.biometricLock,
                subtitle: l10n.biometricLockDesc,
                onTap: null,
                trailing: Switch.adaptive(
                  value: biometricEnabled,
                  onChanged: (v) async {
                    await ref.read(appLockEnabledNotifierProvider.notifier).setLockEnabled(v);
                    setState(() {
                      _profileData = {
                        ..._profileData ?? {},
                        'biometric_enabled': v,
                      };
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ── App Preferences ──────────────────────────────────────────────
          _SectionHeader('App Preferences'),
          const SizedBox(height: 12),

          _SettingsCard(
            children: [
              _SettingsTile(
                icon: Icons.palette_outlined,
                label: 'Theme',
                subtitle: _themeLabel(themeMode),
                trailing: null,
                onTap: () => _showThemePicker(context, ref, themeMode),
              ),
              const Divider(height: 1),
              _SettingsTile(
                icon: Icons.language_rounded,
                label: l10n.language,
                subtitle: locale.languageCode == 'ur' ? 'اردو (Urdu)' : 'English',
                onTap: null,
                trailing: Switch.adaptive(
                  value: locale.languageCode == 'ur',
                  onChanged: (v) {
                    ref.read(appLocaleNotifierProvider.notifier).setLocale(
                      v ? const Locale('ur') : const Locale('en'),
                    );
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ── Account Actions ──────────────────────────────────────────────
          _SectionHeader('Account'),
          const SizedBox(height: 12),

          _SettingsCard(
            children: [
              _SettingsTile(
                icon: Icons.logout_rounded,
                label: 'Sign Out',
                subtitle: 'Sign out of this device',
                iconColor: AppColors.error,
                trailing: null,
                onTap: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (d) => AlertDialog(
                      title: const Text('Sign Out'),
                      content:
                          const Text('Are you sure you want to sign out?'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.of(d).pop(false),
                            child: const Text('Cancel')),
                        FilledButton(
                          onPressed: () => Navigator.of(d).pop(true),
                          style: FilledButton.styleFrom(
                              backgroundColor: AppColors.error),
                          child: const Text('Sign Out'),
                        ),
                      ],
                    ),
                  );
                  if (confirm == true && mounted) {
                    await ref
                        .read(signInNotifierProvider.notifier)
                        .signOut();
                  }
                },
              ),
              const Divider(height: 1),
              _SettingsTile(
                icon: Icons.delete_forever_rounded,
                label: 'Delete Account',
                subtitle: 'Permanently remove your data',
                iconColor: AppColors.error,
                trailing: null,
                onTap: () => _showDeleteAccountDialog(context),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Version footer
          Center(
            child: Text(
              'Zen Khata v1.0.0-beta',
              style: GoogleFonts.inter(
                  fontSize: 11, color: AppColors.grey400),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  void _showThemePicker(
      BuildContext context, WidgetRef ref, ThemeMode current) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Choose Theme',
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700, fontSize: 16)),
            ),
            ...ThemeMode.values.map((mode) {
              final isSelected = mode == current;
              return ListTile(
                leading: Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                  color: isSelected ? AppColors.blueMid : AppColors.grey400,
                ),
                title: Text(_themeLabel(mode)),
                onTap: () {
                  ref
                      .read(themeModeNotifierProvider.notifier)
                      .setTheme(mode);
                  Navigator.pop(context);
                },
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  String _themeLabel(ThemeMode mode) => switch (mode) {
        ThemeMode.light => 'Light',
        ThemeMode.dark => 'Dark',
        ThemeMode.system => 'System Default',
      };

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'This will sign you out of the app.\n\n'
          'Note: Full account deletion (removing all your data from our servers) '
          'is not yet automated. Please contact support at support@zenkhata.app '
          'to complete the deletion. This is a known limitation being addressed '
          'in a future release.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(d).pop(),
              child: const Text('Cancel')),
          OutlinedButton(
            onPressed: () async {
              Navigator.of(d).pop();
              await ref
                  .read(signInNotifierProvider.notifier)
                  .signOut();
            },
            style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error)),
            child: const Text('Sign Out & Request Deletion'),
          ),
        ],
      ),
    );
  }
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Text(
        title.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: AppColors.grey500,
        ),
      );
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(14),
      elevation: 1,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: children,
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.05, end: 0);
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? AppColors.blueMid),
      title: Text(label,
          style:
              GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle,
          style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey500)),
      trailing: trailing,
      onTap: onTap,
    );
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({
    required this.label,
    required this.controller,
    required this.enabled,
    required this.icon,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;
  final IconData icon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: TextField(
        controller: controller,
        enabled: enabled,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, size: 20),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
        style:
            GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 14),
      ),
    );
  }
}
