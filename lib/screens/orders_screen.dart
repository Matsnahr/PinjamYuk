import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_rental_data.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/models/rental_order.dart';
import 'package:pinjam_yuk/screens/help_center_screen.dart';
import 'package:pinjam_yuk/screens/product_detail_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_sheets.dart';
import 'package:pinjam_yuk/widgets/home_top_bar.dart';
import 'package:pinjam_yuk/widgets/order_card.dart';

enum _OrderFilterTab {
  all,
  ongoing,
  awaitingPayment,
  completed,
}

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  final AppController controller;
  final ValueChanged<int> onNavigateTab;

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  _OrderFilterTab _selectedTab = _OrderFilterTab.all;

  List<RentalOrder> get _orders => widget.controller.orders;

  int get _activeOrdersCount => _orders
      .where(
        (o) =>
            o.status == OrderStatus.ongoing ||
            o.status == OrderStatus.awaitingPayment,
      )
      .length;

  List<RentalOrder> get _filteredOrders {
    switch (_selectedTab) {
      case _OrderFilterTab.all:
        return _orders;
      case _OrderFilterTab.ongoing:
        return _orders
            .where(
              (o) =>
                  o.status == OrderStatus.ongoing ||
                  o.status == OrderStatus.awaitingPayment,
            )
            .toList();
      case _OrderFilterTab.awaitingPayment:
        return _orders
            .where((o) => o.status == OrderStatus.awaitingPayment)
            .toList();
      case _OrderFilterTab.completed:
        return _orders
            .where((o) => o.status == OrderStatus.completed)
            .toList();
    }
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

  Future<void> _handlePayment(RentalOrder order) async {
    final method = await showModalBottomSheet<String>(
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
                'Bayar ${order.orderId}',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Total tagihan: ${RentalItem.formatRupiah(order.totalAmount)}',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: c.primary,
                ),
              ),
              const SizedBox(height: 12),
              for (final m in const [
                'QRIS Instan',
                'BCA Virtual Account',
                'GoPay / OVO',
              ])
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.account_balance_wallet_outlined,
                    color: c.primary,
                  ),
                  title: Text(
                    m,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textSecondary,
                  ),
                  onTap: () => Navigator.of(context).pop(m),
                ),
            ],
          ),
        );
      },
    );

    if (method != null && mounted) {
      widget.controller.payOrder(order.orderId);
      _showSnackBar('Pembayaran via $method berhasil! Pesanan sedang aktif.');
    }
  }

  Future<void> _handleCancel(RentalOrder order) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.appColors;
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Batalkan Pesanan?',
            style: TextStyle(color: c.textPrimary),
          ),
          content: Text(
            'Pesanan ${order.orderId} (${order.itemName}) akan dibatalkan.',
            style: TextStyle(color: c.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Kembali'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFB91C1C),
              ),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Ya, Batalkan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      widget.controller.cancelOrder(order.orderId);
      _showSnackBar('Pesanan ${order.orderId} dibatalkan');
    }
  }

  Future<void> _handleReturn(RentalOrder order) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.appColors;
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Konfirmasi Pengembalian',
            style: TextStyle(color: c.textPrimary),
          ),
          content: Text(
            'Ajukan pengembalian untuk ${order.itemName}? Deposit akan dikembalikan setelah pengecekan teknisi.',
            style: TextStyle(color: c.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: c.primary),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Kembalikan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      widget.controller.returnOrder(order.orderId);
      _showSnackBar('Pengembalian ${order.itemName} selesai!');
    }
  }

  void _showStatusModal(RentalOrder order) {
    showModalBottomSheet<void>(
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
                'Status Sewa ${order.orderId}',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.check_circle, color: c.success),
                title: Text(
                  'Serah Terima Barang Selesai',
                  style: TextStyle(color: c.textPrimary),
                ),
                subtitle: Text(
                  order.durationAndDateLabel,
                  style: TextStyle(color: c.textSecondary),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.schedule_rounded, color: c.primary),
                title: Text(
                  'Jadwal Pengembalian',
                  style: TextStyle(color: c.textPrimary),
                ),
                subtitle: Text(
                  order.returnDeadlineLabel ?? 'Sesuai jadwal sewa',
                  style: TextStyle(color: c.textSecondary),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showReviewDialog(RentalOrder order) async {
    final commentController = TextEditingController();
    final submitted = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.appColors;
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Ulas ${order.itemName}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: c.textPrimary,
            ),
          ),
          content: TextField(
            controller: commentController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Bagikan pengalaman sewa kamu...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: c.primary),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Kirim Ulasan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
    commentController.dispose();

    if (submitted == true && mounted) {
      _showSnackBar('Terima kasih atas ulasanmu untuk ${order.itemName}!');
    }
  }

  void _rentAgain(RentalOrder order) {
    final matched = MockRentalData.allItems.where((item) {
      final lowerOrder = order.itemName.toLowerCase();
      return lowerOrder.contains(item.name.toLowerCase()) ||
          item.displayTitle.toLowerCase() == lowerOrder ||
          (lowerOrder.contains('tenda') && item.category == 'Outdoor');
    }).toList();

    if (matched.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ProductDetailScreen(
            item: matched.first,
            controller: widget.controller,
            onNavigateTab: widget.onNavigateTab,
          ),
        ),
      );
    } else {
      widget.onNavigateTab(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final orders = _filteredOrders;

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
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pesanan Saya',
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                    color: c.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Pantau status & riwayat sewa alatmu',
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
                          _CircleHeaderButton(
                            icon: Icons.chat_bubble_outline_rounded,
                            iconColor: c.primary,
                            tooltip: 'Hubungi Admin',
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => HelpCenterScreen(
                                    controller: widget.controller,
                                    onNavigateTab: widget.onNavigateTab,
                                    activeTabIndex: 2,
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(width: 8),
                          _CircleHeaderButton(
                            icon: Icons.file_download_outlined,
                            iconColor: c.textPrimary,
                            tooltip: 'Unduh Riwayat',
                            onTap: () => _showSnackBar(
                              'Rekap ${orders.length} pesanan siap diunduh',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _OrderFilterChip(
                              label: 'Semua',
                              isSelected: _selectedTab == _OrderFilterTab.all,
                              onTap: () => setState(
                                () => _selectedTab = _OrderFilterTab.all,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _OrderFilterChip(
                              label: 'Berlangsung',
                              count: _activeOrdersCount,
                              isSelected:
                                  _selectedTab == _OrderFilterTab.ongoing,
                              onTap: () => setState(
                                () => _selectedTab = _OrderFilterTab.ongoing,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _OrderFilterChip(
                              label: 'Menunggu Bayar',
                              isSelected: _selectedTab ==
                                  _OrderFilterTab.awaitingPayment,
                              onTap: () => setState(
                                () => _selectedTab =
                                    _OrderFilterTab.awaitingPayment,
                              ),
                            ),
                            const SizedBox(width: 8),
                            _OrderFilterChip(
                              label: 'Selesai',
                              isSelected:
                                  _selectedTab == _OrderFilterTab.completed,
                              onTap: () => setState(
                                () => _selectedTab = _OrderFilterTab.completed,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (orders.isEmpty)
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
                                Icons.receipt_long_outlined,
                                size: 38,
                                color: c.textMuted,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Belum ada pesanan di kategori ini',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: c.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        for (int i = 0; i < orders.length; i++) ...[
                          if (i > 0) const SizedBox(height: 14),
                          OrderCard(
                            order: orders[i],
                            onPrimaryActionTap: () {
                              final order = orders[i];
                              switch (order.status) {
                                case OrderStatus.ongoing:
                                  _handleReturn(order);
                                case OrderStatus.awaitingPayment:
                                  _handlePayment(order);
                                case OrderStatus.completed:
                                  _rentAgain(order);
                              }
                            },
                            onSecondaryActionTap: () {
                              final order = orders[i];
                              switch (order.status) {
                                case OrderStatus.ongoing:
                                  _showStatusModal(order);
                                case OrderStatus.awaitingPayment:
                                  _handleCancel(order);
                                case OrderStatus.completed:
                                  _showReviewDialog(order);
                              }
                            },
                            onHelperTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => HelpCenterScreen(
                                    controller: widget.controller,
                                    onNavigateTab: widget.onNavigateTab,
                                    activeTabIndex: 2,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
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

class _CircleHeaderButton extends StatelessWidget {
  const _CircleHeaderButton({
    required this.icon,
    required this.iconColor,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Material(
      color: c.surface,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: tooltip,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: c.border),
            ),
            child: Icon(icon, size: 19, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _OrderFilterChip extends StatelessWidget {
  const _OrderFilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.count,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Material(
      color: isSelected ? c.primary : c.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: isSelected ? null : Border.all(color: c.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : c.textPrimary,
                ),
              ),
              if (count != null) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.white : c.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: c.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
