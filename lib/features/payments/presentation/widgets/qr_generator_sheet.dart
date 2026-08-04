import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

class QrGeneratorSheet extends StatelessWidget {
  final String qrPayload;
  final String payeeName;
  final String rail;
  final double amount;
  final String note;

  const QrGeneratorSheet({
    super.key,
    required this.qrPayload,
    required this.payeeName,
    required this.rail,
    required this.amount,
    required this.note,
  });

  static void show({
    required BuildContext context,
    required String qrPayload,
    required String payeeName,
    required String rail,
    required double amount,
    required String note,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => QrGeneratorSheet(
        qrPayload: qrPayload,
        payeeName: payeeName,
        rail: rail,
        amount: amount,
        note: note,
      ),
    );
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: qrPayload));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payment details copied to clipboard!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _sharePayload() {
    Share.share(
      'Pay $payeeName: $qrPayload\nAmount: Rs. ${amount.toStringAsFixed(2)}\nNote: $note',
      subject: 'Payment Request via Zen Khata',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Payment QR Code',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Rail: ${rail.toUpperCase()} • Payee: $payeeName',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (amount > 0) ...[
              const SizedBox(height: 8),
              Text(
                'Rs. ${amount.toStringAsFixed(2)}',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            
            // White card wrapper for high contrast QR scanning in both Dark & Light modes
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: QrImageView(
                  data: qrPayload,
                  version: QrVersions.auto,
                  size: 200.0,
                  gapless: false,
                  embeddedImageStyle: const QrEmbeddedImageStyle(
                    size: Size(40, 40),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (note.isNotEmpty) ...[
              Text(
                'Note: "$note"',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
            ] else ...[
              const SizedBox(height: 16),
            ],

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _copyToClipboard(context),
                    icon: const Icon(Icons.copy_rounded),
                    label: const Text('Copy Link'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _sharePayload,
                    icon: const Icon(Icons.share_rounded),
                    label: const Text('Share QR'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
