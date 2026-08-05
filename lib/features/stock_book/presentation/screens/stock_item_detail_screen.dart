library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_item_entity.dart';
import '../../domain/entities/stock_movement_entity.dart';
import '../providers/stock_item_movements_provider.dart';
import '../providers/stock_book_action_provider.dart';
import '../widgets/stock_movement_list_item.dart';
import '../widgets/add_stock_movement_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';

class StockItemDetailScreen extends ConsumerWidget {
  const StockItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemAsync = ref.watch(currentStockItemProvider(itemId));
    final movementsAsync = ref.watch(stockItemMovementsProvider(itemId));

    return Scaffold(
      appBar: AppBar(
        title: itemAsync.when(
          data: (item) => Text(item?.name ?? 'Item Details'),
          loading: () => const SizedBox(width: 80, height: 16, child: LinearProgressIndicator()),
          error: (_, __) => const Text('Item Details'),
        ),
        actions: [
          IconButton(
            onPressed: () => ref.read(stockItemMovementsProvider(itemId).notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: itemAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading item: $err')),
        data: (item) {
          if (item == null) {
            return const Center(child: Text('Item not found.'));
          }

          return movementsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error loading history: $err')),
            data: (movements) {
              return _StockDetailBody(item: item, movements: movements);
            },
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: itemAsync.maybeWhen(
        data: (item) => item != null ? _MovementFabs(item: item) : null,
        orElse: () => null,
      ),
    );
  }
}

class _StockDetailBody extends ConsumerWidget {
  const _StockDetailBody({
    required this.item,
    required this.movements,
  });

  final StockItemEntity item;
  final List<StockMovementEntity> movements;

  /// Calculate the running balance state oldest-first
  List<double> _calculateRunningBalances() {
    if (movements.isEmpty) return [];

    final oldest = movements.reversed.toList();
    double running = item.openingStock;
    final balances = <double>[];

    for (final m in oldest) {
      if (m.type == 'in') {
        running += m.quantity;
      } else {
        running -= m.quantity;
      }
      balances.add(running);
    }

    return balances.reversed.toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final runningBalances = _calculateRunningBalances();
    final isLowStock = item.lowStockThreshold > 0 && item.currentStock <= item.lowStockThreshold;

    return CustomScrollView(
      slivers: [
        // Balance Hero Card
        SliverToBoxAdapter(
          child: _StockHero(item: item, isLowStock: isLowStock)
              .animate()
              .fadeIn(duration: 350.ms)
              .slideY(begin: -0.1, duration: 350.ms),
        ),

        // Section Title
        if (movements.isNotEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                'Stock Ledger / History',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.grey500,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ),

        // Empty state
        if (movements.isEmpty)
          SliverFillRemaining(
            child: Center(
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
                        Icons.swap_vert_rounded,
                        size: 40,
                        color: AppColors.blueMid,
                      ),
                    ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                    const SizedBox(height: 20),
                    Text(
                      'No Stock Movements Yet',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Record Stock In / Stock Out items below to track changes and keep historical logs.',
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
            ),
          ),

        // Movements ledger list
        if (movements.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 110),
            sliver: SliverList.builder(
              itemCount: movements.length,
              itemBuilder: (context, i) {
                final m = movements[i];
                return StockMovementListItem(
                  movement: m,
                  runningStock: runningBalances[i],
                  unit: item.unit,
                  onEdit: () {
                    showAddStockMovementSheet(
                      context,
                      itemId: item.id,
                      initialType: m.type,
                      movementToEdit: m,
                    );
                  },
                  onDelete: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Delete Movement'),
                        content: const Text('Are you sure you want to delete this movement?'),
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
                      final fail = await ref.read(stockBookActionProvider.notifier).softDeleteStockMovement(
                        itemId: item.id,
                        movementId: m.id,
                      );
                      if (fail != null && context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fail.message), backgroundColor: AppColors.expense));
                      }
                    }
                  },
                )
                    .animate()
                    .fadeIn(delay: (i * 30).ms, duration: 250.ms)
                    .slideX(begin: 0.04, delay: (i * 30).ms, duration: 250.ms);
              },
            ),
          ),
      ],
    );
  }
}

class _StockHero extends StatelessWidget {
  const _StockHero({
    required this.item,
    required this.isLowStock,
  });

  final StockItemEntity item;
  final bool isLowStock;

  @override
  Widget build(BuildContext context) {
    final amtFmt = NumberFormat('#,##,##0.00', 'en_IN');

    final gradient = isLowStock
        ? AppColors.expenseGradient
        : LinearGradient(
            colors: [AppColors.blueMid, AppColors.blueMid.withValues(alpha: 0.75)],
          );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isLowStock ? AppColors.expense : AppColors.blueMid).withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Unit: ${item.unit}',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              const Spacer(),
              if (isLowStock)
                Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Low Stock Alert',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Balance / Stock
          Text(
            '${item.currentStock.toStringAsFixed(item.currentStock.truncateToDouble() == item.currentStock ? 0 : 2)} ${item.unit}',
            style: GoogleFonts.inter(
              fontSize: 36,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isLowStock ? 'Stock needs replenishment' : 'Current Stock available',
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),

          // Metadata summary strip
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Opening: ${item.openingStock.toStringAsFixed(0)} ${item.unit}',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white),
                ),
                Text(
                  'Cost: Rs. ${amtFmt.format(item.costPrice ?? 0)}',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white),
                ),
                Text(
                  'Sale: Rs. ${amtFmt.format(item.sellingPrice ?? 0)}',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MovementFabs extends StatelessWidget {
  const _MovementFabs({required this.item});

  final StockItemEntity item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Stock Out (-)
          Expanded(
            child: FloatingActionButton.extended(
              heroTag: 'stock_out_fab',
              onPressed: () => showAddStockMovementSheet(
                context,
                itemId: item.id,
                initialType: 'out',
              ),
              backgroundColor: AppColors.expenseDark,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.remove_rounded),
              label: const Text('Stock Out (-)'),
            ),
          ),
          const SizedBox(width: 12),
          // Stock In (+)
          Expanded(
            child: FloatingActionButton.extended(
              heroTag: 'stock_in_fab',
              onPressed: () => showAddStockMovementSheet(
                context,
                itemId: item.id,
                initialType: 'in',
              ),
              backgroundColor: AppColors.incomeDark,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Stock In (+)'),
            ),
          ),
        ],
      ),
    );
  }
}
