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
        border: Border(
          bottom: BorderSide(color: c.cardBorder, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [c.primaryLight, c.primaryDark],
              ),
              borderRadius: BorderRadius.circular(11),
              boxShadow: [
                BoxShadow(
                  color: c.primary.withValues(alpha: 0.28),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.people_alt_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'PinjamYuk',
            style: TextStyle(
              fontSize: 18.5,
              fontWeight: FontWeight.w800,
              color: c.primary,
              letterSpacing: -0.4,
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
