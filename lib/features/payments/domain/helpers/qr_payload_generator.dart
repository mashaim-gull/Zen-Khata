class QrPayloadGenerator {
  QrPayloadGenerator._();

  /// Formats raw inputs into a rail-specific QR payload.
  ///
  /// UPI uses the official industry-standard interoperable UPI scheme.
  /// Raast, Easypaisa, and JazzCash generate custom illustrative schemes
  /// to demonstrate payment request piping in the UX (since their production
  /// schemes rely on private EMVCo/merchant formats).
  static String generate({
    required String rail, // 'raast', 'upi', 'easypaisa', 'jazzcash'
    required String payeeId,
    required String payeeName,
    required double amount,
    required String note,
  }) {
    final cleanId = payeeId.trim();
    final cleanName = payeeName.trim();
    final cleanNote = note.trim();

    switch (rail.toLowerCase()) {
      case 'upi':
        final buffer = StringBuffer('upi://pay?pa=$cleanId');
        if (cleanName.isNotEmpty) {
          buffer.write('&pn=${Uri.encodeComponent(cleanName)}');
        }
        if (amount > 0) {
          buffer.write('&am=${amount.toStringAsFixed(2)}');
        }
        buffer.write('&cu=INR');
        if (cleanNote.isNotEmpty) {
          buffer.write('&tn=${Uri.encodeComponent(cleanNote)}');
        }
        return buffer.toString();

      case 'raast':
        // Illustrative Raast transfer URI (EMVCo replacement demo)
        final buffer = StringBuffer('raast://pay?id=$cleanId');
        if (cleanName.isNotEmpty) {
          buffer.write('&name=${Uri.encodeComponent(cleanName)}');
        }
        if (amount > 0) {
          buffer.write('&amount=${amount.toStringAsFixed(2)}');
        }
        if (cleanNote.isNotEmpty) {
          buffer.write('&note=${Uri.encodeComponent(cleanNote)}');
        }
        return buffer.toString();

      case 'easypaisa':
        final buffer = StringBuffer('easypaisa://pay?number=$cleanId');
        if (amount > 0) {
          buffer.write('&amount=${amount.toStringAsFixed(2)}');
        }
        if (cleanNote.isNotEmpty) {
          buffer.write('&note=${Uri.encodeComponent(cleanNote)}');
        }
        return buffer.toString();

      case 'jazzcash':
        final buffer = StringBuffer('jazzcash://pay?number=$cleanId');
        if (amount > 0) {
          buffer.write('&amount=${amount.toStringAsFixed(2)}');
        }
        if (cleanNote.isNotEmpty) {
          buffer.write('&note=${Uri.encodeComponent(cleanNote)}');
        }
        return buffer.toString();

      default:
        return cleanId;
    }
  }
}
