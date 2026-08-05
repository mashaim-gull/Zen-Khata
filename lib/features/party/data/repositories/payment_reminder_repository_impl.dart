import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/payment_reminder_repository.dart';
import '../../domain/entities/payment_reminder_entity.dart';
import '../models/payment_reminder_model.dart';

class PaymentReminderRepositoryImpl implements PaymentReminderRepository {
  final SupabaseClient _supabase;

  PaymentReminderRepositoryImpl(this._supabase);

  @override
  Future<(Failure?, List<PaymentReminderEntity>?)> getReminders(String partyId) async {
    try {
      final response = await _supabase
          .from('payment_reminders')
          .select()
          .eq('party_id', partyId)
          .order('due_date', ascending: true);

      final models = response.map((e) => PaymentReminderModel.fromJson(e)).toList();
      return (null, models.map((m) => m.toEntity()).toList());
    } on PostgrestException catch (e) {
      return (ServerFailure(message: e.message), null);
    } catch (e) {
      return (ServerFailure(message: e.toString()), null);
    }
  }

  @override
  Future<Failure?> addReminder({
    required String partyId,
    required String businessId,
    required DateTime dueDate,
    required String title,
    String? message,
  }) async {
    try {
      final id = const Uuid().v4();
      await _supabase.from('payment_reminders').insert({
        'id': id,
        'party_id': partyId,
        'business_id': businessId,
        'due_date': dueDate.toUtc().toIso8601String(),
        'title': title,
        'message': message,
        'status': 'pending',
      });
      return null;
    } on PostgrestException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }

  @override
  Future<Failure?> deleteReminder(String reminderId) async {
    try {
      await _supabase.from('payment_reminders').delete().eq('id', reminderId);
      return null;
    } on PostgrestException catch (e) {
      return ServerFailure(message: e.message);
    } catch (e) {
      return ServerFailure(message: e.toString());
    }
  }
}
