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
    this.itemId,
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
    this.userRating,
    this.userReviewComment,
  });

  final String orderId;
  final OrderStatus status;
  final String itemName;
  final String? itemId;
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
  final int? userRating;
  final String? userReviewComment;

  RentalOrder copyWith({
    OrderStatus? status,
    String? depositInfo,
    String? returnDeadlineLabel,
    String? remainingTimeLabel,
    String? paymentCountdownLabel,
    String? refundNote,
    int? totalAmount,
    String? totalLabel,
    int? userRating,
    String? userReviewComment,
  }) {
    return RentalOrder(
      orderId: orderId,
      status: status ?? this.status,
      itemName: itemName,
      itemId: itemId,
      imageAsset: imageAsset,
      fallbackIcon: fallbackIcon,
      durationAndDateLabel: durationAndDateLabel,
      totalAmount: totalAmount ?? this.totalAmount,
      totalLabel: totalLabel ?? this.totalLabel,
      depositInfo: depositInfo ?? this.depositInfo,
      includedNote: includedNote,
      returnDeadlineLabel: returnDeadlineLabel ?? this.returnDeadlineLabel,
      remainingTimeLabel: remainingTimeLabel ?? this.remainingTimeLabel,
      paymentCountdownLabel:
          paymentCountdownLabel ?? this.paymentCountdownLabel,
      refundNote: refundNote ?? this.refundNote,
      userRating: userRating ?? this.userRating,
      userReviewComment: userReviewComment ?? this.userReviewComment,
    );
  }
}
