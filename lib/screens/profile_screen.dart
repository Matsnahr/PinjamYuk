import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/user_profile.dart';
import 'package:pinjam_yuk/screens/edit_profile_screen.dart';
import 'package:pinjam_yuk/screens/help_center_screen.dart';
import 'package:pinjam_yuk/screens/product_detail_screen.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_sheets.dart';
import 'package:pinjam_yuk/widgets/home_top_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.controller,
    required this.onNavigateTab,
  });

  final AppController controller;
  final ValueChanged<int> onNavigateTab;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }

  Future<void> _openEditProfile() async {
    final updated = await Navigator.of(context).push<UserProfile>(
      MaterialPageRoute<UserProfile>(
        builder: (_) => EditProfileScreen(
          initialProfile: widget.controller.profile,
          controller: widget.controller,
          onNavigateTab: widget.onNavigateTab,
        ),
      ),
    );

    if (updated != null && mounted) {
      widget.controller.updateProfile(updated);
      _showSnackBar('Profil berhasil diperbarui');
    }
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.appColors;
        return AlertDialog(
          backgroundColor: c.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Keluar Akun?',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: c.textPrimary,
            ),
          ),
          content: Text(
            'Anda yakin ingin keluar dari akun PinjamYuk?',
            style: TextStyle(fontSize: 13.5, color: c.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFB91C1C),
              ),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text(
                'Keluar',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      _showSnackBar('Berhasil keluar dari sesi akun');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final profile = widget.controller.profile;
        final favoriteCount = widget.controller.favoriteIds.length;
        final totalTransactions = 15 + widget.controller.orders.length;

        return SafeArea(
          bottom: false,
          child: Column(
            children: [
              HomeTopBar(
                isDarkMode: widget.controller.isDarkMode,
                onToggleTheme: widget.controller.toggleThemeMode,
                onNotificationTap: () => showNotificationsSheet(context),
                onProfileTap: () {},
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  child: Column(
                    children: [
                      _ProfileHeaderCard(
                        name: profile.name,
                        email: profile.email,
                        onEditTap: _openEditProfile,
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: _ProfileStatCard(
                              value: '12',
                              label: 'Barang Disewa',
                              valueColor: c.primary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _ProfileStatCard(
                              value: '$totalTransactions',
                              label: 'Transaksi',
                              valueColor: c.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _ProfileStatCard(
                              value: '4.9',
                              label: 'Rating',
                              valueColor: c.warningText,
                              showStar: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: c.cardBorder),
                          boxShadow: [
                            BoxShadow(
                              color: c.cardShadow,
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _ProfileMenuTile(
                              icon: widget.controller.isDarkMode
                                  ? Icons.dark_mode_rounded
                                  : Icons.light_mode_rounded,
                              iconBg: c.primarySoft,
                              iconColor: c.primary,
                              title: 'Mode Gelap',
                              trailingWidget: Switch.adaptive(
                                value: widget.controller.isDarkMode,
                                activeTrackColor: c.primary,
                                onChanged: widget.controller.setDarkMode,
                              ),
                              onTap: widget.controller.toggleThemeMode,
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: c.cardBorder,
                            ),
                            _ProfileMenuTile(
                              icon: Icons.manage_accounts_outlined,
                              iconBg: c.surfaceVariant,
                              iconColor: c.textSecondary,
                              title: 'Edit Profil',
                              onTap: _openEditProfile,
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: c.cardBorder,
                            ),
                            _ProfileMenuTile(
                              icon: Icons.favorite_rounded,
                              iconBg: c.dangerSoft,
                              iconColor: c.danger,
                              title: 'Barang Favorit',
                              trailingBadge: '$favoriteCount',
                              onTap: () {
                                showFavoritesSheet(
                                  context,
                                  controller: widget.controller,
                                  onSelectItem: (item) {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => ProductDetailScreen(
                                          item: item,
                                          controller: widget.controller,
                                          onNavigateTab: widget.onNavigateTab,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: c.cardBorder,
                            ),
                            _ProfileMenuTile(
                              icon: Icons.receipt_long_outlined,
                              iconBg: c.surfaceVariant,
                              iconColor: c.textSecondary,
                              title: 'Riwayat Penyewaan',
                              onTap: () => widget.onNavigateTab(2),
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: c.cardBorder,
                            ),
                            _ProfileMenuTile(
                              icon: Icons.help_outline_rounded,
                              iconBg: c.surfaceVariant,
                              iconColor: c.textSecondary,
                              title: 'Bantuan',
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => HelpCenterScreen(
                                      controller: widget.controller,
                                      onNavigateTab: widget.onNavigateTab,
                                      activeTabIndex: 3,
                                    ),
                                  ),
                                );
                              },
                            ),
                            Divider(
                              height: 1,
                              indent: 16,
                              endIndent: 16,
                              color: c.cardBorder,
                            ),
                            _ProfileMenuTile(
                              icon: Icons.info_outline_rounded,
                              iconBg: c.surfaceVariant,
                              iconColor: c.textSecondary,
                              title: 'Tentang PinjamYuk',
                              onTap: () {
                                showDialog<void>(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    backgroundColor: c.surface,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    title: Row(
                                      children: [
                                        Container(
                                          width: 36,
                                          height: 36,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            border: Border.all(
                                              color: c.cardBorder,
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              9,
                                            ),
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
                                        Expanded(
                                          child: Text(
                                            'PinjamYuk v2.4.1',
                                            style: TextStyle(
                                              color: c.textPrimary,
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    content: Text(
                                      'Platform penyewaan barang komunitas terpercaya dengan perlindungan dana escrow dan jaminan unit siap pakai.',
                                      style: TextStyle(color: c.textSecondary),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(context).pop(),
                                        child: const Text('Tutup'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: Material(
                          color: c.dangerSoft,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            onTap: _confirmLogout,
                            borderRadius: BorderRadius.circular(14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.logout_rounded,
                                  size: 18,
                                  color: c.danger,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Keluar',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: c.danger,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'PinjamYuk v2.4.1',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  const _ProfileHeaderCard({
    required this.name,
    required this.email,
    required this.onEditTap,
  });

  final String name;
  final String email;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: c.cardBorder),
        boxShadow: [
          BoxShadow(
            color: c.cardShadow,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  color: c.avatarBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.surface, width: 2),
                ),
                child: Icon(
                  Icons.person,
                  size: 42,
                  color: c.isDark ? c.textPrimary : Colors.white,
                ),
              ),
              Positioned(
                right: -1,
                bottom: -1,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: c.success,
                    shape: BoxShape.circle,
                    border: Border.all(color: c.surface, width: 2),
                  ),
                  child: const Icon(
                    Icons.verified_user_rounded,
                    size: 11,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: c.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Text(
                  email,
                  style: TextStyle(fontSize: 12.5, color: c.textSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 7),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: c.successSoft,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.verified_user_outlined,
                          size: 13,
                          color: c.successText,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Terverifikasi',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: c.successText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            flex: 2,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Material(
                color: c.primarySoft,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  onTap: onEditTap,
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.edit_outlined, size: 14, color: c.primary),
                        const SizedBox(width: 4),
                        Text(
                          'Edit Profil',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: c.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
    required this.value,
    required this.label,
    required this.valueColor,
    this.showStar = false,
  });

  final String value;
  final String label;
  final Color valueColor;
  final bool showStar;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.cardBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: valueColor,
                  ),
                ),
                if (showStar) ...[
                  const SizedBox(width: 2),
                  Icon(Icons.star_rounded, size: 19, color: valueColor),
                ],
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: c.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  const _ProfileMenuTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.onTap,
    this.trailingBadge,
    this.trailingWidget,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final VoidCallback onTap;
  final String? trailingBadge;
  final Widget? trailingWidget;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (trailingWidget != null)
              trailingWidget!
            else ...[
              if (trailingBadge != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: c.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    trailingBadge!,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: c.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Icon(Icons.chevron_right_rounded, size: 20, color: c.textMuted),
            ],
          ],
        ),
      ),
    );
  }
}
