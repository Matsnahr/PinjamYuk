import 'package:flutter/material.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

class GreetingHeader extends StatelessWidget {
  const GreetingHeader({
    super.key,
    required this.userName,
    required this.isFavoriteActive,
    required this.onWishlistTap,
  });

  final String userName;
  final bool isFavoriteActive;
  final VoidCallback onWishlistTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 46,
              height: 46,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [c.primaryLight, c.success],
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: c.avatarBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.surface, width: 1.5),
                ),
                child: Icon(
                  Icons.person,
                  color: c.isDark ? c.textPrimary : Colors.white,
                  size: 25,
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 13,
                height: 13,
                decoration: BoxDecoration(
                  color: c.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.background, width: 2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      'Halo, $userName!',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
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
                          'Terverifikasi',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: c.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Mau pinjam apa hari ini?',
                style: TextStyle(
                  fontSize: 12.5,
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Material(
          color: isFavoriteActive ? c.dangerSoft : c.primarySoft,
          shape: const CircleBorder(),
          child: InkWell(
            onTap: onWishlistTap,
            customBorder: const CircleBorder(),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isFavoriteActive
                      ? c.danger.withValues(alpha: 0.35)
                      : c.primarySoftBorder,
                ),
              ),
              child: Icon(
                isFavoriteActive
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: isFavoriteActive ? c.danger : c.primary,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
