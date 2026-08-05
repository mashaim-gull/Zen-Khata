library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/admin_providers.dart';

class AdminTransactionsScreen extends ConsumerStatefulWidget {
  const AdminTransactionsScreen({super.key});

  @override
  ConsumerState<AdminTransactionsScreen> createState() =>
      _AdminTransactionsScreenState();
}

class _AdminTransactionsScreenState
    extends ConsumerState<AdminTransactionsScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  int _page = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
      _page = 0; // Reset page on new search
    });
  }

  @override
  Widget build(BuildContext context) {
    final asyncTransactions = ref.watch(adminTransactionListProvider(
      search: _searchQuery,
      page: _page,
    ));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Global Transactions',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search transactions...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: asyncTransactions.when(
              data: (transactions) {
                if (transactions.isEmpty) {
                  return Center(
                    child: Text(
                      'No transactions found.',
                      style: GoogleFonts.inter(
                        color: AppColors.grey500,
                        fontSize: 16,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: transactions.length,
                  padding: const EdgeInsets.only(bottom: 80),
                  itemBuilder: (context, index) {
                    final t = transactions[index];
                    final amount = (t['amount'] as num?)?.toDouble() ?? 0.0;
                    final type = t['type'] as String? ?? 'unknown';
                    final date = t['entry_date'] != null
                        ? DateTime.parse(t['entry_date'].toString())
                        : null;

                    final partiesData = t['parties'] as Map<String, dynamic>?;
                    final businessesData = t['businesses'] as Map<String, dynamic>?;
                    final partyName = partiesData?['name'] ?? 'Unknown Party';
                    final businessName = businessesData?['name'] ?? 'Unknown Business';

                    final isCredit = type == 'credit';
                    final color = isCredit ? AppColors.income : AppColors.expense;
                    final prefix = isCredit ? '+' : '-';

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: color.withValues(alpha: 0.1),
                          child: Icon(
                            isCredit
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            color: color,
                          ),
                        ),
                        title: Text(
                          '$prefix Rs. ${amount.toStringAsFixed(0)}',
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            color: color,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text('Business: $businessName',
                                style: GoogleFonts.inter(fontSize: 13)),
                            Text('Party: $partyName',
                                style: GoogleFonts.inter(fontSize: 12)),
                            if (date != null)
                              Text(
                                'Date: ${date.toLocal().toString().split(' ')[0]}',
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  color: AppColors.grey500,
                                ),
                              ),
                          ],
                        ),
                        isThreeLine: true,
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Transaction Info'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('ID: ${t['id']}'),
                                  const SizedBox(height: 8),
                                  Text('Description: ${t['description'] ?? 'None'}'),
                                  const SizedBox(height: 8),
                                  Text('Source: ${t['source'] ?? 'Unknown'}'),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  child: const Text('Close'),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Center(
                child: Text('Error: $e', style: const TextStyle(color: Colors.red)),
              ),
            ),
          ),
          
          // Basic Pagination Controls
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: _page > 0
                      ? () => setState(() => _page--)
                      : null,
                  icon: const Icon(Icons.arrow_back_ios, size: 16),
                  label: const Text('Previous'),
                ),
                Text(
                  'Page ${_page + 1}',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                ),
                TextButton.icon(
                  onPressed: () => setState(() => _page++),
                  icon: const Icon(Icons.arrow_forward_ios, size: 16),
                  label: const Text('Next'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
