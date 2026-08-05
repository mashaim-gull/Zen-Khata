/// party_ledger_screen.dart
///
/// Detail view for a single party — shows the balance hero card and a
/// chronological ledger of all transactions with per-row running balance.
///
/// Running balance convention:
///   openingBalance + Σ(credit amounts) − Σ(debit amounts)
///   Positive → party owes you  (green, receivable)
///   Negative → you owe party   (red,   payable)
///
/// Two FABs at the bottom:
///   • "You gave"  → debit  (opens AddTransactionSheet with type='debit')
///   • "You got"   → credit (opens AddTransactionSheet with type='credit')

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/party_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../providers/party_ledger_provider.dart';
import '../providers/party_action_provider.dart';
import '../widgets/transaction_list_item.dart';
import '../widgets/add_transaction_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/export_bottom_sheet.dart';
import '../../../../core/services/export_service.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/payment_reminder_provider.dart';

class PartyLedgerScreen extends ConsumerWidget {
  const PartyLedgerScreen({super.key, required this.partyId});

  final String partyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partyAsync = ref.watch(currentPartyProvider(partyId));
    final ledgerAsync = ref.watch(partyLedgerProvider(partyId));

    return Scaffold(
      // ── AppBar ─────────────────────────────────────────────────────────
      appBar: AppBar(
        title: partyAsync.when(
          data: (p) => Text(p?.name ?? 'Party'),
          loading: () => const SizedBox(
            width: 120,
            height: 16,
            child: LinearProgressIndicator(),
          ),
          error: (_, __) => const Text('Party'),
        ),
        actions: [
          IconButton(
            onPressed: () {
              final party = partyAsync.valueOrNull;
              final txns = ledgerAsync.valueOrNull;
              if (party != null && txns != null) {
                showExportBottomSheet(
                  context,
                  onExportPdf: () {
                    ref.read(exportServiceProvider).exportLedgerPdf(party, txns);
                  },
                  onExportExcel: () {
                    ref.read(exportServiceProvider).exportLedgerExcel(party, txns);
                  },
                );
              }
            },
            icon: const Icon(Icons.download_rounded),
            tooltip: 'Export',
          ),
          IconButton(
            onPressed: () =>
                ref.read(partyLedgerProvider(partyId).notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),

      // ── Body ───────────────────────────────────────────────────────────
      body: partyAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text(err.toString())),
        data: (party) {
          if (party == null) {
            return const Center(child: Text('Party not found.'));
          }
          return ledgerAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text(err.toString())),
            data: (transactions) =>
                _LedgerBody(party: party, transactions: transactions),
          );
        },
      ),

      // ── FABs ───────────────────────────────────────────────────────────
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: partyAsync.maybeWhen(
        data: (party) => party == null
            ? null
            : _LedgerFabs(party: party),
        orElse: () => null,
      ),
    );
  }
}

// ── Ledger body ───────────────────────────────────────────────────────────────

class _LedgerBody extends ConsumerStatefulWidget {
  const _LedgerBody({
    required this.party,
    required this.transactions,
  });

  final PartyEntity party;
  final List<TransactionEntity> transactions;

  @override
  ConsumerState<_LedgerBody> createState() => _LedgerBodyState();
}

class _LedgerBodyState extends ConsumerState<_LedgerBody> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  /// Compute running balance list for display.
  ///
  /// Transactions arrive ordered newest-first (from the datasource).
  /// We reverse them to compute cumulative balances oldest-first,
  /// then re-reverse so index 0 in [runningBalances] aligns with
  /// index 0 in [transactions] (most recent).
  List<double> _runningBalances() {
    if (widget.transactions.isEmpty) return [];

    // Oldest-first order
    final oldest = widget.transactions.reversed.toList();

    double running = widget.party.openingBalance;
    final balances = <double>[];
    for (final t in oldest) {
      if (t.type == 'credit') {
        running += t.amount;
      } else {
        running -= t.amount;
      }
      balances.add(running);
    }

    // Re-reverse to match newest-first display order
    return balances.reversed.toList();
  }

  @override
  Widget build(BuildContext context) {
    final allRunningBalances = _runningBalances();

    // Combine transaction and its original index/balance before filtering
    final List<_TxnWithBalance> combined = [];
    for (int i = 0; i < widget.transactions.length; i++) {
      combined.add(_TxnWithBalance(widget.transactions[i], allRunningBalances[i], i));
    }

    final q = _searchQuery.toLowerCase().trim();
    final filtered = q.isEmpty
        ? combined
        : combined.where((c) => (c.txn.description?.toLowerCase().contains(q) ?? false) || c.txn.amount.toString().contains(q)).toList();

    return RefreshIndicator(
      onRefresh: () async {}, // Handled by button
      child: CustomScrollView(
        slivers: [
          // ── Balance hero ──────────────────────────────────────────────
          SliverToBoxAdapter(
            child: _BalanceHero(party: widget.party)
                .animate()
                .fadeIn(duration: 350.ms)
                .slideY(begin: -0.1, duration: 350.ms),
          ),
          
          if (widget.transactions.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  controller: _searchCtrl,
                  decoration: InputDecoration(
                    hintText: 'Search transactions...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_rounded),
                            onPressed: () {
                              _searchCtrl.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v),
                ),
              ),
            ),

          // ── Section header ────────────────────────────────────────────
          if (widget.transactions.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'Transactions',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.grey500,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),

          // ── Transaction list ──────────────────────────────────────────
          if (widget.transactions.isEmpty)
            SliverFillRemaining(
              child: _EmptyLedgerState(party: widget.party),
            ),

          if (widget.transactions.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.only(bottom: 110),
              sliver: SliverList.builder(
                itemCount: filtered.length,
                itemBuilder: (context, idx) {
                  final item = filtered[idx];
                  final i = item.originalIndex;
                  return TransactionListItem(
                    transaction: item.txn,
                    runningBalance: item.balance,
                    isFirst: i == 0,
                    onEdit: () {
                      showAddTransactionSheet(
                        context,
                        partyId: widget.party.id,
                        partyType: widget.party.type,
                        transactionType: item.txn.type,
                        transactionToEdit: item.txn,
                      );
                    },
                    onDelete: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Delete Transaction'),
                          content: const Text('Are you sure you want to delete this transaction?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              style: TextButton.styleFrom(foregroundColor: AppColors.expense),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      );
                      if (confirm == true) {
                        final fail = await ref.read(partyActionProvider.notifier).softDeleteTransaction(item.txn.id);
                        if (fail != null && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fail.message), backgroundColor: AppColors.expense));
                        } else if (context.mounted) {
                          ref.read(partyLedgerProvider(widget.party.id).notifier).refresh();
                        }
                      }
                    },
                  )
                      .animate()
                      .fadeIn(delay: (i * 35).ms, duration: 250.ms)
                      .slideX(
                        begin: 0.04,
                        delay: (i * 35).ms,
                        duration: 250.ms,
                      );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _TxnWithBalance {
  final TransactionEntity txn;
  final double balance;
  final int originalIndex;

  _TxnWithBalance(this.txn, this.balance, this.originalIndex);
}

// ── Balance hero card ─────────────────────────────────────────────────────────

class _BalanceHero extends ConsumerWidget {
  const _BalanceHero({required this.party});

  final PartyEntity party;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final amtFmt = NumberFormat('#,##,##0.00', 'en_IN');
    final balance = party.balance;
    final isPositive = balance >= 0;
    final isZero = balance == 0;

    final gradient = isZero
        ? LinearGradient(colors: [AppColors.grey600, AppColors.grey500])
        : isPositive
            ? AppColors.incomeGradient
            : AppColors.expenseGradient;

    final statusText = isZero
        ? 'All Settled'
        : isPositive
            ? '${party.name.split(' ').first} will give'
            : 'You will give';

    final isCustomer = party.type == 'customer';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isPositive ? AppColors.income : AppColors.expense)
                .withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row: type badge + party name
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isCustomer
                          ? Icons.person_rounded
                          : Icons.storefront_rounded,
                      size: 13,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isCustomer ? 'Customer' : 'Supplier',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              if (party.phone != null && party.phone!.isNotEmpty) ...[
                const SizedBox(width: 8),
                Icon(Icons.phone_rounded, size: 13, color: Colors.white70),
                const SizedBox(width: 3),
                Text(
                  party.phone!,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),

          // Balance amount
          Text(
            'Rs. ${amtFmt.format(balance.abs())}',
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            statusText,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),

          // Opening balance note
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'Opening: Rs. ${amtFmt.format(party.openingBalance.abs())}  •  '
              '${party.openingBalance >= 0 ? "they owed you" : "you owed them"}',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Remind Button and Next Reminder
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: () {
                  final message = '''
Assalam-o-Alaikum,

This is a friendly reminder regarding your outstanding balance.

Customer:
${party.name}

Outstanding Amount:
Rs. ${amtFmt.format(balance.abs())}

Please clear the payment at your earliest convenience.

Thank you,
Zen Khata''';
                  Share.share(message, subject: 'Payment Reminder');
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                icon: const Icon(Icons.share_rounded, size: 14),
                label: const Text('Share'),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now().add(const Duration(days: 1)),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (date != null && context.mounted) {
                    ref.read(paymentReminderActionProvider.notifier).addReminder(
                          partyId: party.id,
                          businessId: party.businessId,
                          dueDate: date,
                          title: party.name,
                          message: 'Reminder to collect Rs. ${amtFmt.format(balance.abs())}',
                        );
                  }
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.2),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                icon: const Icon(Icons.notifications_active_rounded, size: 14),
                label: const Text('Schedule'),
              ),
              const Spacer(),
              ref.watch(paymentReminderListProvider(party.id)).maybeWhen(
                data: (reminders) {
                  if (reminders.isEmpty) return const SizedBox.shrink();
                  final next = reminders.first;
                  return Row(
                    children: [
                      const Icon(Icons.notifications_active_rounded, size: 14, color: Colors.white70),
                      const SizedBox(width: 4),
                      Text(
                        'Due: ${DateFormat('dd MMM').format(next.dueDate)}',
                        style: GoogleFonts.inter(fontSize: 12, color: Colors.white70),
                      ),
                    ],
                  );
                },
                orElse: () => const SizedBox.shrink(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Dual FABs ─────────────────────────────────────────────────────────────────

class _LedgerFabs extends StatelessWidget {
  const _LedgerFabs({required this.party});

  final PartyEntity party;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // "You gave" → debit
          Expanded(
            child: FloatingActionButton.extended(
              heroTag: 'ledger_debit_fab',
              onPressed: () => showAddTransactionSheet(
                context,
                partyId: party.id,
                partyType: party.type,
                transactionType: 'debit',
              ),
              backgroundColor: AppColors.expenseDark,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.arrow_upward_rounded),
              label: const Text('You Gave'),
            ),
          ),
          const SizedBox(width: 12),
          // "You got" → credit
          Expanded(
            child: FloatingActionButton.extended(
              heroTag: 'ledger_credit_fab',
              onPressed: () => showAddTransactionSheet(
                context,
                partyId: party.id,
                partyType: party.type,
                transactionType: 'credit',
              ),
              backgroundColor: AppColors.incomeDark,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.arrow_downward_rounded),
              label: const Text('You Got'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Empty ledger state ────────────────────────────────────────────────────────

class _EmptyLedgerState extends StatelessWidget {
  const _EmptyLedgerState({required this.party});

  final PartyEntity party;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.blueLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.receipt_long_rounded,
                size: 40,
                color: AppColors.blueMid,
              ),
            )
                .animate()
                .scale(duration: 400.ms, curve: Curves.elasticOut),
            const SizedBox(height: 20),
            Text(
              'No Transactions Yet',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Use the buttons below to record a payment or credit with ${party.name.split(' ').first}.',
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.grey500,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
