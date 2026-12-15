import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_rental_data.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/screens/product_detail_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_sheets.dart';
import 'package:pinjam_yuk/widgets/category_selector.dart';
import 'package:pinjam_yuk/widgets/greeting_header.dart';
import 'package:pinjam_yuk/widgets/guarantee_banner_card.dart';
import 'package:pinjam_yuk/widgets/home_top_bar.dart';
import 'package:pinjam_yuk/widgets/product_card.dart';
import 'package:pinjam_yuk/widgets/promo_banner_card.dart';
import 'package:pinjam_yuk/widgets/search_filter_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  final AppController controller;
  final ValueChanged<int> onNavigateTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategoryId = 'all';
  String _searchQuery = '';
  bool _isWishlistSelected = false;
  CatalogSortOption _sortOption = CatalogSortOption.popular;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<RentalItem> get _filteredItems {
    final useAllItems = _selectedCategoryId != 'all' ||
        _searchQuery.trim().isNotEmpty ||
        _isWishlistSelected;
    final source = useAllItems
        ? widget.controller.allItems
        : widget.controller.popularItems;

    final items = source.where((item) {
      final matchesCategory =
          _selectedCategoryId == 'all' || item.category == _selectedCategoryId;
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.displayTitle.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);
      final matchesWishlist =
          !_isWishlistSelected || widget.controller.isFavorite(item.id);
      return matchesCategory && matchesQuery && matchesWishlist;
    }).toList();

    switch (_sortOption) {
      case CatalogSortOption.popular:
        break;
      case CatalogSortOption.lowestPrice:
        items.sort((a, b) => a.pricePerDay.compareTo(b.pricePerDay));
      case CatalogSortOption.highestRating:
        items.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return items;
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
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

  void _openProductDetail(RentalItem item) {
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
                      GreetingHeader(
                        userName: widget.controller.profile.name,
                        isFavoriteActive: _isWishlistSelected,
                        onWishlistTap: () {
                          setState(() {
                            _isWishlistSelected = !_isWishlistSelected;
                          });
                          _showSnackBar(
                            _isWishlistSelected
                                ? 'Menampilkan barang favorit'
                                : 'Menampilkan semua produk',
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      SearchFilterBar(
                        controller: _searchController,
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                        onFilterTap: _openFilterSheet,
                      ),
                      const SizedBox(height: 18),
                      PromoBannerCard(
                        onCtaTap: () => widget.onNavigateTab(1),
                      ),
                      const SizedBox(height: 22),
                      CategorySelector(
                        categories: MockRentalData.categories,
                        selectedCategoryId: _selectedCategoryId,
                        onSelected: (id) {
                          setState(() => _selectedCategoryId = id);
                        },
                      ),
                      const SizedBox(height: 22),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Produk Terpopuler',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: c.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Barang favorit siap sewa cepat',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: c.textSecondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          GestureDetector(
                            onTap: () => widget.onNavigateTab(1),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Lihat Semua',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: c.primary,
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 18,
                                  color: c.primary,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (items.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 32),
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
                              onTap: () => _openProductDetail(item),
                              onAddTap: () => _openProductDetail(item),
                            );
                          },
                        ),
                      const SizedBox(height: 18),
                      const GuaranteeBannerCard(),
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
