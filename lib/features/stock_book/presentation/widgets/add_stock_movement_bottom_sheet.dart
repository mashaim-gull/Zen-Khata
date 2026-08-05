library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_movement_entity.dart';
import '../providers/stock_book_action_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/error/failures.dart';

Future<void> showAddStockMovementSheet(
  BuildContext context, {
  required String itemId,
  required String initialType, // 'in' | 'out'
  StockMovementEntity? movementToEdit,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddStockMovementSheet(
      itemId: itemId,
      initialType: initialType,
      movementToEdit: movementToEdit,
    ),
  );
}

class _AddStockMovementSheet extends ConsumerStatefulWidget {
  const _AddStockMovementSheet({
    required this.itemId,
    required this.initialType,
    this.movementToEdit,
  });

  final String itemId;
  final String initialType;
  final StockMovementEntity? movementToEdit;

  @override
  ConsumerState<_AddStockMovementSheet> createState() => _AddStockMovementSheetState();
}

class _AddStockMovementSheetState extends ConsumerState<_AddStockMovementSheet> {
  final _formKey = GlobalKey<FormState>();
  final _qtyCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  late String _type;
  late DateTime _entryDate;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.movementToEdit != null) {
      final m = widget.movementToEdit!;
      _type = m.type;
      _qtyCtrl.text = m.quantity.toString();
      _descCtrl.text = m.description ?? '';
      _entryDate = m.entryDate;
    } else {
      _type = widget.initialType;
      _entryDate = DateTime.now();
    }
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  bool get _isIn => _type == 'in';
  Color get _accentColor => _isIn ? AppColors.incomeDark : AppColors.expenseDark;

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

    final quantity = double.tryParse(_qtyCtrl.text.trim()) ?? 0.0;

    Failure? failure;
    if (widget.movementToEdit != null) {
      failure = await ref.read(stockBookActionProvider.notifier).updateStockMovement(
            itemId: widget.itemId,
            movementId: widget.movementToEdit!.id,
            type: _type,
            quantity: quantity,
            description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
            entryDate: _entryDate,
          );
    } else {
      failure = await ref.read(stockBookActionProvider.notifier).addStockMovement(
            itemId: widget.itemId,
            type: _type,
            quantity: quantity,
            description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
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

                // Toggle In / Out
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'in',
                      label: Text('Stock In (+)'),
                      icon: Icon(Icons.add_rounded),
                    ),
                    ButtonSegment(
                      value: 'out',
                      label: Text('Stock Out (-)'),
                      icon: Icon(Icons.remove_rounded),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (val) {
                    setState(() => _type = val.first);
                  },
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: _accentColor,
                    selectedForegroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),

                // Quantity
                TextFormField(
                  controller: _qtyCtrl,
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
                    labelText: 'Quantity *',
                    hintText: '0.00',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Enter quantity';
                    final parsed = double.tryParse(v.trim());
                    if (parsed == null || parsed <= 0) return 'Enter a valid quantity greater than 0';
                    return null;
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
                    hintText: 'e.g. Received from Supplier / Issued to Site',
                    prefixIcon: Icon(Icons.notes_rounded),
                    alignLabelWithHint: true,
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
                      : Icon(_isIn ? Icons.add_rounded : Icons.remove_rounded),
                  label: Text(_isSubmitting ? 'Saving…' : (widget.movementToEdit != null ? 'Update Movement' : 'Save Movement')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
