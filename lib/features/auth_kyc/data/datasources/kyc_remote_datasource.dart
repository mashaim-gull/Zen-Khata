library;

import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../../core/error/exceptions.dart' hide StorageException;

/// Handles KYC image uploads and submission row creation.
class KycRemoteDataSource {
  const KycRemoteDataSource(this._client);
  final SupabaseClient _client;

  /// Uploads image bytes to the private `kyc-documents` bucket.
  /// Path: `{uid}/{fileName}`
  /// Returns the full storage path.
  Future<String> uploadKycImage({
    required String uid,
    required List<int> imageBytes,
    required String fileName,
  }) async {
    try {
      final path = '$uid/$fileName';
      await _client.storage.from('kyc-documents').uploadBinary(
            path,
            Uint8List.fromList(imageBytes),
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: true,
            ),
          );
      return path;
    } on StorageException catch (e) {
      throw ServerException(message: 'Storage upload failed: ${e.message}');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// Inserts a `kyc_submissions` row and updates the profile.
  Future<void> submitKyc({
    required String userId,
    required String fullNameExtracted,
    required String cnicNumber,
    required String frontImagePath,
    required String backImagePath,
    required String selfieImagePath,
    required bool isBusiness,
    String? businessName,
    String? businessType,
    String? businessCategory,
    String? address,
  }) async {
    try {
      // Insert submission row.
      await _client.from('kyc_submissions').insert({
        'user_id': userId,
        'full_name_extracted': fullNameExtracted,
        // NOTE: CNIC is stored as plain text here for MVP.
        // In production, encryption happens via a Supabase Edge Function
        // that reads the key from Vault before inserting.
        'cnic_number_encrypted': cnicNumber,
        'front_image_path': frontImagePath,
        'back_image_path': backImagePath,
        'selfie_image_path': selfieImagePath,
        'status': 'pending',
      });

      // Update profile with kyc_status and new business info.
      await _client
          .from('profiles')
          .update({
            'kyc_status': 'pending',
            'is_business': isBusiness,
            'business_name': businessName,
            'business_type': businessType,
            'business_category': businessCategory,
            'address': address,
          })
          .eq('id', userId);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
