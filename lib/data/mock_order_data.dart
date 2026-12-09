import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/rental_order.dart';

class MockOrderData {
  MockOrderData._();

  static const List<RentalOrder> initialOrders = [
    RentalOrder(
      orderId: '#PY-20241018-09',
      status: OrderStatus.ongoing,
      itemName: 'Canon EOS R50 Kit 18–45mm',
      imageAsset: 'assets/images/canon_eos_r50.jpg',
      durationAndDateLabel: '3 Hari (18 Okt - 21 Okt 2024)',
      depositInfo: 'Deposit Rp200.000 (Aman)',
      returnDeadlineLabel: '21 Okt, 18:00 WIB',
      remainingTimeLabel: 'Sisa 1 Hari 4 Jam',
      totalAmount: 225000,
      totalLabel: 'Total Biaya Sewa',
    ),
    RentalOrder(
      orderId: '#PY-20241019-12',
      status: OrderStatus.awaitingPayment,
      itemName: 'DJI Mini 2 SE 4K Quadcopter',
      fallbackIcon: Icons.control_camera_rounded,
      durationAndDateLabel: '2 Hari (22 Okt - 24 Okt 2024)',
      includedNote: 'Termasuk 2 Baterai + Tas Pelindung',
      paymentCountdownLabel: 'Selesaikan dalam 23:45',
      totalAmount: 240000,
      totalLabel: 'Tagihan (Sewa + Deposit)',
    ),
    RentalOrder(
      orderId: '#PY-20240928-03',
      status: OrderStatus.completed,
      itemName: 'Tenda Dome Eiger 4P + Lampu',
      imageAsset: 'assets/images/tenda_arpenaz.jpg',
      durationAndDateLabel: '2 Hari (28 Sep - 30 Sep 2024)',
      refundNote: 'Deposit Rp100.000 telah dikembalikan',
      totalAmount: 90000,
      totalLabel: 'Total Transaksi',
    ),
  ];
}
