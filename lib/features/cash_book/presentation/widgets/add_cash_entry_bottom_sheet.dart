library;

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/cash_entry_entity.dart';
import '../providers/cash_book_action_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/error/failures.dart';

Future<void> showAddCashEntrySheet(BuildContext context, {required String initialType, CashEntryEntity? entryToEdit}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddCashEntrySheet(initialType: initialType, entryToEdit: entryToEdit),
  );
}

class _AddCashEntrySheet extends ConsumerStatefulWidget {
  const _AddCashEntrySheet({required this.initialType, this.entryToEdit});

  final String initialType; // 'income' | 'expense'
  final CashEntryEntity? entryToEdit;

  @override
  ConsumerState<_AddCashEntrySheet> createState() => _AddCashEntrySheetState();
}

class _AddCashEntrySheetState extends ConsumerState<_AddCashEntrySheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  late String _type;
  late DateTime _entryDate;
  String? _category;
  XFile? _pickedImage;
  bool _isSubmitting = false;

  final _incomeCategories = ['Sales', 'Refund', 'Other Income'];
  final _expenseCategories = ['Purchase', 'Rent', 'Salary', 'Transport', 'Utilities', 'Other Expense'];

  @override
  void initState() {
    super.initState();
    if (widget.entryToEdit != null) {
      final e = widget.entryToEdit!;
      _type = e.type;
      _entryDate = e.entryDate;
      _category = e.category;
      _amountCtrl.text = e.amount.toStringAsFixed(2);
      if (e.description != null) _descCtrl.text = e.description!;
      // Note: Editing images currently not fully supported in this simple UI without re-uploading
    } else {
      _type = widget.initialType;
      _entryDate = DateTime.now();
      _category = _type == 'income' ? _incomeCategories.first : _expenseCategories.first;
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  bool get _isIncome => _type == 'income';
  Color get _accentColor => _isIncome ? AppColors.incomeDark : AppColors.expenseDark;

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

    final amount = double.tryParse(_amountCtrl.text.trim().replaceAll(',', '')) ?? 0.0;

    List<int>? imageBytes;
    String? fileName;

    if (_pickedImage != null) {
      imageBytes = await File(_pickedImage!.path).readAsBytes();
      fileName = 'receipt_cash_${DateTime.now().millisecondsSinceEpoch}.jpg';
    }

    Failure? failure;
    if (widget.entryToEdit != null) {
      failure = await ref.read(cashBookActionProvider.notifier).updateCashEntry(
            id: widget.entryToEdit!.id,
            type: _type,
            amount: amount,
            category: _category!,
            description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
            imageBytes: imageBytes,
            fileName: fileName,
            entryDate: _entryDate,
          );
    } else {
      failure = await ref.read(cashBookActionProvider.notifier).addCashEntry(
            type: _type,
            amount: amount,
            category: _category!,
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

    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final dateFmt = DateFormat('dd MMM yyyy');

    final currentCategories = _isIncome ? _incomeCategories : _expenseCategories;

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

                // Toggle between Income and Expense
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'income',
                      label: Text('Income (Cash In)'),
                      icon: Icon(Icons.arrow_downward_rounded),
                    ),
                    ButtonSegment(
                      value: 'expense',
                      label: Text('Expense (Cash Out)'),
                      icon: Icon(Icons.arrow_upward_rounded),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (val) {
                    setState(() {
                      _type = val.first;
                      _category = _type == 'income' ? _incomeCategories.first : _expenseCategories.first;
                    });
                  },
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: _accentColor,
                    selectedForegroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),

                // Amount field
                TextFormField(
                  controller: _amountCtrl,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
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

                // Category dropdown
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  decoration: const InputDecoration(
                    labelText: 'Category *',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: currentCategories.map((c) {
                    return DropdownMenuItem(
                      value: c,
                      child: Text(c),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _category = v);
                  },
                ),
                const SizedBox(height: 14),

                // Date Picker
                GestureDetector(
                  onTap: _selectDate,
                  child: AbsorbPointer(
                    child: TextFormField(
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Date',
                        prefixIcon: const Icon(Icons.calendar_today_outlined),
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

                // Note/Description
                TextFormField(
                  controller: _descCtrl,
                  maxLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    labelText: 'Note / Description (optional)',
                    hintText: 'e.g. Sales from new site',
                    prefixIcon: Icon(Icons.notes_rounded),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 14),

                // Receipt Image Attach
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: _pickedImage != null ? 130 : 56,
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : cs.surfaceContainerHighest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isDark ? AppColors.darkDivider : cs.outlineVariant,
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
                                  onTap: () => setState(() => _pickedImage = null),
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

                // Submit Button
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
                      : Icon(_isIncome ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded),
                  label: Text(_isSubmitting ? 'Saving…' : 'Save Entry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
