library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../core/error/failures.dart';

import '../../../party/presentation/providers/party_list_provider.dart';
import '../providers/bills_action_provider.dart';
import '../../../../core/theme/app_colors.dart';

import '../../domain/entities/bill_entity.dart';
import '../../domain/entities/bill_item_entity.dart';

class AddBillScreen extends ConsumerStatefulWidget {
  const AddBillScreen({
    super.key,
    this.billToEdit,
    this.billItemsToEdit,
  });

  final BillEntity? billToEdit;
  final List<BillItemEntity>? billItemsToEdit;

  @override
  ConsumerState<AddBillScreen> createState() => _AddBillScreenState();
}

class _AddBillScreenState extends ConsumerState<AddBillScreen> {
  final _formKey = GlobalKey<FormState>();
  final _billNumCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _amountPaidCtrl = TextEditingController(text: '0');

  String? _selectedPartyId;
  late DateTime _dueDate;
  final List<Map<String, dynamic>> _items = [];
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.billToEdit != null) {
      final bill = widget.billToEdit!;
      _selectedPartyId = bill.partyId;
      _billNumCtrl.text = bill.billNumber;
      _notesCtrl.text = bill.notes ?? '';
      _amountPaidCtrl.text = bill.amountPaid.toString();
      _dueDate = bill.dueDate;

      if (widget.billItemsToEdit != null && widget.billItemsToEdit!.isNotEmpty) {
        for (final item in widget.billItemsToEdit!) {
          _items.add({
            'id': item.id,
            'descCtrl': TextEditingController(text: item.description),
            'qtyCtrl': TextEditingController(text: item.quantity.toString()),
            'priceCtrl': TextEditingController(text: item.unitPrice.toString()),
          });
        }
      } else {
        _addItemRow();
      }
    } else {
      _dueDate = DateTime.now().add(const Duration(days: 15)); // default 15 days credit
      _addItemRow(); // Start with one empty item row
    }
  }

  @override
  void dispose() {
    _billNumCtrl.dispose();
    _notesCtrl.dispose();
    _amountPaidCtrl.dispose();
    for (final item in _items) {
      (item['descCtrl'] as TextEditingController).dispose();
      (item['qtyCtrl'] as TextEditingController).dispose();
      (item['priceCtrl'] as TextEditingController).dispose();
    }
    super.dispose();
  }

  void _addItemRow() {
    setState(() {
      _items.add({
        'descCtrl': TextEditingController(),
        'qtyCtrl': TextEditingController(text: '1'),
        'priceCtrl': TextEditingController(text: '0'),
      });
    });
  }

  void _removeItemRow(int index) {
    if (_items.length <= 1) return;
    setState(() {
      final removed = _items.removeAt(index);
      (removed['descCtrl'] as TextEditingController).dispose();
      (removed['qtyCtrl'] as TextEditingController).dispose();
      (removed['priceCtrl'] as TextEditingController).dispose();
    });
  }

  double get _totalAmount {
    double sum = 0;
    for (final item in _items) {
      final qty = double.tryParse((item['qtyCtrl'] as TextEditingController).text.trim()) ?? 0;
      final price = double.tryParse((item['priceCtrl'] as TextEditingController).text.trim()) ?? 0;
      sum += qty * price;
    }
    return sum;
  }

  Future<void> _selectDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedPartyId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a party'), backgroundColor: AppColors.expense),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final List<Map<String, dynamic>> itemsPayload = [];
    for (final item in _items) {
      final desc = (item['descCtrl'] as TextEditingController).text.trim();
      final qty = double.tryParse((item['qtyCtrl'] as TextEditingController).text.trim()) ?? 0;
      final price = double.tryParse((item['priceCtrl'] as TextEditingController).text.trim()) ?? 0;
      
      itemsPayload.add({
        'id': item['id'], // may be null if it's a newly added row
        'description': desc,
        'quantity': qty,
        'unitPrice': price,
      });
    }

    final total = _totalAmount;
    final paid = double.tryParse(_amountPaidCtrl.text.trim()) ?? 0;

    Failure? failure;
    if (widget.billToEdit != null) {
      failure = await ref.read(billsActionProvider.notifier).updateBill(
            existingBill: widget.billToEdit!,
            billNumber: _billNumCtrl.text.trim(),
            partyId: _selectedPartyId!,
            dueDate: _dueDate,
            notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
            amount: total,
            amountPaid: paid,
            itemsList: itemsPayload,
          );
    } else {
      failure = await ref.read(billsActionProvider.notifier).createBill(
            billNumber: _billNumCtrl.text.trim(),
            partyId: _selectedPartyId!,
            dueDate: _dueDate,
            notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
            amount: total,
            amountPaid: paid,
            itemsList: itemsPayload,
          );
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (failure != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failure.message), backgroundColor: AppColors.expense),
      );
      return;
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateFmt = DateFormat('dd MMM yyyy');
    final partiesAsync = ref.watch(partyListProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.billToEdit != null ? 'Edit Bill' : 'New Invoice / Bill'),
      ),
      body: partiesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (parties) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Party Dropdown selector
                        DropdownButtonFormField<String>(
                          initialValue: _selectedPartyId,
                          hint: const Text('Select Party *'),
                          items: parties.map((p) {
                            return DropdownMenuItem(
                              value: p.id,
                              child: Text(p.name),
                            );
                          }).toList(),
                          onChanged: (v) => setState(() => _selectedPartyId = v),
                          validator: (v) => v == null ? 'Please select a party' : null,
                        ),
                        const SizedBox(height: 14),

                        Row(
                          children: [
                            // Bill Number
                            Expanded(
                              child: TextFormField(
                                controller: _billNumCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Bill Number *',
                                  hintText: 'e.g. INV-100',
                                ),
                                validator: (v) =>
                                    v == null || v.trim().isEmpty ? 'Enter bill number' : null,
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Due Date
                            Expanded(
                              child: GestureDetector(
                                onTap: _selectDueDate,
                                child: AbsorbPointer(
                                  child: TextFormField(
                                    readOnly: true,
                                    controller: TextEditingController(
                                      text: dateFmt.format(_dueDate),
                                    ),
                                    decoration: const InputDecoration(
                                      labelText: 'Due Date',
                                      suffixIcon: Icon(Icons.calendar_today_outlined, size: 18),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Section Title: Items List
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Line Items',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            TextButton.icon(
                              onPressed: _addItemRow,
                              icon: const Icon(Icons.add_rounded, size: 18),
                              label: const Text('Add Row'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),

                        // Dynamic Item rows
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _items.length,
                          itemBuilder: (context, index) {
                            final item = _items[index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.darkCard : AppColors.grey50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isDark ? AppColors.darkDivider : AppColors.grey200,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: item['descCtrl'] as TextEditingController,
                                          textCapitalization: TextCapitalization.sentences,
                                          decoration: const InputDecoration(
                                            labelText: 'Item Description *',
                                            hintText: 'e.g. Concrete bags / Design services',
                                            isDense: true,
                                          ),
                                          validator: (v) =>
                                              v == null || v.trim().isEmpty ? 'Enter description' : null,
                                        ),
                                      ),
                                      if (_items.length > 1)
                                        IconButton(
                                          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.expense),
                                          onPressed: () => _removeItemRow(index),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: TextFormField(
                                          controller: item['qtyCtrl'] as TextEditingController,
                                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                                          ],
                                          decoration: const InputDecoration(
                                            labelText: 'Qty *',
                                            isDense: true,
                                          ),
                                          onChanged: (_) => setState(() {}),
                                          validator: (v) {
                                            if (v == null || v.isEmpty) return 'Qty';
                                            final val = double.tryParse(v);
                                            if (val == null || val <= 0) return 'Invalid';
                                            return null;
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: TextFormField(
                                          controller: item['priceCtrl'] as TextEditingController,
                                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                          inputFormatters: [
                                            FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                                          ],
                                          decoration: const InputDecoration(
                                            labelText: 'Unit Price *',
                                            prefixText: 'Rs. ',
                                            isDense: true,
                                          ),
                                          onChanged: (_) => setState(() {}),
                                          validator: (v) {
                                            if (v == null || v.isEmpty) return 'Price';
                                            final val = double.tryParse(v);
                                            if (val == null || val < 0) return 'Invalid';
                                            return null;
                                          },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: ValueListenableBuilder<TextEditingValue>(
                                          valueListenable: item['qtyCtrl'] as TextEditingController,
                                          builder: (context, qtyVal, _) {
                                            return ValueListenableBuilder<TextEditingValue>(
                                              valueListenable: item['priceCtrl'] as TextEditingController,
                                              builder: (context, priceVal, _) {
                                                final qty = double.tryParse(qtyVal.text) ?? 0.0;
                                                final price = double.tryParse(priceVal.text) ?? 0.0;
                                                final total = qty * price;
                                                return Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      'Subtotal',
                                                      style: GoogleFonts.inter(fontSize: 10, color: AppColors.grey400),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      'Rs. ${total.toStringAsFixed(2)}',
                                                      style: GoogleFonts.inter(
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w700,
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 14),

                        // General Notes
                        TextFormField(
                          controller: _notesCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Notes (optional)',
                            prefixIcon: Icon(Icons.notes_rounded),
                          ),
                          maxLines: 2,
                        ),
                        const SizedBox(height: 14),

                        // Amount Paid upfront
                        TextFormField(
                          controller: _amountPaidCtrl,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Amount Paid (Upfront)',
                            prefixText: 'Rs. ',
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) return null;
                            final val = double.tryParse(v.trim());
                            if (val == null || val < 0) return 'Invalid';
                            if (val > _totalAmount) return 'Cannot exceed total amount';
                            return null;
                          },
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),

                // Sticky Bottom Summary strip and Submit Button
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    border: Border(
                      top: BorderSide(
                        color: isDark ? AppColors.darkDivider : AppColors.grey200,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Grand Total',
                            style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey500),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Rs. ${_totalAmount.toStringAsFixed(2)}',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: FilledButton(
                          onPressed: _isSubmitting ? null : _submit,
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(widget.billToEdit != null ? 'Update Bill' : 'Create Bill'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
