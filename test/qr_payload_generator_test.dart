import 'package:flutter_test/flutter_test.dart';
import 'package:zen_khata/features/payments/domain/helpers/qr_payload_generator.dart';

void main() {
  group('QrPayloadGenerator Tests', () {
    const payeeId = 'test@merchant';
    const payeeName = 'Alpha Store';
    const amount = 2500.50;
    const note = 'Invoice #101';

    test('1. Generates correct standard UPI URI format', () {
      final payload = QrPayloadGenerator.generate(
        rail: 'upi',
        payeeId: payeeId,
        payeeName: payeeName,
        amount: amount,
        note: note,
      );

      expect(payload, contains('upi://pay?pa=test@merchant'));
      expect(payload, contains('pn=Alpha%20Store'));
      expect(payload, contains('am=2500.50'));
      expect(payload, contains('cu=INR'));
      expect(payload, contains('tn=Invoice%20%23101'));
    });

    test('2. Generates correct illustrative Raast URI format', () {
      final payload = QrPayloadGenerator.generate(
        rail: 'raast',
        payeeId: '923001234567',
        payeeName: payeeName,
        amount: amount,
        note: note,
      );

      expect(payload, contains('raast://pay?id=923001234567'));
      expect(payload, contains('name=Alpha%20Store'));
      expect(payload, contains('amount=2500.50'));
      expect(payload, contains('note=Invoice%20%23101'));
    });

    test('3. Generates correct illustrative Easypaisa URI format', () {
      final payload = QrPayloadGenerator.generate(
        rail: 'easypaisa',
        payeeId: '03001112222',
        payeeName: payeeName,
        amount: amount,
        note: note,
      );

      expect(payload, contains('easypaisa://pay?number=03001112222'));
      expect(payload, contains('amount=2500.50'));
      expect(payload, contains('note=Invoice%20%23101'));
    });

    test('4. Generates correct illustrative JazzCash URI format', () {
      final payload = QrPayloadGenerator.generate(
        rail: 'jazzcash',
        payeeId: '03218889999',
        payeeName: payeeName,
        amount: amount,
        note: note,
      );

      expect(payload, contains('jazzcash://pay?number=03218889999'));
      expect(payload, contains('amount=2500.50'));
      expect(payload, contains('note=Invoice%20%23101'));
    });

    test('5. Handles zero/empty amounts without appending amount query parameters', () {
      final payload = QrPayloadGenerator.generate(
        rail: 'upi',
        payeeId: payeeId,
        payeeName: payeeName,
        amount: 0.0,
        note: note,
      );

      expect(payload, isNot(contains('am=')));
    });
  });
}
