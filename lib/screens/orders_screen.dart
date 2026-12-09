import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_order_data.dart';
import 'package:pinjam_yuk/models/rental_order.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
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
    required this.onNavigateTab,
  });

  final ValueChanged<int> onNavigateTab;

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  _OrderFilterTab _selectedTab = _OrderFilterTab.all;

  List<RentalOrder> get _orders => MockOrderData.initialOrders;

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

  @override
  Widget build(BuildContext context) {
    final orders = _filteredOrders;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          HomeTopBar(
            onNotificationTap: () =>
                _showSnackBar('Belum ada notifikasi baru'),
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
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pesanan Saya',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Pantau status & riwayat sewa alatmu',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      _CircleHeaderButton(
                        icon: Icons.chat_bubble_outline_rounded,
                        iconColor: AppColors.primary,
                        tooltip: 'Hubungi Admin',
                        onTap: () =>
                            _showSnackBar('Membuka chat dukungan PinjamYuk'),
                      ),
                      const SizedBox(width: 8),
                      _CircleHeaderButton(
                        icon: Icons.file_download_outlined,
                        iconColor: AppColors.textPrimary,
                        tooltip: 'Unduh Riwayat',
                        onTap: () =>
                            _showSnackBar('Mengunduh rekap riwayat sewa...'),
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
                          onTap: () =>
                              setState(() => _selectedTab = _OrderFilterTab.all),
                        ),
                        const SizedBox(width: 8),
                        _OrderFilterChip(
                          label: 'Berlangsung',
                          count: _activeOrdersCount,
                          isSelected: _selectedTab == _OrderFilterTab.ongoing,
                          onTap: () => setState(
                            () => _selectedTab = _OrderFilterTab.ongoing,
                          ),
                        ),
                        const SizedBox(width: 8),
                        _OrderFilterChip(
                          label: 'Menunggu Bayar',
                          isSelected:
                              _selectedTab == _OrderFilterTab.awaitingPayment,
                          onTap: () => setState(
                            () => _selectedTab = _OrderFilterTab.awaitingPayment,
                          ),
                        ),
                        const SizedBox(width: 8),
                        _OrderFilterChip(
                          label: 'Selesai',
                          isSelected: _selectedTab == _OrderFilterTab.completed,
                          onTap: () => setState(
                            () => _selectedTab = _OrderFilterTab.completed,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (int i = 0; i < orders.length; i++) ...[
                    if (i > 0) const SizedBox(height: 14),
                    OrderCard(
                      order: orders[i],
                      onPrimaryActionTap: () {
                        final order = orders[i];
                        switch (order.status) {
                          case OrderStatus.ongoing:
                            _showSnackBar(
                              'Mengajukan pengembalian ${order.itemName}',
                            );
                          case OrderStatus.awaitingPayment:
                            _showSnackBar(
                              'Melanjutkan pembayaran ${order.orderId}',
                            );
                          case OrderStatus.completed:
                            _showSnackBar(
                              'Menyewa ulang ${order.itemName}',
                            );
                        }
                      },
                      onSecondaryActionTap: () {
                        final order = orders[i];
                        switch (order.status) {
                          case OrderStatus.ongoing:
                            _showSnackBar(
                              'Melacak status pengiriman ${order.orderId}',
                            );
                          case OrderStatus.awaitingPayment:
                            _showSnackBar(
                              'Membatalkan pesanan ${order.orderId}',
                            );
                          case OrderStatus.completed:
                            _showSnackBar(
                              'Beri ulasan untuk ${order.itemName}',
                            );
                        }
                      },
                      onHelperTap: () =>
                          _showSnackBar('Menampilkan panduan pembayaran'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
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
    return Material(
      color: AppColors.surface,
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
              border: Border.all(color: AppColors.border),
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
    return Material(
      color: isSelected ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: isSelected ? null : Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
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
                    color: isSelected
                        ? Colors.white
                        : AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.primary,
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
