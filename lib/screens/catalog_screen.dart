import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_rental_data.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/screens/product_detail_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_sheets.dart';
import 'package:pinjam_yuk/widgets/category_selector.dart';
import 'package:pinjam_yuk/widgets/home_top_bar.dart';
import 'package:pinjam_yuk/widgets/product_card.dart';
import 'package:pinjam_yuk/widgets/search_filter_bar.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  final AppController controller;
  final ValueChanged<int> onNavigateTab;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  CatalogSortOption _sortOption = CatalogSortOption.popular;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<RentalItem> get _filteredItems {
    final list = widget.controller.allItems.where((item) {
      final matchesCategory =
          _selectedCategoryId == 'all' || item.category == _selectedCategoryId;
      final q = _searchQuery.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.displayTitle.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    switch (_sortOption) {
      case CatalogSortOption.popular:
        list.sort((a, b) => b.rentCount.compareTo(a.rentCount));
      case CatalogSortOption.lowestPrice:
        list.sort((a, b) => a.pricePerDay.compareTo(b.pricePerDay));
      case CatalogSortOption.highestRating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return list;
  }

  Future<void> _openFilterSheet() async {
    final selected = await showSortFilterSheet(
      context,
      currentSort: _sortOption,
    );
    if (selected != null && mounted) {
      setState(() => _sortOption = selected);
    }
  }

  void _openDetail(RentalItem item) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailScreen(
          item: item,
          controller: widget.controller,
          onNavigateTab: widget.onNavigateTab,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final items = _filteredItems;

        return SafeArea(
          bottom: false,
          child: Column(
            children: [
              HomeTopBar(
                isDarkMode: widget.controller.isDarkMode,
                onToggleTheme: widget.controller.toggleThemeMode,
                onNotificationTap: () => showNotificationsSheet(context),
                onProfileTap: () => widget.onNavigateTab(3),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Katalog Barang',
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                    color: c.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Temukan perlengkapan siap sewa terbaik',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: c.textSecondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: c.primarySoft,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: c.primarySoftBorder),
                            ),
                            child: Text(
                              '${items.length} Barang',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: c.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SearchFilterBar(
                        controller: _searchController,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        onFilterTap: _openFilterSheet,
                      ),
                      const SizedBox(height: 18),
                      CategorySelector(
                        categories: MockRentalData.categories,
                        selectedCategoryId: _selectedCategoryId,
                        onSelected: (id) {
                          setState(() => _selectedCategoryId = id);
                        },
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Urutan: ${_sortOption.label}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: c.textSecondary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: _openFilterSheet,
                            child: Text(
                              'Ubah Urutan',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: c.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (items.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 36),
                          decoration: BoxDecoration(
                            color: c.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: c.cardBorder),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.search_off_rounded,
                                size: 38,
                                color: c.textMuted,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Barang belum ditemukan',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: c.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.63,
                          ),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return ProductCard(
                              item: item,
                              onTap: () => _openDetail(item),
                              onAddTap: () => _openDetail(item),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
