import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../cash_book/presentation/providers/cash_book_list_provider.dart';
import '../../../../routing/route_names.dart';
import '../../../../shared/widgets/zenvyro_footer.dart';
import '../../../../shared/widgets/export_bottom_sheet.dart';
import '../../../../core/services/export_service.dart';
import '../../domain/entities/activity_log_item.dart';
import '../providers/dashboard_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  String _reportType = 'Daily'; // 'Daily', 'Weekly', 'Monthly'

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statsAsync = ref.watch(dashboardDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(
              Icons.account_balance_wallet_rounded,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 8),
            const Text('Business Dashboard'),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              final stats = statsAsync.valueOrNull;
              if (stats != null) {
                showExportBottomSheet(
                  context,
                  onExportPdf: () {
                    ref.read(exportServiceProvider).exportDashboardReportPdf(
                      _reportType, 0.0, stats.totalReceivable, stats.totalPayable, stats.netCashBalance
                    );
                  },
                  onExportExcel: () {
                    ref.read(exportServiceProvider).exportDashboardReportExcel(
                      _reportType, 0.0, stats.totalReceivable, stats.totalPayable, stats.netCashBalance
                    );
                  },
                );
              }
            },
            icon: const Icon(Icons.download_rounded),
            tooltip: 'Export Report',
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              ref.invalidate(dashboardDataProvider);
            },
          ),
        ],
      ),
      body: statsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline_rounded, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error loading dashboard', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(err.toString(), textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
        data: (stats) {
          // Process graph data: last 7 days of cash inflow vs outflow
          final graphData = _prepareGraphData(ref);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── 1. Financial Cards Header (Receivables, Payables, Cash) ──
                _buildSummaryCards(context, stats),
                const SizedBox(height: 20),

                // ── 2. Cash Flow Analytics Chart ──
                _buildChartSection(context, graphData),
                const SizedBox(height: 20),

                // ── 3. Low Stock Alert panel ──
                _buildLowStockPanel(context, stats),
                const SizedBox(height: 20),

                // ── 4. Chronological Activity Log feed ──
                _buildActivityFeed(context, stats),
                const SizedBox(height: 30),
                const Center(child: ZenvyroFooter()),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Header Summary Widgets ──
  Widget _buildSummaryCards(BuildContext context, DashboardStats stats) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Cash book balance row
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cash Book Net Balance',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Rs. ${stats.netCashBalance.toStringAsFixed(2)}',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: stats.netCashBalance >= 0 ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  child: Icon(
                    Icons.account_balance_wallet_rounded,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Receivable vs Payable split row
        Row(
          children: [
            Expanded(
              child: Card(
                elevation: 1,
                color: Colors.green.shade50.withValues(alpha: 0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.green.shade100, width: 0.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Receivable',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Rs. ${stats.totalReceivable.toStringAsFixed(2)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Card(
                elevation: 1,
                color: Colors.amber.shade50.withValues(alpha: 0.4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.amber.shade100, width: 0.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Payable',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.amber.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Rs. ${stats.totalPayable.toStringAsFixed(2)}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Cash Flow Bar Chart Widget ──
  Widget _buildChartSection(BuildContext context, _ChartData graphData) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 8,
              runSpacing: 8,
              children: [
                Text(
                  'Cash Flow Trends',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'Daily',
                      label: Text('Daily', style: TextStyle(fontSize: 10)),
                    ),
                    ButtonSegment(
                      value: 'Weekly',
                      label: Text('Weekly', style: TextStyle(fontSize: 10)),
                    ),
                    ButtonSegment(
                      value: 'Monthly',
                      label: Text('Monthly', style: TextStyle(fontSize: 10)),
                    ),
                  ],
                  selected: {_reportType},
                  onSelectionChanged: (set) {
                    setState(() => _reportType = set.first);
                  },
                  showSelectedIcon: false,
                  style: SegmentedButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    minimumSize: const Size(0, 32),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: graphData.bars.isEmpty
                  ? const Center(child: Text('No transaction history for chart.'))
                  : BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: graphData.maxY * 1.15,
                        barTouchData: BarTouchData(
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipColor: (_) => theme.colorScheme.surfaceContainerHighest,
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                '${rodIndex == 0 ? "Inflow" : "Outflow"}\nRs. ${rod.toY.toStringAsFixed(0)}',
                                theme.textTheme.bodySmall!.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                final idx = value.toInt();
                                if (idx >= 0 && idx < graphData.labels.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      graphData.labels[idx],
                                      style: theme.textTheme.bodySmall?.copyWith(fontSize: 9),
                                    ),
                                  );
                                }
                                return const SizedBox();
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 42,
                              getTitlesWidget: (value, meta) {
                                if (value == 0) return const SizedBox();
                                return Text(
                                  NumberFormat.compact().format(value),
                                  style: theme.textTheme.bodySmall?.copyWith(fontSize: 9),
                                );
                              },
                            ),
                          ),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: List.generate(
                          graphData.bars.length,
                          (index) => BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: graphData.bars[index].inflow,
                                color: Colors.green.shade400,
                                width: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              BarChartRodData(
                                toY: graphData.bars[index].outflow,
                                color: Colors.red.shade400,
                                width: 8,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Low Stock Alert panel ──
  Widget _buildLowStockPanel(BuildContext context, DashboardStats stats) {
    final theme = Theme.of(context);

    if (stats.lowStockItems.isEmpty) {
      return Card(
        elevation: 0.5,
        color: Colors.green.shade50.withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.green.shade100.withValues(alpha: 0.5), width: 0.5),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
              const SizedBox(width: 10),
              Text(
                'All stock items are in good quantity.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.green.shade800,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Card(
      elevation: 1,
      color: Colors.red.shade50.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.red.shade100, width: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red.shade700),
                const SizedBox(width: 8),
                Text(
                  'Low Stock Warning (${stats.lowStockCount} items)',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.red.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: stats.lowStockItems.length > 3 ? 3 : stats.lowStockItems.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, idx) {
                final item = stats.lowStockItems[idx];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.name, style: theme.textTheme.bodyMedium),
                      Text(
                        '${item.currentStock} ${item.unit} (Limit: ${item.lowStockThreshold})',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.red.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => context.go(RouteNames.stockBook),
                icon: const Icon(Icons.inventory_2_rounded, size: 16),
                label: const Text('Update Stock'),
                style: TextButton.styleFrom(foregroundColor: Colors.red.shade800),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Chronological Activity Log Feed Widget ──
  Widget _buildActivityFeed(BuildContext context, DashboardStats stats) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Recent Activity Timeline',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            if (stats.recentActivity.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('No activity logs recorded yet.'),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: stats.recentActivity.length,
                itemBuilder: (context, idx) {
                  final log = stats.recentActivity[idx];
                  return _buildTimelineItem(context, log);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(BuildContext context, ActivityLogItem item) {
    final theme = Theme.of(context);

    // Dynamic configuration based on sealed class subtype
    final IconData icon;
    final Color iconBg;
    final String label;
    final Color amountColor;

    switch (item) {
      case CashBookActivityItem cash:
        final isInflow = cash.type.toLowerCase() == 'income';
        icon = isInflow ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded;
        iconBg = isInflow ? Colors.green.shade100 : Colors.red.shade100;
        label = isInflow ? 'Cash Inflow' : 'Cash Outflow';
        amountColor = isInflow ? Colors.green : Colors.red;
        break;

      case BillActivityItem bill:
        icon = Icons.receipt_long_rounded;
        iconBg = theme.colorScheme.primaryContainer;
        label = 'Invoice (${bill.status.toUpperCase()})';
        amountColor = theme.colorScheme.primary;
        break;

      case ExpenseActivityItem exp:
        icon = Icons.shopping_bag_rounded;
        iconBg = theme.colorScheme.secondaryContainer;
        label = 'Expense: ${exp.categoryName}';
        amountColor = Colors.deepPurple;
        break;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: iconBg,
            radius: 18,
            child: Icon(icon, size: 16, color: amountColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.description,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${DateFormat('MMM d, h:mm a').format(item.dateTime)} • $label',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'Rs. ${item.amount.toStringAsFixed(2)}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }

  // ── Graph Data Preparer ──
  _ChartData _prepareGraphData(WidgetRef ref) {
    final cashEntries = ref.read(cashBookListProvider).value ?? [];
    final now = DateTime.now();

    final Map<String, _DailySum> dataMap = {};
    int count = 7;

    if (_reportType == 'Daily') {
      count = 7;
      final start = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 6));
      for (int i = 0; i < count; i++) {
        final date = start.add(Duration(days: i));
        final dateStr = DateFormat('yyyy-MM-dd').format(date);
        final label = DateFormat('E').format(date);
        dataMap[dateStr] = _DailySum(label: label, inflow: 0.0, outflow: 0.0);
      }

      for (final entry in cashEntries) {
        if (entry.isDeleted) continue;
        final dateStr = DateFormat('yyyy-MM-dd').format(entry.entryDate);
        if (dataMap.containsKey(dateStr)) {
          if (entry.type.toLowerCase() == 'income') {
            dataMap[dateStr]!.inflow += entry.amount;
          } else if (entry.type.toLowerCase() == 'expense') {
            dataMap[dateStr]!.outflow += entry.amount;
          }
        }
      }
    } else if (_reportType == 'Weekly') {
      count = 4;
      final start = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 27));
      for (int i = 0; i < count; i++) {
        final date = start.add(Duration(days: i * 7));
        final end = date.add(const Duration(days: 6));
        final dateStr = 'W${i + 1}';
        final label = '${DateFormat('MMM d').format(date)}\n-\n${DateFormat('d').format(end)}';
        dataMap[dateStr] = _DailySum(label: label, inflow: 0.0, outflow: 0.0);
      }

      for (final entry in cashEntries) {
        if (entry.isDeleted) continue;
        if (entry.entryDate.isBefore(start) || entry.entryDate.isAfter(now)) continue;
        
        final diff = entry.entryDate.difference(start).inDays;
        final weekIdx = (diff / 7).floor();
        if (weekIdx >= 0 && weekIdx < count) {
          final dateStr = 'W${weekIdx + 1}';
          if (entry.type.toLowerCase() == 'income') {
            dataMap[dateStr]!.inflow += entry.amount;
          } else if (entry.type.toLowerCase() == 'expense') {
            dataMap[dateStr]!.outflow += entry.amount;
          }
        }
      }
    } else if (_reportType == 'Monthly') {
      count = 6;
      final start = DateTime(now.year, now.month - 5, 1);
      for (int i = 0; i < count; i++) {
        final date = DateTime(start.year, start.month + i, 1);
        final dateStr = DateFormat('yyyy-MM').format(date);
        final label = DateFormat('MMM').format(date);
        dataMap[dateStr] = _DailySum(label: label, inflow: 0.0, outflow: 0.0);
      }

      for (final entry in cashEntries) {
        if (entry.isDeleted) continue;
        final dateStr = DateFormat('yyyy-MM').format(entry.entryDate);
        if (dataMap.containsKey(dateStr)) {
          if (entry.type.toLowerCase() == 'income') {
            dataMap[dateStr]!.inflow += entry.amount;
          } else if (entry.type.toLowerCase() == 'expense') {
            dataMap[dateStr]!.outflow += entry.amount;
          }
        }
      }
    }

    final dataList = dataMap.values.toList();
    double maxVal = 1000.0;
    for (final bin in dataList) {
      if (bin.inflow > maxVal) maxVal = bin.inflow;
      if (bin.outflow > maxVal) maxVal = bin.outflow;
    }

    return _ChartData(
      labels: dataList.map((d) => d.label).toList(),
      bars: dataList,
      maxY: maxVal,
    );
  }
}

class _DailySum {
  final String label;
  double inflow;
  double outflow;

  _DailySum({
    required this.label,
    required this.inflow,
    required this.outflow,
  });
}

class _ChartData {
  final List<String> labels;
  final List<_DailySum> bars;
  final double maxY;

  _ChartData({
    required this.labels,
    required this.bars,
    required this.maxY,
  });
}
