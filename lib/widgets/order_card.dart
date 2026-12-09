import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/models/rental_order.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    this.onPrimaryActionTap,
    this.onSecondaryActionTap,
    this.onHelperTap,
  });

  final RentalOrder order;
  final VoidCallback? onPrimaryActionTap;
  final VoidCallback? onSecondaryActionTap;
  final VoidCallback? onHelperTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _OrderHeaderRow(order: order),
          const SizedBox(height: 12),
          _OrderProductRow(order: order),
          if (order.status == OrderStatus.ongoing &&
              order.returnDeadlineLabel != null) ...[
            const SizedBox(height: 12),
            _ReturnDeadlineBanner(
              deadline: order.returnDeadlineLabel!,
              remaining: order.remainingTimeLabel ?? '',
            ),
          ],
          if (order.status == OrderStatus.awaitingPayment &&
              order.paymentCountdownLabel != null) ...[
            const SizedBox(height: 12),
            _PaymentCountdownBanner(
              countdownLabel: order.paymentCountdownLabel!,
              onHelpTap: onHelperTap,
            ),
          ],
          const SizedBox(height: 12),
          _OrderFooterRow(
            order: order,
            onPrimaryActionTap: onPrimaryActionTap,
            onSecondaryActionTap: onSecondaryActionTap,
          ),
        ],
      ),
    );
  }
}

class _OrderHeaderRow extends StatelessWidget {
  const _OrderHeaderRow({required this.order});

  final RentalOrder order;

  @override
  Widget build(BuildContext context) {
    final IconData leadingIcon;
    final Color leadingColor;
    final String statusText;
    final IconData statusIcon;
    final Color badgeBg;
    final Color badgeFg;

    switch (order.status) {
      case OrderStatus.ongoing:
        leadingIcon = Icons.bookmark_border_rounded;
        leadingColor = AppColors.primary;
        statusText = 'Sedang Disewa';
        statusIcon = Icons.timelapse_rounded;
        badgeBg = AppColors.primarySoft;
        badgeFg = AppColors.primary;
      case OrderStatus.awaitingPayment:
        leadingIcon = Icons.receipt_long_outlined;
        leadingColor = const Color(0xFFB45309);
        statusText = 'Menunggu Bayar';
        statusIcon = Icons.timer_outlined;
        badgeBg = const Color(0xFFFEF3C7);
        badgeFg = const Color(0xFFB45309);
      case OrderStatus.completed:
        leadingIcon = Icons.check_circle_outline_rounded;
        leadingColor = AppColors.textSecondary;
        statusText = 'Selesai Disewa';
        statusIcon = Icons.check_circle_outline_rounded;
        badgeBg = const Color(0xFFF1F5F9);
        badgeFg = AppColors.primary;
    }

    return Row(
      children: [
        Icon(leadingIcon, size: 16, color: leadingColor),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            order.orderId,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(statusIcon, size: 13, color: badgeFg),
              const SizedBox(width: 4),
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: badgeFg,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrderProductRow extends StatelessWidget {
  const _OrderProductRow({required this.order});

  final RentalOrder order;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 76,
            height: 76,
            color: const Color(0xFFF1F5F9),
            child: order.imageAsset != null
                ? Image.asset(
                    order.imageAsset!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Icon(
                      order.fallbackIcon,
                      size: 32,
                      color: AppColors.textSecondary,
                    ),
                  )
                : Icon(
                    order.fallbackIcon,
                    size: 34,
                    color: AppColors.textSecondary,
                  ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                order.itemName,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.25,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  Icon(
                    order.status == OrderStatus.completed
                        ? Icons.event_available_outlined
                        : Icons.calendar_today_outlined,
                    size: 13,
                    color: order.status == OrderStatus.completed
                        ? AppColors.textSecondary
                        : AppColors.primary,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      order.durationAndDateLabel,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              if (order.depositInfo != null) ...[
                const SizedBox(height: 7),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.lock_outline_rounded,
                        size: 13,
                        color: Color(0xFFB45309),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          order.depositInfo!,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (order.includedNote != null) ...[
                const SizedBox(height: 5),
                Text(
                  order.includedNote!,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              if (order.refundNote != null) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 14,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        order.refundNote!,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ReturnDeadlineBanner extends StatelessWidget {
  const _ReturnDeadlineBanner({
    required this.deadline,
    required this.remaining,
  });

  final String deadline;
  final String remaining;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F7FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Batas Pengembalian',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  deadline,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE3ECFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.access_time_rounded,
                  size: 13,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 4),
                Text(
                  remaining,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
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

class _PaymentCountdownBanner extends StatelessWidget {
  const _PaymentCountdownBanner({
    required this.countdownLabel,
    this.onHelpTap,
  });

  final String countdownLabel;
  final VoidCallback? onHelpTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.access_time_rounded,
            size: 15,
            color: Color(0xFF92400E),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              countdownLabel,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF92400E),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onHelpTap,
            child: const Text(
              'Bantuan Bayar',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF92400E),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF92400E),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderFooterRow extends StatelessWidget {
  const _OrderFooterRow({
    required this.order,
    this.onPrimaryActionTap,
    this.onSecondaryActionTap,
  });

  final RentalOrder order;
  final VoidCallback? onPrimaryActionTap;
  final VoidCallback? onSecondaryActionTap;

  @override
  Widget build(BuildContext context) {
    final priceColor = order.status == OrderStatus.ongoing
        ? AppColors.primary
        : AppColors.textPrimary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                order.totalLabel,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.textSecondary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 1),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  RentalItem.formatRupiah(order.totalAmount),
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: priceColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          flex: 5,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (order.status == OrderStatus.ongoing) ...[
                  _SoftActionChip(
                    icon: Icons.location_on_outlined,
                    label: 'Status',
                    iconColor: AppColors.primary,
                    onTap: onSecondaryActionTap,
                  ),
                  const SizedBox(width: 8),
                  _SolidActionChip(
                    icon: Icons.assignment_return_outlined,
                    label: 'Kembalikan',
                    onTap: onPrimaryActionTap,
                  ),
                ] else if (order.status == OrderStatus.awaitingPayment) ...[
                  TextButton(
                    onPressed: onSecondaryActionTap,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Batalkan',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  _SolidActionChip(
                    icon: Icons.payments_outlined,
                    label: 'Bayar Sekarang',
                    onTap: onPrimaryActionTap,
                  ),
                ] else ...[
                  _SoftActionChip(
                    icon: Icons.star_outline_rounded,
                    label: 'Ulas',
                    iconColor: const Color(0xFFD97706),
                    onTap: onSecondaryActionTap,
                  ),
                  const SizedBox(width: 8),
                  _SolidActionChip(
                    icon: Icons.refresh_rounded,
                    label: 'Sewa Lagi',
                    onTap: onPrimaryActionTap,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SoftActionChip extends StatelessWidget {
  const _SoftActionChip({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primarySoft,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: iconColor),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SolidActionChip extends StatelessWidget {
  const _SolidActionChip({
    required this.icon,
    required this.label,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: Colors.white),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
