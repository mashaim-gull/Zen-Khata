import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/repositories/payment_reminder_repository_impl.dart';
import '../../domain/repositories/payment_reminder_repository.dart';
import '../../domain/entities/payment_reminder_entity.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/error/failures.dart';

final paymentReminderRepoProvider = Provider<PaymentReminderRepository>((ref) {
  return PaymentReminderRepositoryImpl(Supabase.instance.client);
});

final paymentReminderListProvider = FutureProvider.family<List<PaymentReminderEntity>, String>((ref, partyId) async {
  final repo = ref.watch(paymentReminderRepoProvider);
  final (failure, reminders) = await repo.getReminders(partyId);
  if (failure != null) {
    throw Exception(failure.message);
  }
  return reminders ?? [];
});

final paymentReminderActionProvider = NotifierProvider<PaymentReminderActionNotifier, AsyncValue<void>>(() {
  return PaymentReminderActionNotifier();
});

class PaymentReminderActionNotifier extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<Failure?> addReminder({
    required String partyId,
    required String businessId,
    required DateTime dueDate,
    required String title,
    String? message,
  }) async {
    state = const AsyncValue.loading();
    final repo = ref.read(paymentReminderRepoProvider);
    final fail = await repo.addReminder(
      partyId: partyId,
      businessId: businessId,
      dueDate: dueDate,
      title: title,
      message: message,
    );
    
    if (fail == null) {
      // Schedule notification
      final notifService = ref.read(notificationServiceProvider);
      await notifService.scheduleReminder(
        id: partyId.hashCode, // basic id mapping
        title: title,
        body: message ?? 'Payment reminder for $title',
        scheduledDate: dueDate,
      );
      
      ref.invalidate(paymentReminderListProvider(partyId));
      state = const AsyncValue.data(null);
    } else {
      state = AsyncValue.error(fail, StackTrace.current);
    }
    return fail;
  }

  Future<Failure?> deleteReminder(String partyId, String reminderId) async {
    state = const AsyncValue.loading();
    final repo = ref.read(paymentReminderRepoProvider);
    final fail = await repo.deleteReminder(reminderId);
    if (fail == null) {
      ref.invalidate(paymentReminderListProvider(partyId));
      state = const AsyncValue.data(null);
    } else {
      state = AsyncValue.error(fail, StackTrace.current);
    }
    return fail;
  }
}
