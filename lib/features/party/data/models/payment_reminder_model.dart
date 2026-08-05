import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/payment_reminder_entity.dart';

part 'payment_reminder_model.freezed.dart';
part 'payment_reminder_model.g.dart';

@freezed
class PaymentReminderModel with _$PaymentReminderModel {
  const factory PaymentReminderModel({
    required String id,
    @JsonKey(name: 'party_id') required String partyId,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'due_date') required DateTime dueDate,
    required String title,
    String? message,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _PaymentReminderModel;

  factory PaymentReminderModel.fromJson(Map<String, dynamic> json) => _$PaymentReminderModelFromJson(json);
}

extension PaymentReminderModelX on PaymentReminderModel {
  PaymentReminderEntity toEntity() {
    return PaymentReminderEntity(
      id: id,
      partyId: partyId,
      businessId: businessId,
      dueDate: dueDate.toLocal(),
      title: title,
      message: message,
      status: status,
      createdAt: createdAt.toLocal(),
      updatedAt: updatedAt.toLocal(),
    );
  }
}
