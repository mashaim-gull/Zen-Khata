import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/storage/hive_service.dart';
import '../../domain/entities/bank_account_entity.dart';
import '../../domain/helpers/qr_payload_generator.dart';
import '../providers/bank_list_provider.dart';
import '../providers/bank_action_provider.dart';
import '../widgets/add_bank_bottom_sheet.dart';
import '../widgets/qr_generator_sheet.dart';

class PaymentsScreen extends ConsumerStatefulWidget {
  const PaymentsScreen({super.key});

  @override
  ConsumerState<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends ConsumerState<PaymentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // QR Form Controllers
  final _qrFormKey = GlobalKey<FormState>();
  final _payeeIdController = TextEditingController();
  final _payeeNameController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  String _selectedRail = 'raast'; // Default to Raast for Pakistan localization

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Pre-populate QR Generator form fields from Hive settings cache
    _selectedRail = HiveService.getSetting<String>('last_payee_rail', defaultValue: 'raast');
    _payeeIdController.text = HiveService.getSetting<String>('last_payee_id', defaultValue: '');
    _payeeNameController.text = HiveService.getSetting<String>('last_payee_name', defaultValue: '');
  }

  @override
  void dispose() {
    _tabController.dispose();
    _payeeIdController.dispose();
    _payeeNameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _savePayeeToCache() {
    HiveService.saveSetting('last_payee_rail', _selectedRail);
    HiveService.saveSetting('last_payee_id', _payeeIdController.text.trim());
    HiveService.saveSetting('last_payee_name', _payeeNameController.text.trim());
  }

  void _generateQR() {
    if (!_qrFormKey.currentState!.validate()) return;

    _savePayeeToCache();

    final payeeId = _payeeIdController.text.trim();
    final payeeName = _payeeNameController.text.trim();
    final amount = double.tryParse(_amountController.text.trim()) ?? 0.0;
    final note = _noteController.text.trim();

    final qrPayload = QrPayloadGenerator.generate(
      rail: _selectedRail,
      payeeId: payeeId,
      payeeName: payeeName,
      amount: amount,
      note: note,
    );

    QrGeneratorSheet.show(
      context: context,
      qrPayload: qrPayload,
      payeeName: payeeName,
      rail: _selectedRail,
      amount: amount,
      note: note,
    );
  }

  Future<void> _deleteBank(BankAccountEntity bank) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Bank Ledger?'),
        content: Text('Are you sure you want to delete ${bank.bankName} ledger? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final failure = await ref.read(bankActionProvider.notifier).deleteBankAccount(bank.id);
      if (mounted) {
        if (failure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to delete: ${failure.message}')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Bank ledger deleted successfully.')),
          );
        }
      }
    }
  }

  Future<void> _editBalance(BankAccountEntity bank) async {
    final controller = TextEditingController(text: bank.balance.toStringAsFixed(2));
    final formKey = GlobalKey<FormState>();

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return AlertDialog(
          title: const Text('Adjust Bank Balance'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Warning Alert Panel
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.colorScheme.error.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.warning_amber_rounded, color: theme.colorScheme.error, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'This is an administrative override. Adjusting this balance does not record a Cash Book entry.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onErrorContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Current Balance',
                    prefixText: 'Rs. ',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Enter balance';
                    if (double.tryParse(v.trim()) == null) return 'Enter valid amount';
                    return null;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.of(context).pop(true);
                }
              },
              child: const Text('Save Override'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      final newBalance = double.parse(controller.text.trim());
      final failure = await ref
          .read(bankActionProvider.notifier)
          .updateBankBalance(id: bank.id, newBalance: newBalance);

      if (mounted) {
        if (failure != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to update: ${failure.message}')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Balance adjusted successfully.')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final banksAsync = ref.watch(bankListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payments & Bank Ledgers'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.account_balance_rounded), text: 'Bank Ledgers'),
            Tab(icon: Icon(Icons.qr_code_2_rounded), text: 'QR Payment Request'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ── TAB 1: Bank Accounts List ──
          banksAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error loading banks: $err')),
            data: (banks) {
              if (banks.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.account_balance_outlined,
                        size: 72,
                        color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No Bank Accounts Registered',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Register your bank ledgers to monitor balances.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: () => AddBankBottomSheet.show(context),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Add Bank Account'),
                      ),
                    ],
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: banks.length,
                itemBuilder: (context, index) {
                  final bank = banks[index];
                  // Alternating premium debit-card styled layouts
                  final isEven = index % 2 == 0;
                  final cardBg = isEven
                      ? theme.colorScheme.primaryContainer
                      : theme.colorScheme.secondaryContainer;
                  final cardFg = isEven
                      ? theme.colorScheme.onPrimaryContainer
                      : theme.colorScheme.onSecondaryContainer;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 14),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      color: cardBg,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      bank.bankName,
                                      style: theme.textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: cardFg,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      bank.branch,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: cardFg.withValues(alpha: 0.8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                iconColor: cardFg,
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    _editBalance(bank);
                                  } else if (value == 'delete') {
                                    _deleteBank(bank);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit_rounded, size: 18),
                                        SizedBox(width: 8),
                                        Text('Adjust Balance'),
                                      ],
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete_rounded, size: 18, color: Colors.red),
                                        SizedBox(width: 8),
                                        Text('Delete', style: TextStyle(color: Colors.red)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'LEDGER BALANCE',
                                    style: TextStyle(
                                      fontSize: 10,
                                      letterSpacing: 1.2,
                                      fontWeight: FontWeight.bold,
                                      color: cardFg.withValues(alpha: 0.6),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Rs. ${bank.balance.toStringAsFixed(2)}',
                                    style: theme.textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: cardFg,
                                    ),
                                  ),
                                ],
                              ),
                              Icon(
                                Icons.credit_card_rounded,
                                size: 40,
                                color: cardFg.withValues(alpha: 0.15),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),

          // ── TAB 2: QR Payment Generator Form ──
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _qrFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Generate Payment Request QR',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Select payment channel to format QR payload.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Rail Selector Dropdown
                      DropdownButtonFormField<String>(
                        initialValue: _selectedRail,
                        decoration: const InputDecoration(
                          labelText: 'Payment Rail / Channel *',
                          prefixIcon: Icon(Icons.payments_rounded),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'raast', child: Text('Raast ID / IBAN (PK)')),
                          DropdownMenuItem(value: 'easypaisa', child: Text('Easypaisa (PK)')),
                          DropdownMenuItem(value: 'jazzcash', child: Text('JazzCash (PK)')),
                          DropdownMenuItem(value: 'upi', child: Text('UPI VPA / ID (IN)')),
                        ],
                        onChanged: (v) {
                          if (v != null) {
                            setState(() => _selectedRail = v);
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Payee ID Text Input
                      TextFormField(
                        controller: _payeeIdController,
                        decoration: InputDecoration(
                          labelText: _selectedRail == 'upi'
                              ? 'UPI VPA ID *'
                              : _selectedRail == 'raast'
                                  ? 'Mobile Number / IBAN *'
                                  : 'Wallet Mobile Number *',
                          hintText: _selectedRail == 'upi'
                              ? 'e.g. merchant@ybl'
                              : _selectedRail == 'raast'
                                  ? 'e.g. 03001234567 or PK00RAAST...'
                                  : 'e.g. 03001234567',
                          prefixIcon: const Icon(Icons.qr_code_scanner_rounded),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter receiver details';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Payee Name Text Input
                      TextFormField(
                        controller: _payeeNameController,
                        decoration: const InputDecoration(
                          labelText: 'Merchant/Payee Name *',
                          hintText: 'e.g. Alpha Bakers',
                          prefixIcon: Icon(Icons.person_rounded),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Please enter merchant name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Request Amount (Optional)
                      TextFormField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Request Amount (Optional)',
                          hintText: '0.00',
                          prefixText: 'Rs. ',
                          prefixIcon: Icon(Icons.monetization_on_rounded),
                        ),
                        validator: (v) {
                          if (v != null && v.trim().isNotEmpty) {
                            if (double.tryParse(v.trim()) == null) {
                              return 'Enter valid amount';
                            }
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Description/Note (Optional)
                      TextFormField(
                        controller: _noteController,
                        decoration: const InputDecoration(
                          labelText: 'Note / Description (Optional)',
                          hintText: 'e.g. Order #402',
                          prefixIcon: Icon(Icons.description_rounded),
                        ),
                      ),
                      const SizedBox(height: 32),

                      FilledButton.icon(
                        onPressed: _generateQR,
                        icon: const Icon(Icons.qr_code_rounded),
                        label: const Text('Generate Request QR'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _tabController.index == 0
          ? FloatingActionButton(
              onPressed: () => AddBankBottomSheet.show(context),
              child: const Icon(Icons.add_rounded),
            )
          : null,
    );
  }
}
