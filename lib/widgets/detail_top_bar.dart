import 'package:flutter/material.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

class DetailTopBar extends StatelessWidget {
  const DetailTopBar({
    super.key,
    required this.onBackTap,
    required this.onShareTap,
    required this.onProfileTap,
    this.isDarkMode = false,
    this.onToggleTheme,
  });

  final VoidCallback onBackTap;
  final VoidCallback onShareTap;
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: onBackTap,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: c.textPrimary,
              size: 22,
            ),
            splashRadius: 22,
            tooltip: 'Kembali',
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: c.cardBorder),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Image.asset(
                  'assets/images/PinjamYuk.png',
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) => Icon(
                    Icons.people_alt_rounded,
                    color: c.primary,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Detail Barang',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: c.textPrimary,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onToggleTheme != null)
            IconButton(
              onPressed: onToggleTheme,
              icon: Icon(
                isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: isDarkMode ? c.warning : c.textSecondary,
                size: 20,
              ),
              splashRadius: 20,
              tooltip: isDarkMode ? 'Mode Terang' : 'Mode Gelap',
            ),
          IconButton(
            onPressed: onShareTap,
            icon: Icon(Icons.share_outlined, color: c.textSecondary, size: 20),
            splashRadius: 20,
            tooltip: 'Bagikan',
          ),
          const SizedBox(width: 2),
          GestureDetector(
            onTap: onProfileTap,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: c.avatarBg,
                shape: BoxShape.circle,
                border: Border.all(color: c.border),
              ),
              child: Icon(
                Icons.person,
                color: c.isDark ? c.textPrimary : Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
