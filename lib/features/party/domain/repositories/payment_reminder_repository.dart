import '../../../../core/error/failures.dart';
import '../entities/payment_reminder_entity.dart';

abstract class PaymentReminderRepository {
  Future<(Failure?, List<PaymentReminderEntity>?)> getReminders(String partyId);
  Future<Failure?> addReminder({
    required String partyId,
    required String businessId,
    required DateTime dueDate,
    required String title,
    String? message,
  });
  Future<Failure?> deleteReminder(String reminderId);
}
