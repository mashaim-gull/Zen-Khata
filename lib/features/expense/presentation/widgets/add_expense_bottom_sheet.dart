library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/error/failures.dart';
import '../providers/expense_list_provider.dart';
import '../providers/expense_action_provider.dart';
import '../../domain/entities/expense_entity.dart';
import '../../../../core/theme/app_colors.dart';

class AddExpenseBottomSheet extends ConsumerStatefulWidget {
  const AddExpenseBottomSheet({
    super.key,
    this.expenseToEdit,
  });

  final ExpenseEntity? expenseToEdit;

  @override
  ConsumerState<AddExpenseBottomSheet> createState() => _AddExpenseBottomSheetState();
}

class _AddExpenseBottomSheetState extends ConsumerState<AddExpenseBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amountCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  String? _selectedCategoryId;
  DateTime _expenseDate = DateTime.now();
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.expenseToEdit != null) {
      _selectedCategoryId = widget.expenseToEdit!.categoryId;
      _amountCtrl.text = widget.expenseToEdit!.amount.toString();
      _descCtrl.text = widget.expenseToEdit!.description ?? '';
      _expenseDate = widget.expenseToEdit!.expenseDate;
    }
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectExpenseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _expenseDate = picked);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategoryId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category'), backgroundColor: AppColors.expense),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final amount = double.tryParse(_amountCtrl.text.trim()) ?? 0;
    final desc = _descCtrl.text.trim();

    Failure? failure;
    if (widget.expenseToEdit != null) {
      failure = await ref.read(expenseActionProvider.notifier).updateExpense(
            existingExpense: widget.expenseToEdit!,
            categoryId: _selectedCategoryId!,
            amount: amount,
            description: desc.isEmpty ? null : desc,
            expenseDate: _expenseDate,
          );
    } else {
      failure = await ref.read(expenseActionProvider.notifier).createExpense(
            categoryId: _selectedCategoryId!,
            amount: amount,
            description: desc.isEmpty ? null : desc,
            expenseDate: _expenseDate,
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
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final dateFmt = DateFormat('dd MMM yyyy');
    final categoriesAsync = ref.watch(expenseCategoriesProvider);

    return Padding(
      padding: EdgeInsets.only(bottom: viewInsets.bottom),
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
                    color: AppColors.grey200,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                widget.expenseToEdit != null ? 'Edit Expense' : 'Record Expense',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),

              // Category dropdown selector
              categoriesAsync.when(
                loading: () => const Center(child: LinearProgressIndicator()),
                error: (err, _) => Text('Failed to load categories: $err'),
                data: (categories) {
                  return DropdownButtonFormField<String>(
                    initialValue: _selectedCategoryId,
                    hint: const Text('Select Expense Category *'),
                    items: categories.map((c) {
                      return DropdownMenuItem(
                        value: c.id,
                        child: Text(c.name),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => _selectedCategoryId = v),
                    validator: (v) => v == null ? 'Please select category' : null,
                  );
                },
              ),
              const SizedBox(height: 12),

              // Amount
              TextFormField(
                controller: _amountCtrl,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Amount Spent *',
                  prefixText: 'Rs. ',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter amount';
                  final val = double.tryParse(v.trim());
                  if (val == null || val <= 0) return 'Invalid amount';
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Expense Date
              GestureDetector(
                onTap: _selectExpenseDate,
                child: AbsorbPointer(
                  child: TextFormField(
                    readOnly: true,
                    controller: TextEditingController(
                      text: dateFmt.format(_expenseDate),
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Expense Date',
                      suffixIcon: Icon(Icons.calendar_today_outlined, size: 18),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Description Notes
              TextFormField(
                controller: _descCtrl,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  prefixIcon: Icon(Icons.description_outlined),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 24),

              // Submit Button
              FilledButton(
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
                    : Text(widget.expenseToEdit != null ? 'Update Expense' : 'Add Expense'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
