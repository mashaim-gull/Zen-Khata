import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_reminder_entity.freezed.dart';

@freezed
class PaymentReminderEntity with _$PaymentReminderEntity {
  const factory PaymentReminderEntity({
    required String id,
    required String partyId,
    required String businessId,
    required DateTime dueDate,
    required String title,
    String? message,
    required String status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PaymentReminderEntity;
}
