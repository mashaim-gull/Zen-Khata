library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/kyc_provider.dart';
import '../widgets/kyc_camera_overlay.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  bool _isNotBusiness = false; // "I am not a business person"
  String _businessType = 'Services';
  String _businessCategory = 'Computer Programming';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  void _onImageCapture(String type) async {
    final path = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => KycCameraOverlay(
          isSelfie: type == 'selfie',
          title: type == 'selfie' ? 'Take Selfie' : 'Scan CNIC ${type == 'front' ? 'Front' : 'Back'}',
          subtitle: type == 'selfie' ? 'Position your face in the oval' : 'Position ID card within the frame',
          onCaptured: (path) => Navigator.of(context).pop(path),
        ),
      ),
    );

    if (path != null && mounted) {
      final notifier = ref.read(kycNotifierProvider.notifier);
      if (type == 'front') {
        await notifier.setFrontImage(path);
      } else if (type == 'back') {
        notifier.setBackImage(path);
      } else if (type == 'selfie') {
        await notifier.processSelfie(path);
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    
    final notifier = ref.read(kycNotifierProvider.notifier);
    notifier.updateBusinessInfo(
      isBusiness: !_isNotBusiness,
      businessName: _nameCtrl.text.trim(),
      businessType: _businessType,
      businessCategory: _businessCategory,
      address: _addressCtrl.text.trim(),
    );

    await notifier.submit();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(kycNotifierProvider);

    ref.listen<KycState>(kycNotifierProvider, (previous, next) {
      if (next.failure != null && (previous?.isSubmitting == true || previous?.isProcessingLiveness == true || previous?.isProcessingOcr == true)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.failure!.message), backgroundColor: AppColors.error),
        );
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Let's create your profile"), automaticallyImplyLeading: false),
      body: state.isSubmitting
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Saving profile & documents...'),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text('Personal', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _PhotoBox(
                          title: 'Selfie',
                          path: state.selfieImagePath,
                          onTap: () => _onImageCapture('selfie'),
                          icon: Icons.camera_front,
                        ),
                        const SizedBox(width: 12),
                        _PhotoBox(
                          title: 'CNIC Front',
                          path: state.frontImagePath,
                          onTap: () => _onImageCapture('front'),
                          icon: Icons.badge_outlined,
                        ),
                        const SizedBox(width: 12),
                        _PhotoBox(
                          title: 'CNIC Back',
                          path: state.backImagePath,
                          onTap: () => _onImageCapture('back'),
                          icon: Icons.badge_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Business', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Checkbox(
                              value: _isNotBusiness,
                              onChanged: (v) => setState(() => _isNotBusiness = v ?? false),
                              activeColor: AppColors.blueMid,
                            ),
                            const Text('I am not a business person'),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nameCtrl,
                            decoration: InputDecoration(
                              labelText: _isNotBusiness ? 'Personal ledger name' : 'Enter your business name',
                              border: const OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                          ),
                          if (!_isNotBusiness) ...[
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              initialValue: _businessType,
                              decoration: const InputDecoration(labelText: 'What is your Business Type?', border: OutlineInputBorder()),
                              items: ['Services', 'Retail', 'Wholesale', 'Manufacturing'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                              onChanged: (v) => setState(() => _businessType = v!),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              initialValue: _businessCategory,
                              decoration: const InputDecoration(labelText: 'What is your Business Category?', border: OutlineInputBorder()),
                              items: ['Computer Programming', 'Freelance', 'Agency', 'Other'].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                              onChanged: (v) => setState(() => _businessCategory = v!),
                            ),
                          ],
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _addressCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Enter Address',
                              border: OutlineInputBorder(),
                              suffixIcon: Icon(Icons.location_on_outlined),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 48),
                    FilledButton(
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(56),
                        backgroundColor: AppColors.blueMid,
                      ),
                      child: const Text('Start', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _PhotoBox extends StatelessWidget {
  const _PhotoBox({required this.title, required this.path, required this.onTap, required this.icon});
  final String title;
  final String? path;
  final VoidCallback onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 110,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
            image: path != null ? DecorationImage(image: FileImage(File(path!)), fit: BoxFit.cover) : null,
          ),
          child: path == null
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 32, color: Colors.grey.shade400),
                    const SizedBox(height: 8),
                    Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                )
              : null,
        ),
      ),
    );
  }
}
