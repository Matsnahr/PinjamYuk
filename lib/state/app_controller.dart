import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_order_data.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/models/rental_order.dart';
import 'package:pinjam_yuk/models/user_profile.dart';

class AppController extends ChangeNotifier {
  AppController()
      : _profile = UserProfile.defaultProfile,
        _favoriteIds = <String>{'canon-eos-r50', 'dji-mic-2'},
        _orders = List<RentalOrder>.from(MockOrderData.initialOrders);

  UserProfile _profile;
  final Set<String> _favoriteIds;
  final List<RentalOrder> _orders;
  ThemeMode _themeMode = ThemeMode.light;

  UserProfile get profile => _profile;
  Set<String> get favoriteIds => Set<String>.unmodifiable(_favoriteIds);
  List<RentalOrder> get orders => List<RentalOrder>.unmodifiable(_orders);
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleThemeMode() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setDarkMode(bool isDark) {
    final next = isDark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode != next) {
      _themeMode = next;
      notifyListeners();
    }
  }

  bool isFavorite(String itemId) => _favoriteIds.contains(itemId);

  void toggleFavorite(String itemId) {
    if (!_favoriteIds.add(itemId)) {
      _favoriteIds.remove(itemId);
    }
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    _profile = updated;
    notifyListeners();
  }

  RentalOrder createOrder({
    required RentalItem item,
    required RentalDurationOption duration,
    DateTimeRange? dateRange,
  }) {
    final now = DateTime.now();
    final orderNumber = (_orders.length + 1).toString().padLeft(2, '0');
    final orderId = '#PY-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-$orderNumber';

    final start = dateRange?.start ?? now;
    final end = dateRange?.end ?? start.add(const Duration(days: 1));
    final dateLabel =
        '${duration.label} (${_shortDate(start)} - ${_shortDate(end)})';

    final newOrder = RentalOrder(
      orderId: orderId,
      status: OrderStatus.awaitingPayment,
      itemName: item.displayTitle,
      imageAsset: item.imageAsset,
      durationAndDateLabel: dateLabel,
      includedNote: item.packageItems.isNotEmpty
          ? item.packageItems.first.title
          : 'Paket lengkap PinjamYuk Direct',
      paymentCountdownLabel: 'Selesaikan dalam 23:59',
      totalAmount: duration.price + item.depositAmount,
      totalLabel: 'Tagihan (Sewa + Deposit)',
    );

    _orders.insert(0, newOrder);
    notifyListeners();
    return newOrder;
  }

  void payOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.orderId == orderId);
    if (index == -1) return;
    final existing = _orders[index];
    _orders[index] = RentalOrder(
      orderId: existing.orderId,
      status: OrderStatus.ongoing,
      itemName: existing.itemName,
      imageAsset: existing.imageAsset,
      fallbackIcon: existing.fallbackIcon,
      durationAndDateLabel: existing.durationAndDateLabel,
      depositInfo: 'Deposit Aman (Escrow)',
      returnDeadlineLabel: 'Besok, 18:00 WIB',
      remainingTimeLabel: 'Sisa 1 Hari 0 Jam',
      totalAmount: existing.totalAmount,
      totalLabel: 'Total Biaya Sewa',
    );
    notifyListeners();
  }

  void returnOrder(String orderId) {
    final index = _orders.indexWhere((o) => o.orderId == orderId);
    if (index == -1) return;
    final existing = _orders[index];
    _orders[index] = RentalOrder(
      orderId: existing.orderId,
      status: OrderStatus.completed,
      itemName: existing.itemName,
      imageAsset: existing.imageAsset,
      fallbackIcon: existing.fallbackIcon,
      durationAndDateLabel: existing.durationAndDateLabel,
      refundNote: 'Deposit telah dikembalikan',
      totalAmount: existing.totalAmount,
      totalLabel: 'Total Transaksi',
    );
    notifyListeners();
  }

  void cancelOrder(String orderId) {
    _orders.removeWhere((o) => o.orderId == orderId);
    notifyListeners();
  }

  String _shortDate(DateTime dt) {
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
    return '${dt.day} ${months[dt.month - 1]} ${dt.year}';
  }
}
