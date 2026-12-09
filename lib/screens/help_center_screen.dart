import 'package:flutter/material.dart';
import 'package:pinjam_yuk/state/app_controller.dart';
import 'package:pinjam_yuk/theme/app_colors.dart';
import 'package:pinjam_yuk/widgets/app_bottom_nav_bar.dart';
import 'package:pinjam_yuk/widgets/app_sheets.dart';
import 'package:pinjam_yuk/widgets/home_top_bar.dart';

class _HelpGuideItem {
  const _HelpGuideItem({
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.icon,
    required this.tone,
  });

  final String title;
  final String subtitle;
  final String detail;
  final IconData icon;
  final _GuideTone tone;
}

enum _GuideTone { primary, success, warning }

class _FaqItem {
  const _FaqItem({
    required this.question,
    required this.answer,
    required this.icon,
    required this.tone,
    required this.categoryTitle,
  });

  final String question;
  final String answer;
  final IconData icon;
  final _GuideTone tone;
  final String categoryTitle;
}

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({
    super.key,
    required this.onNavigateTab,
    this.controller,
    this.activeTabIndex = 3,
  });

  final ValueChanged<int> onNavigateTab;
  final AppController? controller;
  final int activeTabIndex;

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int? _expandedFaqIndex;

  static const List<_HelpGuideItem> _guides = [
    _HelpGuideItem(
      title: 'Cara Menyewa',
      subtitle: 'Alur & Serah Terima',
      detail:
          'Pilih barang yang diinginkan, tentukan durasi sewa dan tanggal, lakukan pembayaran beserta deposit, lalu ambil atau terima barang sesuai titik COD.',
      icon: Icons.handshake_outlined,
      tone: _GuideTone.primary,
    ),
    _HelpGuideItem(
      title: 'Jaminan & Deposit',
      subtitle: 'Escrow & KTP',
      detail:
          'Seluruh dana deposit ditahan aman di rekening escrow PinjamYuk dan tidak diteruskan ke pemilik barang. Deposit dikembalikan penuh setelah barang dicek aman.',
      icon: Icons.verified_user_outlined,
      tone: _GuideTone.success,
    ),
    _HelpGuideItem(
      title: 'Pengembalian',
      subtitle: 'Cek Fisik & QR',
      detail:
          'Saat waktu sewa berakhir, serahkan kembali barang dan tunjukkan kode QR pesanan di halaman Pesanan Saya agar teknisi dapat memverifikasi kelengkapan.',
      icon: Icons.assignment_return_outlined,
      tone: _GuideTone.warning,
    ),
    _HelpGuideItem(
      title: 'Bayar & Refund',
      subtitle: 'Metode & Pencairan',
      detail:
          'PinjamYuk mendukung QRIS, Virtual Account bank nasional, dan e-wallet. Pengembalian dana deposit diproses otomatis maksimal 1x24 jam setelah pengembalian selesai.',
      icon: Icons.account_balance_wallet_outlined,
      tone: _GuideTone.primary,
    ),
  ];

  static const List<_FaqItem> _faqs = [
    _FaqItem(
      question: 'Bagaimana syarat dan cara verifikasi identitas (KTP)?',
      answer:
          'Unggah foto e-KTP yang jelas dan selfie singkat melalui menu Profil. Proses verifikasi berlangsung otomatis dalam 5–15 menit agar akun siap menyewa peralatan premium.',
      icon: Icons.badge_outlined,
      tone: _GuideTone.primary,
      categoryTitle: 'Jaminan & Deposit',
    ),
    _FaqItem(
      question: 'Kapan uang deposit jaminan akan dikembalikan?',
      answer:
          'Deposit jaminan akan dikembalikan 100% secara otomatis ke saldo atau rekening asal maksimal 1x24 jam setelah barang dinyatakan lengkap dan baik saat pengembalian.',
      icon: Icons.lock_clock_outlined,
      tone: _GuideTone.success,
      categoryTitle: 'Bayar & Refund',
    ),
    _FaqItem(
      question: 'Apa yang terjadi jika barang rusak atau terlambat dikembalikan?',
      answer:
          'Keterlambatan dihitung biaya perpanjangan harian sesuai tarif normal. Jika terjadi kerusakan ringan, tim teknis akan mengestimasi biaya perbaikan dari deposit secara transparan.',
      icon: Icons.warning_amber_rounded,
      tone: _GuideTone.warning,
      categoryTitle: 'Pengembalian',
    ),
    _FaqItem(
      question: 'Metode pembayaran apa saja yang didukung?',
      answer:
          'Anda dapat membayar sewa dan deposit menggunakan QRIS, Virtual Account (BCA, Mandiri, BNI, BRI), serta dompet digital seperti GoPay, OVO, dan DANA.',
      icon: Icons.credit_card_outlined,
      tone: _GuideTone.primary,
      categoryTitle: 'Bayar & Refund',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_FaqItem> get _filteredFaqs {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _faqs;
    return _faqs
        .where(
          (faq) =>
              faq.question.toLowerCase().contains(q) ||
              faq.answer.toLowerCase().contains(q) ||
              faq.categoryTitle.toLowerCase().contains(q),
        )
        .toList();
  }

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

  (Color bg, Color fg) _toneColors(PinjamYukColors c, _GuideTone tone) {
    switch (tone) {
      case _GuideTone.primary:
        return (c.primarySoft, c.primary);
      case _GuideTone.success:
        return (c.successSoft, c.successText);
      case _GuideTone.warning:
        return (c.warningSoft, c.warningText);
    }
  }

  void _showGuideSheet(_HelpGuideItem guide) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.appColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final c = context.appColors;
        final (bg, fg) = _toneColors(c, guide.tone);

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
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(guide.icon, color: fg, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          guide.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: c.textPrimary,
                          ),
                        ),
                        Text(
                          guide.subtitle,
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
              const SizedBox(height: 14),
              Text(
                guide.detail,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  color: c.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: c.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Mengerti',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final faqs = _filteredFaqs;

    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HomeTopBar(
              isDarkMode: widget.controller?.isDarkMode ?? c.isDark,
              onToggleTheme: widget.controller?.toggleThemeMode,
              onNotificationTap: () => showNotificationsSheet(context),
              onProfileTap: () {
                Navigator.of(context).pop();
                widget.onNavigateTab(3);
              },
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Material(
                          color: c.primarySoft,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            customBorder: const CircleBorder(),
                            child: SizedBox(
                              width: 38,
                              height: 38,
                              child: Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                                color: c.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pusat Bantuan',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: c.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                'Solusi & Panduan Sewa Komunitas',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: c.textSecondary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: c.cardBorder),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                            _expandedFaqIndex = null;
                          });
                        },
                        style: TextStyle(
                          fontSize: 13.5,
                          color: c.textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Cari solusi atau topik bantuan...',
                          hintStyle: TextStyle(
                            fontSize: 13,
                            color: c.textMuted,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            color: c.textMuted,
                            size: 20,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(
                                    Icons.close_rounded,
                                    size: 18,
                                    color: c.textMuted,
                                  ),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                      _expandedFaqIndex = null;
                                    });
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _SupportHeroBanner(
                      onWhatsAppTap: () =>
                          _showSnackBar('Menghubungkan ke WhatsApp CS...'),
                      onLiveChatTap: () =>
                          _showSnackBar('Membuka sesi Live Chat 24/7...'),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Kategori Populer',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '4 Panduan Inti',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: c.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _GuideCard(
                            guide: _guides[0],
                            colors: _toneColors(c, _guides[0].tone),
                            onTap: () => _showGuideSheet(_guides[0]),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _GuideCard(
                            guide: _guides[1],
                            colors: _toneColors(c, _guides[1].tone),
                            onTap: () => _showGuideSheet(_guides[1]),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _GuideCard(
                            guide: _guides[2],
                            colors: _toneColors(c, _guides[2].tone),
                            onTap: () => _showGuideSheet(_guides[2]),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _GuideCard(
                            guide: _guides[3],
                            colors: _toneColors(c, _guides[3].tone),
                            onTap: () => _showGuideSheet(_guides[3]),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Pertanyaan Sering Diajukan',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${faqs.length} Jawaban',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (faqs.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 28),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: c.cardBorder),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 34,
                              color: c.textMuted,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Topik bantuan tidak ditemukan',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: c.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      for (int i = 0; i < faqs.length; i++) ...[
                        if (i > 0) const SizedBox(height: 10),
                        _FaqAccordionCard(
                          faq: faqs[i],
                          iconColor: _toneColors(c, faqs[i].tone).$2,
                          isExpanded: _expandedFaqIndex == i,
                          onTap: () {
                            setState(() {
                              _expandedFaqIndex =
                                  _expandedFaqIndex == i ? null : i;
                            });
                          },
                        ),
                      ],
                    const SizedBox(height: 18),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: c.primarySoft,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: c.primarySoftBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.verified_outlined,
                            size: 24,
                            color: c.successText,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Garansi Transaksi Aman',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: c.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '100% perlindungan dana escrow & verifikasi KTP',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: c.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: widget.activeTabIndex,
        onTap: (index) {
          Navigator.of(context).pop();
          if (index != widget.activeTabIndex) {
            widget.onNavigateTab(index);
          }
        },
      ),
    );
  }
}

class _SupportHeroBanner extends StatelessWidget {
  const _SupportHeroBanner({
    required this.onWhatsAppTap,
    required this.onLiveChatTap,
  });

  final VoidCallback onWhatsAppTap;
  final VoidCallback onLiveChatTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.primaryLight, c.primaryDark],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: c.primary.withValues(alpha: 0.24),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.support_agent_rounded,
              size: 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF86EFAC),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF065F46),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Online 24/7',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF065F46),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Butuh Bantuan Cepat?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tim support PinjamYuk siap mendampingi transaksi & kendala sewa kamu.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: Colors.white.withValues(alpha: 0.90),
                  ),
                ),
                const SizedBox(height: 14),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Material(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        child: InkWell(
                          onTap: onWhatsAppTap,
                          borderRadius: BorderRadius.circular(22),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.chat_rounded,
                                  size: 15,
                                  color: c.primaryDark,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'WhatsApp CS',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: c.primaryDark,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Material(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(22),
                        child: InkWell(
                          onTap: onLiveChatTap,
                          borderRadius: BorderRadius.circular(22),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.forum_outlined,
                                  size: 15,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Live Chat',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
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

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.guide,
    required this.colors,
    required this.onTap,
  });

  final _HelpGuideItem guide;
  final (Color, Color) colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: colors.$1,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  guide.icon,
                  size: 18,
                  color: colors.$2,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guide.title,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      guide.subtitle,
                      style: TextStyle(
                        fontSize: 11,
                        color: c.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FaqAccordionCard extends StatelessWidget {
  const _FaqAccordionCard({
    required this.faq,
    required this.iconColor,
    required this.isExpanded,
    required this.onTap,
  });

  final _FaqItem faq;
  final Color iconColor;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;

    return Material(
      color: c.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isExpanded ? c.primarySoftBorder : c.cardBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(faq.icon, size: 19, color: iconColor),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      faq.question,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                        height: 1.35,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 20,
                    color: c.textSecondary,
                  ),
                ],
              ),
              if (isExpanded) ...[
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 31),
                  child: Text(
                    faq.answer,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      color: c.textSecondary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
