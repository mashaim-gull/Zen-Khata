/// add_party_bottom_sheet.dart
///
/// Modal bottom sheet for creating a new party (Customer or Supplier).
///
/// Fields:
///   • Type toggle  — Customer / Supplier (SegmentedButton)
///   • Name         — required
///   • Phone        — optional
///   • Opening balance — optional (defaults 0)
///   • Balance direction — "they owe me" / "I owe them"

library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/party_entity.dart';
import '../providers/party_action_provider.dart';
import '../providers/party_list_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/error/failures.dart';

Future<void> showAddPartySheet(BuildContext context, {PartyEntity? partyToEdit}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddPartySheet(partyToEdit: partyToEdit),
  );
}

class _AddPartySheet extends ConsumerStatefulWidget {
  const _AddPartySheet({this.partyToEdit});
  final PartyEntity? partyToEdit;

  @override
  ConsumerState<_AddPartySheet> createState() => _AddPartySheetState();
}

class _AddPartySheetState extends ConsumerState<_AddPartySheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _balanceCtrl = TextEditingController();

  String _type = 'customer'; // 'customer' | 'supplier'
  bool _theyOweMe = true; // true = positive opening balance, false = negative
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    if (widget.partyToEdit != null) {
      final p = widget.partyToEdit!;
      _nameCtrl.text = p.name;
      _phoneCtrl.text = p.phone ?? '';
      _type = p.type;
      _balanceCtrl.text = p.openingBalance.abs().toStringAsFixed(2);
      _theyOweMe = p.openingBalance >= 0;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _balanceCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final rawBalance = double.tryParse(
          _balanceCtrl.text.trim().replaceAll(',', ''),
        ) ??
        0.0;
    final openingBalance = _theyOweMe ? rawBalance : -rawBalance;

    Failure? failure;
    if (widget.partyToEdit != null) {
      failure = await ref.read(partyActionProvider.notifier).updateParty(
            id: widget.partyToEdit!.id,
            name: _nameCtrl.text.trim(),
            type: _type,
            phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
          );
    } else {
      failure = await ref.read(partyActionProvider.notifier).addParty(
            name: _nameCtrl.text.trim(),
            type: _type,
            phone: _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
            openingBalance: openingBalance,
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

    // Refresh the list and close the sheet.
    ref.read(partyListProvider.notifier).refresh();
    Navigator.of(context).pop();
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
                // ── Sheet handle ──────────────────────────────────────────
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

                // ── Title ─────────────────────────────────────────────────
                Text(
                  widget.partyToEdit != null ? 'Edit Party' : 'Add Party',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  'Add a customer or supplier to your ledger',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.grey500,
                  ),
                ),
                const SizedBox(height: 20),

                // ── Type toggle ───────────────────────────────────────────
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'customer',
                      label: Text('Customer'),
                      icon: Icon(Icons.person_rounded),
                    ),
                    ButtonSegment(
                      value: 'supplier',
                      label: Text('Supplier'),
                      icon: Icon(Icons.storefront_rounded),
                    ),
                  ],
                  selected: {_type},
                  onSelectionChanged: (s) =>
                      setState(() => _type = s.first),
                  style: ButtonStyle(
                    textStyle: WidgetStateProperty.all(
                      GoogleFonts.inter(
                          fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // ── Name ──────────────────────────────────────────────────
                TextFormField(
                  controller: _nameCtrl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Name *',
                    hintText: 'e.g. Ahmed Khan',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Name is required' : null,
                ),
                const SizedBox(height: 14),

                // ── Phone ─────────────────────────────────────────────────
                TextFormField(
                  controller: _phoneCtrl,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Phone (optional)',
                    hintText: '03001234567',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),
                const SizedBox(height: 14),

                // ── Opening balance ───────────────────────────────────────
                TextFormField(
                  controller: _balanceCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'Opening Balance (optional)',
                    hintText: '0.00',
                    prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                    prefixText: 'Rs. ',
                  ),
                ),
                const SizedBox(height: 10),

                // ── Balance direction toggle ───────────────────────────────
                Row(
                  children: [
                    Expanded(
                      child: _BalanceDirectionTile(
                        label: 'They owe me',
                        sublabel: 'Opening receivable',
                        icon: Icons.arrow_downward_rounded,
                        isSelected: _theyOweMe,
                        color: AppColors.incomeDark,
                        onTap: () => setState(() => _theyOweMe = true),
                        isDark: isDark,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _BalanceDirectionTile(
                        label: 'I owe them',
                        sublabel: 'Opening payable',
                        icon: Icons.arrow_upward_rounded,
                        isSelected: !_theyOweMe,
                        color: AppColors.expenseDark,
                        onTap: () => setState(() => _theyOweMe = false),
                        isDark: isDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // ── Submit ────────────────────────────────────────────────
                FilledButton.icon(
                  onPressed: _isSubmitting ? null : _submit,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_rounded),
                  label:
                      Text(_isSubmitting ? 'Saving…' : (widget.partyToEdit != null ? 'Update Party' : 'Add Party')),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BalanceDirectionTile extends StatelessWidget {
  const _BalanceDirectionTile({
    required this.label,
    required this.sublabel,
    required this.icon,
    required this.isSelected,
    required this.color,
    required this.onTap,
    required this.isDark,
  });

  final String label;
  final String sublabel;
  final IconData icon;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final borderColor = isSelected ? color : (isDark ? AppColors.darkDivider : AppColors.grey200);
    final bgColor = isSelected
        ? color.withValues(alpha: isDark ? 0.18 : 0.08)
        : (isDark ? AppColors.darkCard : Colors.white);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: isSelected ? color : AppColors.grey400),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? color : AppColors.grey600,
                    ),
                  ),
                  Text(
                    sublabel,
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      color: AppColors.grey400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
