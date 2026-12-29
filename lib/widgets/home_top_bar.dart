import 'package:flutter/material.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({
    super.key,
    required this.onNotificationTap,
    required this.onProfileTap,
    this.isDarkMode = false,
    this.onToggleTheme,
  });

  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;
  final bool isDarkMode;
  final VoidCallback? onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border(bottom: BorderSide(color: c.cardBorder, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: c.cardBorder),
              boxShadow: [
                BoxShadow(
                  color: c.primary.withValues(alpha: 0.16),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Image.asset(
                  'assets/images/PinjamYuk.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.people_alt_rounded,
                    color: c.primary,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text.rich(
            TextSpan(
              style: TextStyle(
                fontSize: 18.5,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
              children: [
                TextSpan(
                  text: 'Pinjam',
                  style: TextStyle(color: c.primary),
                ),
                TextSpan(
                  text: 'Yuk',
                  style: TextStyle(
                    color: c.isDark
                        ? const Color(0xFFFB923C)
                        : const Color(0xFFF97316),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          if (onToggleTheme != null) ...[
            Material(
              color: c.surfaceVariant,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onToggleTheme,
                customBorder: const CircleBorder(),
                child: Tooltip(
                  message: isDarkMode ? 'Mode Terang' : 'Mode Gelap',
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: c.border),
                    ),
                    child: Icon(
                      isDarkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      color: isDarkMode ? c.warning : c.textSecondary,
                      size: 19,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Material(
            color: c.surfaceVariant,
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onNotificationTap,
              customBorder: const CircleBorder(),
              child: Tooltip(
                message: 'Notifikasi',
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: c.border),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Icon(
                        Icons.notifications_none_rounded,
                        color: c.textPrimary,
                        size: 20,
                      ),
                      Positioned(
                        top: 8,
                        right: 9,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: c.danger,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: c.surfaceVariant,
                              width: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onProfileTap,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.avatarBg,
                shape: BoxShape.circle,
                border: Border.all(color: c.border),
              ),
              child: Icon(
                Icons.person,
                color: c.isDark ? c.textPrimary : Colors.white,
                size: 21,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
