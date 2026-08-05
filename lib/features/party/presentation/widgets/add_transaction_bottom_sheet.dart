/// add_transaction_bottom_sheet.dart
///
/// Bottom sheet for recording a single ledger transaction on a party.
///
/// Launched with [showAddTransactionSheet], which receives the party's ID,
/// type (customer/supplier) for labelling, and a [transactionType]
/// ('debit' or 'credit') pre-filled by the caller FAB.
///
/// Convention:
///   debit  → you gave goods/money  → party owes you more
///   credit → party paid you        → debt reduces

library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/transaction_entity.dart';
import '../providers/party_action_provider.dart';
import '../providers/party_ledger_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/error/failures.dart';

Future<void> showAddTransactionSheet(
  BuildContext context, {
  required String partyId,
  required String partyType,
  required String transactionType, // 'debit' or 'credit'
  TransactionEntity? transactionToEdit,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddTransactionSheet(
      partyId: partyId,
      partyType: partyType,
      transactionType: transactionType,
      transactionToEdit: transactionToEdit,
    ),
  );
}

class _AddTransactionSheet extends ConsumerStatefulWidget {
  const _AddTransactionSheet({
    required this.partyId,
    required this.partyType,
    required this.transactionType,
    this.transactionToEdit,
  });

  final String partyId;
  final String partyType;
  final String transactionType;
  final TransactionEntity? transactionToEdit;

  @override
  ConsumerState<_AddTransactionSheet> createState() =>
      _AddTransactionSheetState();
}

class _AddTransactionSheetState extends ConsumerState<_AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  late DateTime _entryDate;
  XFile? _pickedImage;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.transactionToEdit != null) {
      final t = widget.transactionToEdit!;
      _amountCtrl.text = t.amount.abs().toStringAsFixed(2);
      _descCtrl.text = t.description ?? '';
      _entryDate = t.entryDate;
    } else {
      _entryDate = DateTime.now();
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  bool get _isDebit => widget.transactionType == 'debit';

  // UI labels depend on whether the party is a customer or supplier.
  String get _actionLabel {
    if (_isDebit) {
      return widget.partyType == 'customer'
          ? 'You gave (Credit)'
          : 'You received goods';
    } else {
      return widget.partyType == 'customer'
          ? 'You got (Payment)'
          : 'You paid (Payment)';
    }
  }

  Color get _accentColor =>
      _isDebit ? AppColors.expenseDark : AppColors.incomeDark;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1080,
    );
    if (file != null) setState(() => _pickedImage = file);
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _entryDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _entryDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final amount =
        double.tryParse(_amountCtrl.text.trim().replaceAll(',', '')) ?? 0.0;

    List<int>? imageBytes;
    String? fileName;

    if (_pickedImage != null) {
      imageBytes = await File(_pickedImage!.path).readAsBytes();
      fileName =
          'receipt_${DateTime.now().millisecondsSinceEpoch}.jpg';
    }

    Failure? failure;
    if (widget.transactionToEdit != null) {
      failure = await ref.read(partyActionProvider.notifier).updateTransaction(
            id: widget.transactionToEdit!.id,
            type: widget.transactionType,
            amount: amount,
            description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
            imageBytes: imageBytes,
            fileName: fileName,
            entryDate: _entryDate,
          );
    } else {
      failure = await ref.read(partyActionProvider.notifier).addTransaction(
            partyId: widget.partyId,
            type: widget.transactionType,
            amount: amount,
            description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
            imageBytes: imageBytes,
            fileName: fileName,
            entryDate: _entryDate,
          );
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(failure.message),
          backgroundColor: AppColors.expense,
        ),
      );
      return;
    }

    // Refresh ledger (also invalidates party list for balance update).
    ref.read(partyLedgerProvider(widget.partyId).notifier).refresh();
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final dateFmt = DateFormat('dd MMM yyyy');

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Drag handle ──────────────────────────────────────────
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkDivider : AppColors.grey200,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                // ── Title with colour accent ───────────────────────────────
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: _accentColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        _isDebit
                            ? Icons.arrow_upward_rounded
                            : Icons.arrow_downward_rounded,
                        color: _accentColor,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.transactionToEdit != null ? 'Edit Transaction' : _actionLabel,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          widget.transactionToEdit != null ? 'Update transaction details' : 'Record a new transaction',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.grey500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ── Amount ────────────────────────────────────────────────
                TextFormField(
                  controller: _amountCtrl,
                  autofocus: true,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                  ],
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: _accentColor,
                  ),
                  decoration: InputDecoration(
                    labelText: 'Amount *',
                    prefixText: 'Rs. ',
                    prefixStyle: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: _accentColor,
                    ),
                    hintText: '0.00',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Enter an amount';
                    }
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a valid amount greater than 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // ── Date picker ───────────────────────────────────────────
                GestureDetector(
                  onTap: _selectDate,
                  child: AbsorbPointer(
                    child: TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Date',
                        prefixIcon:
                            const Icon(Icons.calendar_today_outlined),
                        suffixIcon: const Icon(Icons.arrow_drop_down_rounded),
                        hintText: dateFmt.format(_entryDate),
                      ),
                      controller: TextEditingController(
                        text: dateFmt.format(_entryDate),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // ── Description ───────────────────────────────────────────
                TextFormField(
                  controller: _descCtrl,
                  maxLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Note / Description (optional)',
                    hintText: 'e.g. Payment for invoice #102',
                    prefixIcon: Icon(Icons.notes_rounded),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 14),

                // ── Receipt image picker ──────────────────────────────────
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: _pickedImage != null ? 130 : 56,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkCard
                          : cs.surfaceContainerHighest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDark
                            ? AppColors.darkDivider
                            : cs.outlineVariant,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _pickedImage != null
                        ? Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.file(
                                File(_pickedImage!.path),
                                fit: BoxFit.cover,
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: GestureDetector(
                                  onTap: () =>
                                      setState(() => _pickedImage = null),
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.black54,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Icon(
                                      Icons.close_rounded,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_photo_alternate_outlined,
                                color: AppColors.grey400,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Attach receipt (optional)',
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  color: AppColors.grey500,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 24),

                // ── Submit ────────────────────────────────────────────────
                FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: _accentColor,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(
                          _isDebit
                              ? Icons.arrow_upward_rounded
                              : Icons.arrow_downward_rounded,
                        ),
                  label:
                      Text(_isSubmitting ? 'Saving…' : (widget.transactionToEdit != null ? 'Update Transaction' : 'Save Transaction')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
