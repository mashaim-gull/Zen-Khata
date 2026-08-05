library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/stock_item_entity.dart';
import '../providers/stock_book_action_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/error/failures.dart';

Future<void> showAddStockItemSheet(BuildContext context, {StockItemEntity? itemToEdit}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddStockItemSheet(itemToEdit: itemToEdit),
  );
}

class _AddStockItemSheet extends ConsumerStatefulWidget {
  const _AddStockItemSheet({this.itemToEdit});

  final StockItemEntity? itemToEdit;

  @override
  ConsumerState<_AddStockItemSheet> createState() => _AddStockItemSheetState();
}

class _AddStockItemSheetState extends ConsumerState<_AddStockItemSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _openingStockCtrl = TextEditingController(text: '0');
  final _minStockCtrl = TextEditingController(text: '0');
  final _costPriceCtrl = TextEditingController();
  final _sellingPriceCtrl = TextEditingController();

  String _unit = 'pcs';
  bool _isSubmitting = false;

  final List<String> _units = ['pcs', 'kg', 'g', 'L', 'mL', 'm', 'box', 'dozen'];

  @override
  void initState() {
    super.initState();
    if (widget.itemToEdit != null) {
      final t = widget.itemToEdit!;
      _nameCtrl.text = t.name;
      _openingStockCtrl.text = t.openingStock.toString();
      _minStockCtrl.text = t.lowStockThreshold.toString();
      _costPriceCtrl.text = t.costPrice?.toString() ?? '';
      _sellingPriceCtrl.text = t.sellingPrice?.toString() ?? '';
      _unit = _units.contains(t.unit) ? t.unit : 'pcs';
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _openingStockCtrl.dispose();
    _minStockCtrl.dispose();
    _costPriceCtrl.dispose();
    _sellingPriceCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final opening = double.tryParse(_openingStockCtrl.text.trim()) ?? 0.0;
    final minStock = double.tryParse(_minStockCtrl.text.trim()) ?? 0.0;
    final cost = double.tryParse(_costPriceCtrl.text.trim());
    final selling = double.tryParse(_sellingPriceCtrl.text.trim());

    Failure? failure;
    if (widget.itemToEdit != null) {
      failure = await ref.read(stockBookActionProvider.notifier).updateStockItem(
            id: widget.itemToEdit!.id,
            name: _nameCtrl.text.trim(),
            unit: _unit,
            lowStockThreshold: minStock,
            costPrice: cost,
            sellingPrice: selling,
          );
    } else {
      failure = await ref.read(stockBookActionProvider.notifier).addStockItem(
            name: _nameCtrl.text.trim(),
            unit: _unit,
            openingStock: opening,
            lowStockThreshold: minStock,
            costPrice: cost,
            sellingPrice: selling,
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

                Text(
                  widget.itemToEdit != null ? 'Edit Item' : 'Add New Item',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),

                // Name field
                TextFormField(
                  controller: _nameCtrl,
                  autofocus: true,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Item Name *',
                    prefixIcon: Icon(Icons.shopping_bag_outlined),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Enter item name';
                    return null;
                  },
                ),
                const SizedBox(height: 14),

                // Unit selection dropdown
                DropdownButtonFormField<String>(
                  initialValue: _unit,
                  decoration: const InputDecoration(
                    labelText: 'Measuring Unit *',
                    prefixIcon: Icon(Icons.scale_outlined),
                  ),
                  items: _units.map((u) {
                    return DropdownMenuItem(
                      value: u,
                      child: Text(u),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _unit = v);
                  },
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    // Opening Stock (disabled on edit because it breaks balance history logic, better to add adjustment)
                    Expanded(
                      child: TextFormField(
                        controller: _openingStockCtrl,
                        enabled: widget.itemToEdit == null,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Opening Stock',
                          hintText: '0',
                        ),
                        validator: (v) {
                          if (v != null && v.isNotEmpty) {
                            final parsed = double.tryParse(v.trim());
                            if (parsed == null || parsed < 0) return 'Invalid';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Low Stock Warning threshold
                    Expanded(
                      child: TextFormField(
                        controller: _minStockCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Low Stock Alert Qty',
                          hintText: '0',
                        ),
                        validator: (v) {
                          if (v != null && v.isNotEmpty) {
                            final parsed = double.tryParse(v.trim());
                            if (parsed == null || parsed < 0) return 'Invalid';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    // Cost Price
                    Expanded(
                      child: TextFormField(
                        controller: _costPriceCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Purchase Price (optional)',
                          prefixText: 'Rs. ',
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),

                    // Selling Price
                    Expanded(
                      child: TextFormField(
                        controller: _sellingPriceCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Sale Price (optional)',
                          prefixText: 'Rs. ',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                FilledButton(
                  onPressed: _isSubmitting ? null : _submit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(_isSubmitting ? 'Saving…' : (widget.itemToEdit != null ? 'Update Item' : 'Add Item')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
