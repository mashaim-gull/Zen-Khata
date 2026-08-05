library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/admin_providers.dart';

class AdminBusinessesScreen extends ConsumerStatefulWidget {
  const AdminBusinessesScreen({super.key});

  @override
  ConsumerState<AdminBusinessesScreen> createState() =>
      _AdminBusinessesScreenState();
}

class _AdminBusinessesScreenState extends ConsumerState<AdminBusinessesScreen> {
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
    final asyncBusinesses = ref.watch(adminBusinessListProvider(
      search: _searchQuery,
      page: _page,
    ));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Businesses',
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
                hintText: 'Search businesses...',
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
            child: asyncBusinesses.when(
              data: (businesses) {
                if (businesses.isEmpty) {
                  return Center(
                    child: Text(
                      'No businesses found.',
                      style: GoogleFonts.inter(
                        color: AppColors.grey500,
                        fontSize: 16,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: businesses.length,
                  padding: const EdgeInsets.only(bottom: 80),
                  itemBuilder: (context, index) {
                    final b = businesses[index];
                    final profile = b['profiles'] as Map<String, dynamic>?;
                    final ownerName = profile?['full_name'] ?? 'Unknown Owner';
                    final ownerEmail = profile?['email'] ?? 'No email';
                    final businessName = b['name'] ?? 'Unnamed Business';
                    final createdAt = b['created_at'] != null
                        ? DateTime.parse(b['created_at'].toString())
                        : null;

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
                          backgroundColor: AppColors.blueMid.withValues(alpha: 0.1),
                          child: const Icon(Icons.store, color: AppColors.blueMid),
                        ),
                        title: Text(
                          businessName,
                          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text('Owner: $ownerName',
                                style: GoogleFonts.inter(fontSize: 13)),
                            Text('Email: $ownerEmail',
                                style: GoogleFonts.inter(fontSize: 12)),
                            if (createdAt != null)
                              Text(
                                'Created: ${createdAt.toLocal().toString().split(' ')[0]}',
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  color: AppColors.grey500,
                                ),
                              ),
                          ],
                        ),
                        isThreeLine: true,
                        onTap: () {
                          // Read-only, no detail screen needed as per requirements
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
                  // We enable Next blindly; if it's empty, user will see "No businesses found"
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
