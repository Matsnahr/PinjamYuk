import 'package:flutter/material.dart';
import 'package:pinjam_yuk/data/mock_order_data.dart';
import 'package:pinjam_yuk/data/mock_rental_data.dart';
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
  final Map<String, List<({String? orderId, RentalReview review})>>
      _addedReviewsByItemId = {};
  ThemeMode _themeMode = ThemeMode.light;

  UserProfile get profile => _profile;
  Set<String> get favoriteIds => Set<String>.unmodifiable(_favoriteIds);
  List<RentalOrder> get orders => List<RentalOrder>.unmodifiable(_orders);
  List<RentalItem> get popularItems =>
      MockRentalData.popularItems.map(resolveItem).toList(growable: false);
  List<RentalItem> get allItems =>
      MockRentalData.allItems.map(resolveItem).toList(growable: false);
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  RentalItem _baseItemFor(RentalItem item) {
    for (final base in MockRentalData.allItems) {
      if (base.id == item.id) return base;
    }
    return item;
  }

  RentalItem resolveItem(RentalItem item) {
    final base = _baseItemFor(item);
    final added = _addedReviewsByItemId[base.id];
    if (added == null || added.isEmpty) {
      return base;
    }

    final updatedReviews = <RentalReview>[
      for (final entry in added) entry.review,
      ...base.reviews,
    ];
    final baseCount = base.reviews.length;
    final totalSum = (base.rating * baseCount) +
        added.fold<double>(0, (sum, entry) => sum + entry.review.rating);
    final totalCount = baseCount + added.length;
    final updatedRating =
        double.parse((totalSum / totalCount).toStringAsFixed(1));

    return base.copyWith(
      rating: updatedRating,
      reviews: updatedReviews,
    );
  }

  RentalItem? findItemForOrder(RentalOrder order) {
    final items = allItems;
    if (order.itemId != null) {
      for (final item in items) {
        if (item.id == order.itemId) return item;
      }
    }

    final lowerOrder = order.itemName.trim().toLowerCase();
    for (final item in items) {
      if (item.displayTitle.toLowerCase() == lowerOrder ||
          item.name.toLowerCase() == lowerOrder) {
        return item;
      }
    }
    for (final item in items) {
      if (lowerOrder.contains(item.name.toLowerCase()) ||
          item.displayTitle.toLowerCase().contains(lowerOrder)) {
        return item;
      }
    }
    if (order.imageAsset != null) {
      for (final item in items) {
        if (item.imageAsset == order.imageAsset) return item;
      }
    }
    if (lowerOrder.contains('tenda')) {
      for (final item in items) {
        if (item.category == 'Outdoor') return item;
      }
    }
    return null;
  }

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
    final end = dateRange?.end ??
        start.add(Duration(days: _presetDaysOffset(duration.label)));
    final dateLabel =
        '${duration.label} (${_shortDate(start)} - ${_shortDate(end)})';

    final newOrder = RentalOrder(
      orderId: orderId,
      status: OrderStatus.awaitingPayment,
      itemName: item.displayTitle,
      itemId: item.id,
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
      itemId: existing.itemId,
      imageAsset: existing.imageAsset,
      fallbackIcon: existing.fallbackIcon,
      durationAndDateLabel: existing.durationAndDateLabel,
      depositInfo: 'Deposit Aman (Escrow)',
      returnDeadlineLabel: 'Besok, 18:00 WIB',
      remainingTimeLabel: 'Sisa 1 Hari 0 Jam',
      totalAmount: existing.totalAmount,
      totalLabel: 'Total Biaya Sewa',
      userRating: existing.userRating,
      userReviewComment: existing.userReviewComment,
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
      itemId: existing.itemId,
      imageAsset: existing.imageAsset,
      fallbackIcon: existing.fallbackIcon,
      durationAndDateLabel: existing.durationAndDateLabel,
      refundNote: 'Deposit telah dikembalikan',
      totalAmount: existing.totalAmount,
      totalLabel: 'Total Transaksi',
      userRating: existing.userRating,
      userReviewComment: existing.userReviewComment,
    );
    notifyListeners();
  }

  void cancelOrder(String orderId) {
    _orders.removeWhere((o) => o.orderId == orderId);
    notifyListeners();
  }

  RentalItem? submitOrderReview({
    required RentalOrder order,
    required int rating,
    required String comment,
  }) {
    final trimmedComment = comment.trim();
    if (trimmedComment.isEmpty) return null;

    final clampedRating = rating.clamp(1, 5);
    final reviewerName =
        _profile.name.trim().isNotEmpty ? _profile.name.trim() : 'Penyewa';
    final review = RentalReview(
      reviewerName: reviewerName,
      initials: _initialsFor(reviewerName),
      timeAgo: 'Baru saja',
      rating: clampedRating.toDouble(),
      comment: trimmedComment,
    );

    final orderIndex = _orders.indexWhere((o) => o.orderId == order.orderId);
    if (orderIndex != -1) {
      _orders[orderIndex] = _orders[orderIndex].copyWith(
        userRating: clampedRating,
        userReviewComment: trimmedComment,
      );
    }

    final matchedItem = findItemForOrder(order);
    if (matchedItem != null) {
      final list = _addedReviewsByItemId.putIfAbsent(
        matchedItem.id,
        () => <({String? orderId, RentalReview review})>[],
      );
      list.removeWhere((entry) => entry.orderId == order.orderId);
      list.insert(0, (orderId: order.orderId, review: review));
    }

    notifyListeners();
    return matchedItem != null ? resolveItem(matchedItem) : null;
  }

  String _initialsFor(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'P';
    if (parts.length == 1) {
      return parts.first.substring(0, 1).toUpperCase();
    }
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  int _presetDaysOffset(String label) {
    final lower = label.toLowerCase();
    if (lower.contains('minggu')) return 6;
    if (lower.contains('3 hari')) return 2;
    return 0;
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
