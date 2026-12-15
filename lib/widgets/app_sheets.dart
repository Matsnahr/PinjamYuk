import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/rental_item.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';

enum CatalogSortOption {
  popular('Terpopuler'),
  lowestPrice('Harga Termurah'),
  highestRating('Rating Tertinggi');

  const CatalogSortOption(this.label);
  final String label;
}

Future<void> showNotificationsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.appColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final c = context.appColors;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Notifikasi',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: c.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _NotificationTile(
              icon: Icons.access_time_rounded,
              iconBg: c.primarySoft,
              iconColor: c.primary,
              title: 'Pengingat Pengembalian',
              subtitle: 'Canon EOS R50 Kit jatuh tempo 21 Okt, 18:00 WIB.',
              time: '1 jam lalu',
            ),
            const SizedBox(height: 10),
            _NotificationTile(
              icon: Icons.local_offer_outlined,
              iconBg: c.successSoft,
              iconColor: c.successText,
              title: 'Promo Kode SEWAHEMAT',
              subtitle: 'Nikmati diskon 20% untuk transaksi sewa pertamamu.',
              time: 'Hari ini',
            ),
          ],
        ),
      );
    },
  );
}

Future<CatalogSortOption?> showSortFilterSheet(
  BuildContext context, {
  required CatalogSortOption currentSort,
}) {
  return showModalBottomSheet<CatalogSortOption>(
    context: context,
    backgroundColor: context.appColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final c = context.appColors;
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Urutkan Barang',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: c.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            for (final option in CatalogSortOption.values)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  option.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: option == currentSort
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: option == currentSort ? c.primary : c.textPrimary,
                  ),
                ),
                trailing: option == currentSort
                    ? Icon(Icons.check_circle_rounded, color: c.primary)
                    : null,
                onTap: () => Navigator.of(context).pop(option),
              ),
          ],
        ),
      );
    },
  );
}

Future<void> showFavoritesSheet(
  BuildContext context, {
  required AppController controller,
  required ValueChanged<RentalItem> onSelectItem,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.appColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      final c = context.appColors;
      return AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final favoriteItems = controller.allItems
              .where((item) => controller.isFavorite(item.id))
              .toList();

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: c.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Barang Favorit (${favoriteItems.length})',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: c.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                if (favoriteItems.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: Text(
                        'Belum ada barang favorit tersimpan.',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: c.textSecondary,
                        ),
                      ),
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 320),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: favoriteItems.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = favoriteItems[index];
                        return ListTile(
                          tileColor: c.surfaceVariant,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              item.imageAsset,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                width: 48,
                                height: 48,
                                color: c.surfaceVariant,
                                child: Icon(
                                  Icons.inventory_2_outlined,
                                  size: 22,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                          ),
                          title: Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                          subtitle: Text(
                            '${item.priceLabel}/hr • ★ ${item.rating}',
                            style: TextStyle(
                              fontSize: 12,
                              color: c.textSecondary,
                            ),
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              Icons.favorite_rounded,
                              color: c.danger,
                            ),
                            onPressed: () => controller.toggleFavorite(item.id),
                          ),
                          onTap: () {
                            Navigator.of(context).pop();
                            onSelectItem(item);
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 19, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: c.textPrimary,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 11,
                        color: c.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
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
