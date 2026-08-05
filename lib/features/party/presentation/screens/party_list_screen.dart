/// party_list_screen.dart
///
/// The main Party tab — shows a searchable, filterable list of all parties
/// (customers and suppliers) for the current business.
///
/// Layout (top → bottom):
///   1. PartySummaryHeader  — total receivable / payable
///   2. Search bar          — live filter by name or phone
///   3. Filter chips        — All / Customers / Suppliers
///   4. Party list          — animated ListView of PartyCard widgets
///   5. FAB                 — opens AddPartyBottomSheet

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/party_entity.dart';
import '../providers/party_list_provider.dart';
import '../providers/party_action_provider.dart';
import '../widgets/party_card.dart';
import '../widgets/party_summary_header.dart';
import '../widgets/add_party_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';

class PartyListScreen extends ConsumerStatefulWidget {
  const PartyListScreen({super.key});

  @override
  ConsumerState<PartyListScreen> createState() => _PartyListScreenState();
}

class _PartyListScreenState extends ConsumerState<PartyListScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String _filter = 'all'; // 'all' | 'customer' | 'supplier'

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<PartyEntity> _applyFilters(List<PartyEntity> all) {
    var list = all.where((p) => !p.isArchived).toList();

    // Type filter
    if (_filter != 'all') {
      list = list.where((p) => p.type == _filter).toList();
    }

    // Search filter
    final q = _searchQuery.toLowerCase().trim();
    if (q.isNotEmpty) {
      list = list.where((p) {
        return p.name.toLowerCase().contains(q) ||
            (p.phone?.contains(q) ?? false);
      }).toList();
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {

    final partiesAsync = ref.watch(partyListProvider);

    return Scaffold(
      // ── AppBar ─────────────────────────────────────────────────────────
      appBar: AppBar(
        title: const Text('Party'),
        actions: [
          IconButton(
            onPressed: () => ref.read(partyListProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),

      // ── Body ───────────────────────────────────────────────────────────
      body: partiesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => _ErrorState(
          message: err.toString(),
          onRetry: () => ref.read(partyListProvider.notifier).refresh(),
        ),
        data: (allParties) {
          final filtered = _applyFilters(allParties);

          return RefreshIndicator(
            onRefresh: () async =>
                ref.read(partyListProvider.notifier).refresh(),
            child: CustomScrollView(
              slivers: [
                // ── Summary header ─────────────────────────────────────
                SliverToBoxAdapter(
                  child: PartySummaryHeader(parties: allParties)
                      .animate()
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: -0.1, duration: 350.ms),
                ),

                // ── Search bar ─────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: TextField(
                      controller: _searchCtrl,
                      decoration: InputDecoration(
                        hintText: 'Search by name or phone…',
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

                // ── Filter chips ───────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Row(
                      children: [
                        _FilterChip(
                          label: 'All (${allParties.where((p) => !p.isArchived).length})',
                          isSelected: _filter == 'all',
                          onTap: () => setState(() => _filter = 'all'),
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label:
                              'Customers (${allParties.where((p) => p.type == 'customer' && !p.isArchived).length})',
                          isSelected: _filter == 'customer',
                          onTap: () =>
                              setState(() => _filter = 'customer'),
                        ),
                        const SizedBox(width: 8),
                        _FilterChip(
                          label:
                              'Suppliers (${allParties.where((p) => p.type == 'supplier' && !p.isArchived).length})',
                          isSelected: _filter == 'supplier',
                          onTap: () =>
                              setState(() => _filter = 'supplier'),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Empty state ─────────────────────────────────────────
                if (filtered.isEmpty)
                  SliverFillRemaining(
                    child: _searchQuery.isNotEmpty || _filter != 'all'
                        ? _NoResultsState(query: _searchQuery)
                        : _EmptyPartyState(
                            onAdd: () => showAddPartySheet(context),
                          ),
                  ),

                // ── Party list ──────────────────────────────────────────
                if (filtered.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 100, top: 4),
                    sliver: SliverList.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final party = filtered[i];
                        return PartyCard(
                          party: party,
                          onTap: () => context.push(
                            '/home/party/${party.id}',
                          ),
                          onEdit: () {
                            showAddPartySheet(context, partyToEdit: party);
                          },
                          onDelete: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Party'),
                                content: const Text('Are you sure you want to delete this party?'),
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
                              final fail = await ref.read(partyActionProvider.notifier).softDeleteParty(party.id);
                              if (fail != null && context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fail.message), backgroundColor: AppColors.expense));
                              } else if (context.mounted) {
                                ref.read(partyListProvider.notifier).refresh();
                              }
                            }
                          },
                        )
                            .animate()
                            .fadeIn(
                              delay: (i * 40).ms,
                              duration: 280.ms,
                            )
                            .slideX(
                              begin: 0.05,
                              delay: (i * 40).ms,
                              duration: 280.ms,
                            );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),

      // ── FAB ────────────────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddPartySheet(context),
        icon: const Icon(Icons.person_add_rounded),
        label: const Text('Add Party'),
        heroTag: 'add_party_fab',
      ),
    );
  }
}

// ── Filter chip ───────────────────────────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected
              ? cs.primaryContainer
              : (isDark ? AppColors.darkCard : Colors.white),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? cs.primary.withValues(alpha: 0.4)
                : (isDark
                    ? AppColors.darkDivider
                    : AppColors.grey200),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight:
                isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected
                ? cs.onPrimaryContainer
                : (isDark ? AppColors.grey400 : AppColors.grey600),
          ),
        ),
      ),
    );
  }
}

// ── Empty states ──────────────────────────────────────────────────────────────

class _EmptyPartyState extends StatelessWidget {
  const _EmptyPartyState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: cs.primaryContainer.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.people_rounded,
                size: 48,
                color: cs.primary,
              ),
            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
            const SizedBox(height: 24),
            Text(
              'No Parties Yet',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Add your first customer or supplier to start tracking balances.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.grey500,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.person_add_rounded),
              label: const Text('Add Your First Party'),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoResultsState extends StatelessWidget {
  const _NoResultsState({required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: AppColors.grey300,
            ),
            const SizedBox(height: 16),
            Text(
              query.isNotEmpty ? 'No results for "$query"' : 'No parties found',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different name or filter.',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.grey400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 56,
              color: AppColors.expense,
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load parties',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: GoogleFonts.inter(
                fontSize: 13,
                color: AppColors.grey400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
