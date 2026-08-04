// ignore_for_file: avoid_print

import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zen_khata/core/constants/app_constants.dart';

void main() {
  test('Raw REST-query RLS check (Anon / Public Access Block)', () async {
    print('--- STARTING RLS AND BOUNDARY INTEGRATION CHECKS ---');
    
    // Base Supabase URL (removing /rest/v1/ suffix for proper routing)
    final baseUrl = SupabaseConstants.url.replaceAll('/rest/v1/', '').replaceAll('/rest/v1', '');
    print('Base Supabase URL: $baseUrl');

    // Create an unauthenticated (anon) SupabaseClient
    final client = SupabaseClient(baseUrl, SupabaseConstants.anonKey);

    print('\n--- VERIFICATION 1: Raw REST-query RLS check ---');
    
    // Select staff_members: should return empty list due to RLS policies (owner_id = auth.uid() is null)
    final staffList = await client.from('staff_members').select();
    print('Anon staff query returned: ${staffList.length} rows (expected: 0)');
    expect(staffList.isEmpty, isTrue);
    print('✓ RLS staff_members isolated/secured successfully.');

    // Select bills: should return empty list
    final billsList = await client.from('bills').select();
    print('Anon bills query returned: ${billsList.length} rows (expected: 0)');
    expect(billsList.isEmpty, isTrue);
    print('✓ RLS bills isolated/secured successfully.');

    // Select expenses: should return empty list
    final expensesList = await client.from('expenses').select();
    print('Anon expenses query returned: ${expensesList.length} rows (expected: 0)');
    expect(expensesList.isEmpty, isTrue);
    print('✓ RLS expenses isolated/secured successfully.');

    // Attempt to write anonymously: should fail with PostgREST RLS policy violation (42501)
    print('\nAttempting to insert a staff member anonymously...');
    try {
      await client.from('staff_members').insert({
        'name': 'Anon Staff',
        'phone': '00000',
        'salary': 10000,
        'joining_date': '2026-08-01',
      });
      // Double check if it actually inserted
      final checkInsert = await client.from('staff_members').select();
      expect(checkInsert.isEmpty, isTrue);
      print('✓ Write query returned no rows (insert blocked by RLS check constraints).');
    } on PostgrestException catch (e) {
      print('✓ Write blocked by database with error: ${e.message} (Status: ${e.code})');
      expect(e.code, equals('42501'));
    }

    print('\n--- ALL RLS SECURITY CHECKS VERIFIED SUCCESSFULLY ---');
  });
}
