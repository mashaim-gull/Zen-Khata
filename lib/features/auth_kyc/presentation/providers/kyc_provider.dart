library;

import 'dart:io';

import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../../../core/error/failures.dart';
import '../../domain/repositories/kyc_repository.dart';
import 'auth_provider.dart';

part 'kyc_provider.g.dart';

// ─── KYC state model ─────────────────────────────────────────────────────────

class KycState {
  const KycState({
    this.frontImagePath,
    this.backImagePath,
    this.selfieImagePath,
    this.extractedName = '',
    this.extractedCnic = '',
    this.isBusiness = false,
    this.businessName = '',
    this.businessType = 'Services',
    this.businessCategory = 'Other',
    this.address = '',
    this.isProcessingOcr = false,
    this.isProcessingLiveness = false,
    this.livenessVerified = false,
    this.isSubmitting = false,
    this.failure,
    this.isSubmitted = false,
  });

  final String? frontImagePath;
  final String? backImagePath;
  final String? selfieImagePath;
  final String extractedName;
  final String extractedCnic;
  
  final bool isBusiness;
  final String businessName;
  final String businessType;
  final String businessCategory;
  final String address;

  final bool isProcessingOcr;
  final bool isProcessingLiveness;
  final bool livenessVerified;
  final bool isSubmitting;
  final Failure? failure;
  final bool isSubmitted;

  bool get frontCaptured => frontImagePath != null;
  bool get backCaptured => backImagePath != null;
  bool get selfieCaptured => selfieImagePath != null;

  KycState copyWith({
    String? frontImagePath,
    String? backImagePath,
    String? selfieImagePath,
    String? extractedName,
    String? extractedCnic,
    bool? isBusiness,
    String? businessName,
    String? businessType,
    String? businessCategory,
    String? address,
    bool? isProcessingOcr,
    bool? isProcessingLiveness,
    bool? livenessVerified,
    bool? isSubmitting,
    Failure? failure,
    bool clearFailure = false,
    bool? isSubmitted,
  }) =>
      KycState(
        frontImagePath: frontImagePath ?? this.frontImagePath,
        backImagePath: backImagePath ?? this.backImagePath,
        selfieImagePath: selfieImagePath ?? this.selfieImagePath,
        extractedName: extractedName ?? this.extractedName,
        extractedCnic: extractedCnic ?? this.extractedCnic,
        isBusiness: isBusiness ?? this.isBusiness,
        businessName: businessName ?? this.businessName,
        businessType: businessType ?? this.businessType,
        businessCategory: businessCategory ?? this.businessCategory,
        address: address ?? this.address,
        isProcessingOcr: isProcessingOcr ?? this.isProcessingOcr,
        isProcessingLiveness:
            isProcessingLiveness ?? this.isProcessingLiveness,
        livenessVerified: livenessVerified ?? this.livenessVerified,
        isSubmitting: isSubmitting ?? this.isSubmitting,
        failure: clearFailure ? null : (failure ?? this.failure),
        isSubmitted: isSubmitted ?? this.isSubmitted,
      );
}

// ─── KYC notifier ────────────────────────────────────────────────────────────

@riverpod
class KycNotifier extends _$KycNotifier {
  @override
  KycState build() => const KycState();

  KycRepository get _repo => ref.read(kycRepositoryProvider);

  Future<void> setFrontImage(String imagePath) async {
    state = state.copyWith(
      frontImagePath: imagePath,
      isProcessingOcr: true,
      clearFailure: true,
    );

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
      final recognizedText = await recognizer.processImage(inputImage);
      await recognizer.close();

      final name = _extractName(recognizedText.text);
      final cnic = _extractCnic(recognizedText.text);

      state = state.copyWith(
        isProcessingOcr: false,
        extractedName: name,
        extractedCnic: cnic,
      );
    } catch (e) {
      state = state.copyWith(
        isProcessingOcr: false,
        failure: OcrFailure(message: 'OCR failed: $e'),
      );
    }
  }

  void setBackImage(String imagePath) {
    state = state.copyWith(backImagePath: imagePath);
  }

  Future<void> processSelfie(String imagePath) async {
    state = state.copyWith(
      selfieImagePath: imagePath,
      isProcessingLiveness: true,
      clearFailure: true,
    );

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final detector = FaceDetector(
        options: FaceDetectorOptions(
          enableClassification: true, 
          performanceMode: FaceDetectorMode.accurate,
        ),
      );
      final faces = await detector.processImage(inputImage);
      await detector.close();

      if (faces.isEmpty) {
        state = state.copyWith(
          isProcessingLiveness: false,
          livenessVerified: false,
          failure: const LivenessFailure(message: 'No face detected. Please try again.'),
        );
        return;
      }

      final face = faces.first;
      final leftEye = face.leftEyeOpenProbability ?? 0.0;
      final rightEye = face.rightEyeOpenProbability ?? 0.0;

      if (leftEye < 0.15 || rightEye < 0.15) {
        state = state.copyWith(
          isProcessingLiveness: false,
          livenessVerified: false,
          failure: const LivenessFailure(
            message: 'Liveness check failed. Please keep your eyes open and try again.',
          ),
        );
        return;
      }

      state = state.copyWith(
        isProcessingLiveness: false,
        livenessVerified: true,
      );
    } catch (e) {
      state = state.copyWith(
        isProcessingLiveness: false,
        livenessVerified: false,
        failure: LivenessFailure(message: 'Face detection error: $e'),
      );
    }
  }

  void updateExtractedName(String name) => state = state.copyWith(extractedName: name);
  void updateExtractedCnic(String cnic) => state = state.copyWith(extractedCnic: cnic);

  void updateBusinessInfo({
    bool? isBusiness,
    String? businessName,
    String? businessType,
    String? businessCategory,
    String? address,
  }) {
    state = state.copyWith(
      isBusiness: isBusiness,
      businessName: businessName,
      businessType: businessType,
      businessCategory: businessCategory,
      address: address,
    );
  }

  Future<bool> submit() async {
    if (state.frontImagePath == null ||
        state.backImagePath == null ||
        state.selfieImagePath == null) {
      state = state.copyWith(
        failure: const ServerFailure(message: 'Missing documents. Please take all 3 photos.'),
      );
      return false;
    }

    if (state.businessName.trim().isEmpty) {
      state = state.copyWith(
        failure: const ServerFailure(message: 'Please enter your ledger/business name.'),
      );
      return false;
    }

    state = state.copyWith(isSubmitting: true, clearFailure: true);

    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;

      final (frontPath, frontFailure) = await _uploadFile(state.frontImagePath!, 'front_$timestamp.jpg');
      if (frontFailure != null) {
        state = state.copyWith(isSubmitting: false, failure: frontFailure);
        return false;
      }

      final (backPath, backFailure) = await _uploadFile(state.backImagePath!, 'back_$timestamp.jpg');
      if (backFailure != null) {
        state = state.copyWith(isSubmitting: false, failure: backFailure);
        return false;
      }

      final (selfiePath, selfieFailure) = await _uploadFile(state.selfieImagePath!, 'selfie_$timestamp.jpg');
      if (selfieFailure != null) {
        state = state.copyWith(isSubmitting: false, failure: selfieFailure);
        return false;
      }

      final submitFailure = await _repo.submitKyc(
        fullNameExtracted: state.extractedName.isEmpty ? state.businessName : state.extractedName,
        cnicNumber: state.extractedCnic,
        frontImagePath: frontPath!,
        backImagePath: backPath!,
        selfieImagePath: selfiePath!,
        isBusiness: state.isBusiness,
        businessName: state.businessName,
        businessType: state.isBusiness ? state.businessType : null,
        businessCategory: state.isBusiness ? state.businessCategory : null,
        address: state.address,
      );

      if (submitFailure != null) {
        state = state.copyWith(isSubmitting: false, failure: submitFailure);
        return false;
      }

      state = state.copyWith(isSubmitting: false, isSubmitted: true);
      ref.invalidate(appAuthStateProvider);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        failure: ServerFailure(message: e.toString()),
      );
      return false;
    }
  }

  Future<(String?, Failure?)> _uploadFile(String filePath, String fileName) async {
    final bytes = await File(filePath).readAsBytes();
    return _repo.uploadKycImage(imageBytes: bytes, fileName: fileName);
  }

  String _extractCnic(String text) {
    final regex = RegExp(r'\d{5}-\d{7}-\d');
    final match = regex.firstMatch(text);
    return match?.group(0) ?? '';
  }

  String _extractName(String text) {
    final lines = text.split('\n').map((l) => l.trim()).toList();
    for (int i = 0; i < lines.length - 1; i++) {
      if (lines[i].toLowerCase().contains('name')) {
        final next = lines[i + 1];
        if (next.isNotEmpty && !next.toLowerCase().contains('father')) {
          return next;
        }
      }
    }
    return '';
  }
}
