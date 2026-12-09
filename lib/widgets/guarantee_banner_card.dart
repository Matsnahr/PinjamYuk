import 'package:flutter/material.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

class GuaranteeBannerCard extends StatelessWidget {
  const GuaranteeBannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.primarySoft,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.primarySoftBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: c.primary.withValues(alpha: c.isDark ? 0.25 : 0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.verified_user_rounded,
              color: c.primary,
              size: 23,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jaminan PinjamYuk Direct',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: c.primary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '100% Inventaris Resmi PinjamYuk - Bersih, Higienis & Siap Pakai untuk kenyamanan Anda.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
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
