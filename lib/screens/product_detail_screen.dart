import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/detail_top_bar.dart';
import 'package:pinjam_yuk/widgets/product_gallery_card.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.item,
    this.controller,
    this.onNavigateTab,
  });

  final RentalItem item;
  final AppController? controller;
  final ValueChanged<int>? onNavigateTab;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedDurationIndex = 0;
  bool _localFavorite = false;
  DateTimeRange? _selectedDateRange;

  RentalItem get _resolvedItem =>
      widget.controller?.resolveItem(widget.item) ?? widget.item;

  bool get _isFavorite =>
      widget.controller?.isFavorite(widget.item.id) ?? _localFavorite;

  List<RentalDurationOption> get _durations {
    if (widget.item.durationOptions.isNotEmpty) {
      return widget.item.durationOptions;
    }
    return [
      RentalDurationOption(
        label: '1 Hari',
        unitLabel: 'hari',
        price: widget.item.pricePerDay,
      ),
    ];
  }

  RentalDurationOption get _activeDuration {
    final range = _selectedDateRange;
    if (range != null) {
      final days = range.duration.inDays + 1;
      final durations = _durations;
      if (days == 1 && durations.isNotEmpty) {
        return durations[0];
      }
      if (days == 3 && durations.length > 1) {
        return durations[1];
      }
      if (days == 7 && durations.length > 2) {
        return durations[2];
      }
      return RentalDurationOption(
        label: '$days Hari',
        unitLabel: '$days hari',
        price: _calculateCustomDaysPrice(days),
      );
    }

    final durations = _durations;
    final safeIndex = _selectedDurationIndex.clamp(0, durations.length - 1);
    return durations[safeIndex];
  }

  int _calculateCustomDaysPrice(int days) {
    final item = _resolvedItem;
    final durations = _durations;
    var remaining = days;
    var total = 0;

    if (durations.length > 2 && remaining >= 7) {
      final weeks = remaining ~/ 7;
      total += weeks * durations[2].price;
      remaining = remaining % 7;
    }
    if (durations.length > 1 && remaining >= 3) {
      final threeDays = remaining ~/ 3;
      total += threeDays * durations[1].price;
      remaining = remaining % 3;
    }
    total += remaining * item.pricePerDay;
    return total;
  }

  String _formatShortDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${date.day} ${months[date.month - 1]}';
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

  Future<void> _openCalendarPicker() async {
    final now = DateTime.now();
    final initialRange = _selectedDateRange;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
      initialDateRange: initialRange,
      helpText: 'Pilih Tanggal Sewa',
      saveText: 'Pilih',
    );
    if (picked != null && mounted) {
      final days = picked.duration.inDays + 1;
      final durations = _durations;
      final matchedIndex = switch (days) {
        1 => 0,
        3 when durations.length > 1 => 1,
        7 when durations.length > 2 => 2,
        _ => -1,
      };
      setState(() {
        _selectedDateRange = picked;
        _selectedDurationIndex = matchedIndex;
      });
      _showSnackBar(
        'Durasi sewa $days hari (${_formatShortDate(picked.start)} - ${_formatShortDate(picked.end)})',
      );
    }
  }

  void _toggleFavorite() {
    final controller = widget.controller;
    if (controller != null) {
      setState(() => controller.toggleFavorite(widget.item.id));
    } else {
      setState(() => _localFavorite = !_localFavorite);
    }
    _showSnackBar(
      _isFavorite
          ? '${widget.item.name} disimpan ke favorit'
          : '${widget.item.name} dihapus dari favorit',
    );
  }

  Future<void> _showRentConfirmation() async {
    final item = _resolvedItem;
    final duration = _activeDuration;
    final dateRange = _selectedDateRange;
    final total = duration.price + item.depositAmount;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: context.appColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final c = context.appColors;
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Konfirmasi Pengajuan Sewa',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                item.displayTitle,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              if (dateRange != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 13.5,
                      color: c.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${_formatShortDate(dateRange.start)} - ${_formatShortDate(dateRange.end)} (${duration.label})',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: c.primary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Biaya Sewa (${duration.label})',
                      style: TextStyle(
                        fontSize: 13,
                        color: c.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    RentalItem.formatRupiah(duration.price),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Deposit Jaminan (Dikembalikan)',
                      style: TextStyle(
                        fontSize: 13,
                        color: c.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    RentalItem.formatRupiah(item.depositAmount),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                ],
              ),
              Divider(height: 20, color: c.cardBorder),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Tagihan',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    RentalItem.formatRupiah(total),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: c.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: c.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text(
                    'Buat Pesanan Sewa',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (confirmed == true && mounted) {
      final controller = widget.controller;
      if (controller != null) {
        final order = controller.createOrder(
          item: item,
          duration: duration,
          dateRange: _selectedDateRange,
        );
        Navigator.of(context).pop();
        widget.onNavigateTab?.call(2);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                'Pesanan ${order.orderId} dibuat! Selesaikan pembayaran.',
              ),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
      } else {
        _showSnackBar(
          'Menyewa ${item.name} (${duration.label} - ${RentalItem.formatRupiah(duration.price)})',
        );
      }
    }
  }

  void _showAllReviewsSheet() {
    final item = _resolvedItem;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.appColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final c = context.appColors;
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: c.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Ulasan ${item.name}',
                        style: TextStyle(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w800,
                          color: c.textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: c.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${item.rating.toStringAsFixed(1)} / 5',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: c.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.55,
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: item.reviews.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final review = item.reviews[index];
                      return _ReviewItemTile(review: review);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    if (controller == null) {
      return _buildScaffold(context);
    }
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => _buildScaffold(context),
    );
  }

  Widget _buildScaffold(BuildContext context) {
    final c = context.appColors;
    final item = _resolvedItem;
    final durations = _durations;
    final activeDuration = _activeDuration;

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            DetailTopBar(
              isDarkMode: widget.controller?.isDarkMode ?? c.isDark,
              onToggleTheme: widget.controller?.toggleThemeMode,
              onBackTap: () => Navigator.of(context).pop(),
              onShareTap: () =>
                  _showSnackBar('Tautan ${item.name} disalin ke papan klip'),
              onProfileTap: () {
                Navigator.of(context).pop();
                widget.onNavigateTab?.call(3);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductGalleryCard(
                      images: item.effectiveGallery,
                      category: item.category,
                      isAvailable: item.isAvailable,
                      isVerified: item.isOfficialGear,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        if (item.isOfficialGear) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: c.primarySoft,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: c.primarySoftBorder),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle,
                                  size: 13,
                                  color: c.primary,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Official Gear',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: c.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                        ],
                        Icon(
                          Icons.star_rounded,
                          size: 17,
                          color: c.warning,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          item.rating.toStringAsFixed(1).replaceAll('.', ','),
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: c.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '(${item.reviews.length} ulasan • ${item.rentCount} sewa)',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: c.textSecondary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.displayTitle,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        color: c.textPrimary,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _PriceDepositCard(
                      priceText: RentalItem.formatRupiah(item.pricePerDay),
                      depositText: RentalItem.formatRupiah(item.depositAmount),
                    ),
                    const SizedBox(height: 14),
                    _DurationSelectorCard(
                      durations: durations,
                      selectedIndex: _selectedDurationIndex,
                      selectedDateRange: _selectedDateRange,
                      activeDuration: activeDuration,
                      dateRangeLabel: _selectedDateRange == null
                          ? null
                          : '${_formatShortDate(_selectedDateRange!.start)} - ${_formatShortDate(_selectedDateRange!.end)}',
                      onSelect: (index) {
                        setState(() {
                          _selectedDurationIndex = index;
                          _selectedDateRange = null;
                        });
                      },
                      onCalendarTap: _openCalendarPicker,
                      onClearCalendar: () {
                        setState(() {
                          _selectedDateRange = null;
                          if (_selectedDurationIndex < 0) {
                            _selectedDurationIndex = 0;
                          }
                        });
                      },
                    ),
                    const SizedBox(height: 14),
                    _DescriptionAndPackageCard(item: item),
                    if (item.reviews.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _ReviewsCard(
                        rating: item.rating,
                        review: item.reviews.first,
                        onSeeAllTap: _showAllReviewsSheet,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _DetailBottomBar(
        priceText: RentalItem.formatRupiah(activeDuration.price),
        unitLabel: activeDuration.unitLabel,
        isFavorite: _isFavorite,
        onFavoriteTap: _toggleFavorite,
        onRentTap: _showRentConfirmation,
      ),
    );
  }
}

class _PriceDepositCard extends StatelessWidget {
  const _PriceDepositCard({
    required this.priceText,
    required this.depositText,
  });

  final String priceText;
  final String depositText;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.primarySoft,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.primarySoftBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        priceText,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          color: c.primary,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        '/hari',
                        style: TextStyle(
                          fontSize: 13,
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: c.warningSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.monetization_on_outlined,
                      size: 14,
                      color: c.warningText,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Deposit: $depositText',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: c.warningText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 16,
                color: c.success,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Deposit 100% aman & langsung dikembalikan setelah selesai sewa',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.35,
                    color: c.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DurationSelectorCard extends StatelessWidget {
  const _DurationSelectorCard({
    required this.durations,
    required this.selectedIndex,
    required this.activeDuration,
    required this.onSelect,
    required this.onCalendarTap,
    this.selectedDateRange,
    this.dateRangeLabel,
    this.onClearCalendar,
  });

  final List<RentalDurationOption> durations;
  final int selectedIndex;
  final RentalDurationOption activeDuration;
  final ValueChanged<int> onSelect;
  final VoidCallback onCalendarTap;
  final DateTimeRange? selectedDateRange;
  final String? dateRangeLabel;
  final VoidCallback? onClearCalendar;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final hasCalendarSelection = selectedDateRange != null;
    final isCustomCalendarDuration =
        hasCalendarSelection && selectedIndex < 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pilihan Durasi Sewa',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
              ),
              Material(
                color: hasCalendarSelection ? c.primarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  onTap: onCalendarTap,
                  borderRadius: BorderRadius.circular(10),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: c.primary,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          hasCalendarSelection ? 'Ubah Tanggal' : 'Kalender',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: c.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(
              children: [
                for (int i = 0; i < durations.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _DurationOptionTile(
                      option: durations[i],
                      isSelected: i == selectedIndex,
                      onTap: () => onSelect(i),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (hasCalendarSelection) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                gradient: isCustomCalendarDuration
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [c.primaryLight, c.primaryDark],
                      )
                    : null,
                color: isCustomCalendarDuration ? null : c.primarySoft,
                borderRadius: BorderRadius.circular(14),
                border: isCustomCalendarDuration
                    ? null
                    : Border.all(color: c.primarySoftBorder),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.event_available_rounded,
                    size: 18,
                    color: isCustomCalendarDuration ? Colors.white : c.primary,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kalender: ${activeDuration.label}${dateRangeLabel != null ? ' ($dateRangeLabel)' : ''}',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: isCustomCalendarDuration
                                ? Colors.white
                                : c.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Biaya sewa: ${RentalItem.formatRupiah(activeDuration.price)}',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: isCustomCalendarDuration
                                ? Colors.white.withValues(alpha: 0.9)
                                : c.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (onClearCalendar != null)
                    IconButton(
                      onPressed: onClearCalendar,
                      tooltip: 'Hapus tanggal kalender',
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      icon: Icon(
                        Icons.close_rounded,
                        size: 17,
                        color: isCustomCalendarDuration
                            ? Colors.white
                            : c.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DurationOptionTile extends StatelessWidget {
  const _DurationOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  final RentalDurationOption option;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [c.primaryLight, c.primaryDark],
                      )
                    : null,
                color: isSelected ? null : c.surfaceVariant,
                borderRadius: BorderRadius.circular(14),
                border: isSelected ? null : Border.all(color: c.border),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    option.label,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? Colors.white : c.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      RentalItem.formatRupiah(option.price),
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.90)
                            : c.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (option.badgeText != null)
          Positioned(
            top: -9,
            right: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFD97706),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                option.badgeText!,
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DescriptionAndPackageCard extends StatelessWidget {
  const _DescriptionAndPackageCard({required this.item});

  final RentalItem item;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 19,
                color: c.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Deskripsi Barang',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: c.textSecondary,
            ),
          ),
          if (item.packageItems.isNotEmpty) ...[
            const SizedBox(height: 18),
            Row(
              children: [
                Icon(
                  Icons.inventory_2_outlined,
                  size: 19,
                  color: c.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Kelengkapan Paket Sewa',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (item.packageSummaryLabel.isNotEmpty)
                  Text(
                    item.packageSummaryLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: c.textSecondary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            for (int i = 0; i < item.packageItems.length; i++) ...[
              if (i > 0) const SizedBox(height: 10),
              _PackageItemTile(includeItem: item.packageItems[i]),
            ],
          ],
        ],
      ),
    );
  }
}

class _PackageItemTile extends StatelessWidget {
  const _PackageItemTile({required this.includeItem});

  final PackageIncludeItem includeItem;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: c.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              includeItem.icon,
              size: 18,
              color: c.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  includeItem.title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  includeItem.subtitle,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewsCard extends StatelessWidget {
  const _ReviewsCard({
    required this.rating,
    required this.review,
    required this.onSeeAllTap,
  });

  final double rating;
  final RentalReview review;
  final VoidCallback onSeeAllTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Ulasan Penyewa',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: c.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: c.primarySoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${rating.toStringAsFixed(1)} / 5',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: c.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onSeeAllTap,
                child: Text(
                  'Lihat Semua',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: c.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ReviewItemTile(review: review),
        ],
      ),
    );
  }
}

class _ReviewItemTile extends StatelessWidget {
  const _ReviewItemTile({required this.review});

  final RentalReview review;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final starCount = review.rating.round().clamp(1, 5);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: c.primary,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    review.initials,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  review.reviewerName,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                review.timeAgo,
                style: TextStyle(
                  fontSize: 11,
                  color: c.textMuted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ...List.generate(
                5,
                (index) => Icon(
                  index < starCount
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  size: 15,
                  color: index < starCount ? c.warning : c.textMuted,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                review.rating.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '"${review.comment}"',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: c.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailBottomBar extends StatelessWidget {
  const _DetailBottomBar({
    required this.priceText,
    required this.unitLabel,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onRentTap,
  });

  final String priceText;
  final String unitLabel;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback onRentTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(
          top: BorderSide(color: c.cardBorder, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total Sewa',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: c.textSecondary,
                      ),
                    ),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            priceText,
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              color: c.primary,
                            ),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '/$unitLabel',
                            style: TextStyle(
                              fontSize: 12,
                              color: c.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Material(
                color: isFavorite ? c.dangerSoft : c.surfaceVariant,
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onFavoriteTap,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isFavorite
                            ? c.danger.withValues(alpha: 0.35)
                            : c.border,
                      ),
                    ),
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite ? c.danger : c.textSecondary,
                      size: 21,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: SizedBox(
                  height: 48,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: c.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                    ),
                    onPressed: onRentTap,
                    child: const FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Sewa Sekarang',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                            color: Colors.white,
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
      ),
    );
  }
}
