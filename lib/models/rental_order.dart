import 'package:flutter/material.dart';

enum OrderStatus {
  ongoing,
  awaitingPayment,
  completed,
}

class RentalOrder {
  const RentalOrder({
    required this.orderId,
    required this.status,
    required this.itemName,
    this.imageAsset,
    this.fallbackIcon = Icons.inventory_2_outlined,
    required this.durationAndDateLabel,
    required this.totalAmount,
    required this.totalLabel,
    this.depositInfo,
    this.includedNote,
    this.returnDeadlineLabel,
    this.remainingTimeLabel,
    this.paymentCountdownLabel,
    this.refundNote,
  });

  final String orderId;
  final OrderStatus status;
  final String itemName;
  final String? imageAsset;
  final IconData fallbackIcon;
  final String durationAndDateLabel;
  final int totalAmount;
  final String totalLabel;
  final String? depositInfo;
  final String? includedNote;
  final String? returnDeadlineLabel;
  final String? remainingTimeLabel;
  final String? paymentCountdownLabel;
  final String? refundNote;
}
