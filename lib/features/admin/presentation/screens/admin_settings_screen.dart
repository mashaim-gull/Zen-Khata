library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/admin_providers.dart';

class AdminSettingsScreen extends ConsumerWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSettings = ref.watch(adminAppSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'App Settings',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: asyncSettings.when(
        data: (settings) {
          final maintenance = settings['maintenance_mode'] == 'true';
          final minVersion = settings['min_app_version'] ?? '1.0.0';
          final supportEmail = settings['support_email'] ?? '';
          final globalBanner = settings['global_banner'] ?? '';

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _SettingTile(
                title: 'Maintenance Mode',
                subtitle: 'Prevent all non-admin users from using the app',
                icon: Icons.build_circle_rounded,
                trailing: Switch(
                  value: maintenance,
                  onChanged: (val) {
                    ref
                        .read(appSettingsActionNotifierProvider.notifier)
                        .updateSetting('maintenance_mode', val.toString());
                  },
                ),
              ),
              const Divider(height: 32),
              _TextInputSetting(
                title: 'Minimum App Version',
                subtitle: 'Force update users below this version',
                icon: Icons.system_update_rounded,
                initialValue: minVersion,
                settingKey: 'min_app_version',
              ),
              const Divider(height: 32),
              _TextInputSetting(
                title: 'Support Email',
                subtitle: 'Contact email shown to users',
                icon: Icons.contact_support_rounded,
                initialValue: supportEmail,
                settingKey: 'support_email',
              ),
              const Divider(height: 32),
              _TextInputSetting(
                title: 'Global Banner',
                subtitle: 'Message shown at the top of the dashboard (leave empty to hide)',
                icon: Icons.campaign_rounded,
                initialValue: globalBanner,
                settingKey: 'global_banner',
                maxLines: 2,
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(
          child: Text('Error: $e', style: const TextStyle(color: Colors.red)),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.trailing,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: AppColors.blueMid.withValues(alpha: 0.1),
        child: Icon(icon, color: AppColors.blueMid),
      ),
      title: Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: GoogleFonts.inter(fontSize: 12)),
      trailing: trailing,
    );
  }
}

class _TextInputSetting extends ConsumerStatefulWidget {
  const _TextInputSetting({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.initialValue,
    required this.settingKey,
    this.maxLines = 1,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String initialValue;
  final String settingKey;
  final int maxLines;

  @override
  ConsumerState<_TextInputSetting> createState() => _TextInputSettingState();
}

class _TextInputSettingState extends ConsumerState<_TextInputSetting> {
  late TextEditingController _controller;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void didUpdateWidget(covariant _TextInputSetting oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEditing && oldWidget.initialValue != widget.initialValue) {
      _controller.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _isEditing = false);
    await ref
        .read(appSettingsActionNotifierProvider.notifier)
        .updateSetting(widget.settingKey, _controller.text);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Setting saved successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SettingTile(
          title: widget.title,
          subtitle: widget.subtitle,
          icon: widget.icon,
          trailing: _isEditing
              ? TextButton(
                  onPressed: _save,
                  child: const Text('Save'),
                )
              : IconButton(
                  icon: const Icon(Icons.edit_rounded, size: 20),
                  onPressed: () => setState(() => _isEditing = true),
                ),
        ),
        if (_isEditing)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 56, right: 16),
            child: TextField(
              controller: _controller,
              maxLines: widget.maxLines,
              decoration: InputDecoration(
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.only(top: 4, left: 56, right: 16),
            child: Text(
              widget.initialValue.isEmpty ? '(Empty)' : widget.initialValue,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: widget.initialValue.isEmpty ? Colors.grey : AppColors.grey900,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}
