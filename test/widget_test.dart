import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pinjam_yuk/main.dart';
import 'package:pinjam_yuk/state/app_controller.dart';

void main() {
  testWidgets('PinjamYuk home screen renders key sections and filters items', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    expect(find.text('PinjamYuk'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/images/PinjamYuk.png',
      ),
      findsAtLeastNWidgets(1),
    );
    expect(find.text('Halo, Zela!'), findsOneWidget);
    expect(find.text('Terverifikasi'), findsOneWidget);
    expect(find.text('Butuh barang tanpa harus\nbeli?'), findsOneWidget);
    expect(find.text('Kategori Pilihan'), findsOneWidget);
    expect(find.text('Produk Terpopuler'), findsOneWidget);

    expect(find.text('Canon EOS R50 Kit'), findsOneWidget);
    expect(find.text('Tenda Arpenaz 4.1'), findsOneWidget);
    expect(find.text('Epson EB-X500'), findsOneWidget);
    expect(find.text('DJI Mic 2 Wireless'), findsOneWidget);

    expect(find.text('Jaminan PinjamYuk Direct'), findsOneWidget);

    // Filter "Elektronik" category has items now
    await tester.tap(find.text('Elektronik').first);
    await tester.pumpAndSettle();
    expect(find.text('DJI Mini 2 SE 4K'), findsOneWidget);

    // Ensure "Fotografi" category chip is visible and tap to filter grid
    final photographyChip = find.text('Fotografi').first;
    await tester.ensureVisible(photographyChip);
    await tester.pumpAndSettle();
    await tester.tap(photographyChip);
    await tester.pumpAndSettle();

    expect(find.text('Canon EOS R50 Kit'), findsOneWidget);
    expect(find.text('Tenda Arpenaz 4.1'), findsNothing);

    // Scroll category list back to start and reset to "Semua"
    final allChip = find.text('Semua');
    await tester.ensureVisible(allChip);
    await tester.pumpAndSettle();
    await tester.tap(allChip);
    await tester.pumpAndSettle();
    expect(find.text('Tenda Arpenaz 4.1'), findsOneWidget);

    // Search for "DJI"
    await tester.enterText(find.byType(TextField), 'DJI');
    await tester.pumpAndSettle();
    expect(find.text('DJI Mic 2 Wireless'), findsOneWidget);
    expect(find.text('Canon EOS R50 Kit'), findsNothing);
  });

  testWidgets('Catalog tab renders all items and supports sorting', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Katalog'));
    await tester.pumpAndSettle();

    expect(find.text('Katalog Barang'), findsOneWidget);
    expect(find.text('16 Barang'), findsOneWidget);
    expect(find.text('DJI Mini 2 SE 4K'), findsOneWidget);
    expect(find.text('Vespa Primavera 150'), findsOneWidget);

    await tester.tap(find.text('Ubah Urutan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Harga Termurah'));
    await tester.pumpAndSettle();

    expect(find.text('Urutan: Harga Termurah'), findsOneWidget);
  });

  testWidgets('Detail Barang supports duration switch and creates new rental order', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    final cameraCard = find.text('Canon EOS R50 Kit');
    await tester.ensureVisible(cameraCard);
    await tester.pumpAndSettle();
    await tester.tap(cameraCard);
    await tester.pumpAndSettle();

    expect(find.text('Detail Barang'), findsOneWidget);
    expect(find.text('Canon EOS R50 Mirrorless Kit 18–45mm'), findsOneWidget);
    expect(find.text('Official Gear'), findsOneWidget);
    expect(find.text('Deposit: Rp100.000'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);

    // Select 3 Hari duration and verify bottom bar price updates
    final threeDaysOption = find.text('3 Hari');
    await tester.ensureVisible(threeDaysOption);
    await tester.pumpAndSettle();
    await tester.tap(threeDaysOption);
    await tester.pumpAndSettle();

    expect(find.text('/3 hari'), findsOneWidget);
    expect(find.text('Rp210.000'), findsNWidgets(2));

    // Create order via Sewa Sekarang -> Buat Pesanan Sewa
    await tester.tap(find.text('Sewa Sekarang').last);
    await tester.pumpAndSettle();
    expect(find.text('Konfirmasi Pengajuan Sewa'), findsOneWidget);

    await tester.tap(find.text('Buat Pesanan Sewa'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan Saya'), findsOneWidget);
    expect(find.text('Canon EOS R50 Mirrorless Kit 18–45mm'), findsOneWidget);
  });

  testWidgets('Pesanan tab renders rental orders, filters, and handles payment', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan Saya'), findsOneWidget);
    expect(find.text('#PY-20241018-09'), findsOneWidget);
    expect(find.text('#PY-20241019-12'), findsOneWidget);
    expect(find.text('#PY-20240928-03'), findsOneWidget);

    // Pay awaiting order (Step 1: pick QRIS -> Step 2: QR code appears -> confirm)
    final payButton = find.text('Bayar Sekarang');
    await tester.ensureVisible(payButton);
    await tester.pumpAndSettle();
    await tester.tap(payButton);
    await tester.pumpAndSettle();

    await tester.tap(find.text('QRIS Instan'));
    await tester.pumpAndSettle();

    // Verify QRIS instruction & QR step is shown and order is NOT paid yet
    expect(find.text('QRIS • PINJAMYUK DIRECT'), findsOneWidget);
    expect(find.text('Saya Sudah Bayar'), findsOneWidget);
    expect(find.text('Sedang Disewa'), findsOneWidget);

    await tester.tap(find.text('Saya Sudah Bayar'));
    await tester.pumpAndSettle();

    expect(find.text('Sedang Disewa'), findsNWidgets(2));
    expect(
      find.text('Pembayaran via QRIS Instan berhasil! Pesanan sedang aktif.'),
      findsOneWidget,
    );

    // Filter to Selesai
    final selesaiChip = find.text('Selesai');
    await tester.ensureVisible(selesaiChip);
    await tester.pumpAndSettle();
    await tester.tap(selesaiChip);
    await tester.pumpAndSettle();

    expect(find.text('#PY-20240928-03'), findsOneWidget);
    expect(find.text('#PY-20241018-09'), findsNothing);
  });

  testWidgets('Profil and Edit Profil sync updated name back to Beranda', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    expect(find.text('Zela'), findsOneWidget);
    expect(find.text('zelafrisda@gmail.com'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('PinjamYuk v2.4.1'), findsOneWidget);

    await tester.tap(find.text('Edit Profil').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Benny Pratama');
    await tester.pumpAndSettle();

    final saveButton = find.text('Simpan Perubahan');
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Benny Pratama'), findsOneWidget);

    // Verify Beranda greeting reflects updated name
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    expect(find.text('Halo, Benny Pratama!'), findsOneWidget);
  });

  testWidgets('Bantuan menu opens Pusat Bantuan with guides, FAQ accordion, and search', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    final helpTile = find.text('Bantuan');
    await tester.ensureVisible(helpTile);
    await tester.pumpAndSettle();
    await tester.tap(helpTile);
    await tester.pumpAndSettle();

    expect(find.text('Pusat Bantuan'), findsOneWidget);
    expect(find.text('Online 24/7'), findsOneWidget);
    expect(find.text('4 Jawaban'), findsOneWidget);

    // Expand FAQ item
    final ktpQuestion = find.text(
      'Bagaimana syarat dan cara verifikasi identitas (KTP)?',
    );
    await tester.ensureVisible(ktpQuestion);
    await tester.pumpAndSettle();
    await tester.tap(ktpQuestion);
    await tester.pumpAndSettle();

    expect(find.textContaining('Unggah foto e-KTP'), findsOneWidget);

    // Search FAQ for "QRIS"
    final searchField = find.byType(TextField);
    await tester.ensureVisible(searchField);
    await tester.pumpAndSettle();
    await tester.enterText(searchField, 'QRIS');
    await tester.pumpAndSettle();

    expect(find.text('1 Jawaban'), findsOneWidget);
    expect(
      find.text('Metode pembayaran apa saja yang didukung?'),
      findsOneWidget,
    );
  });

  testWidgets('Dark and Light theme modes toggle cleanly from TopBar and Profil', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    // Initially light mode
    Scaffold scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(scaffold.backgroundColor, const Color(0xFFF4F7FB));

    // Toggle to dark mode via HomeTopBar icon
    await tester.tap(find.byIcon(Icons.dark_mode_rounded).first);
    await tester.pumpAndSettle();

    scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(scaffold.backgroundColor, const Color(0xFF0B1120));
    expect(find.byIcon(Icons.light_mode_rounded), findsAtLeastNWidgets(1));

    // Navigate to Profil and toggle back to light mode via Mode Gelap switch
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    expect(find.text('Mode Gelap'), findsOneWidget);
    await tester.tap(find.text('Mode Gelap'));
    await tester.pumpAndSettle();

    scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(scaffold.backgroundColor, const Color(0xFFF4F7FB));
  });

  testWidgets('Order review dialog supports star rating, avoids controller error, and adds review to product', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();

    final ulasButton = find.text('Ulas');
    await tester.ensureVisible(ulasButton);
    await tester.pumpAndSettle();
    await tester.tap(ulasButton);
    await tester.pumpAndSettle();

    expect(find.text('Ulas Tenda Dome Eiger 4P + Lampu'), findsOneWidget);
    expect(find.text('5 / 5 • Sangat puas!'), findsOneWidget);

    // Canceling should dispose safely without TextEditingController errors
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    // Re-open review dialog and validate empty submission
    await tester.tap(find.text('Ulas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kirim Ulasan'));
    await tester.pumpAndSettle();
    expect(find.text('Tulis ulasan terlebih dahulu'), findsOneWidget);

    // Select 4 stars and write review
    await tester.tap(find.byTooltip('4 bintang'));
    await tester.pumpAndSettle();
    expect(find.text('4 / 5 • Puas'), findsOneWidget);

    await tester.enterText(
      find.byType(TextField),
      'Tenda nyaman dan bersih saat dipakai camping',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Kirim Ulasan'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.text(
        'Ulasan 4 bintang untuk Tenda Dome Eiger 4P + Lampu berhasil dikirim!',
      ),
      findsOneWidget,
    );
    expect(find.text('Diulas (4★)'), findsOneWidget);

    // Open the product directly from the SnackBar "Lihat Produk" action
    await tester.tap(find.text('Lihat Produk'));
    await tester.pumpAndSettle();

    expect(find.text('Tenda Camping Quechua Arpenaz 4.1'), findsOneWidget);
    expect(find.text('4,4'), findsOneWidget);
    expect(find.text('(2 ulasan • 85 sewa)'), findsOneWidget);
    expect(find.text('4.4 / 5'), findsOneWidget);
    expect(
      find.text('"Tenda nyaman dan bersih saat dipakai camping"'),
      findsOneWidget,
    );
    expect(find.text('4.0'), findsOneWidget);

    // Open "Lihat Semua" reviews sheet and verify both reviews and stars appear
    final seeAll = find.text('Lihat Semua');
    await tester.ensureVisible(seeAll);
    await tester.pumpAndSettle();
    await tester.tap(seeAll);
    await tester.pumpAndSettle();

    expect(find.text('Ulasan Tenda Arpenaz 4.1'), findsOneWidget);
    expect(find.text('Dimas Pratama'), findsOneWidget);
    expect(find.text('Zela'), findsNWidgets(2));
    expect(find.text('5.0'), findsOneWidget);
  });

  test('AppController.submitOrderReview updates product rating and avoids duplicates on re-review', () {
    final controller = AppController();
    final completedOrder = controller.orders.last;

    final firstResult = controller.submitOrderReview(
      order: completedOrder,
      rating: 4,
      comment: 'Bagus sekali',
    );
    expect(firstResult, isNotNull);
    expect(firstResult!.reviews.length, 2);
    expect(firstResult.reviews.first.rating, 4.0);
    expect(firstResult.reviews.first.comment, 'Bagus sekali');
    expect(firstResult.rating, 4.4);

    // Re-reviewing the same order updates the review instead of duplicating
    final updatedOrder = controller.orders.last;
    final secondResult = controller.submitOrderReview(
      order: updatedOrder,
      rating: 5,
      comment: 'Sangat memuaskan',
    );
    expect(secondResult, isNotNull);
    expect(secondResult!.reviews.length, 2);
    expect(secondResult.reviews.first.rating, 5.0);
    expect(secondResult.reviews.first.comment, 'Sangat memuaskan');
    expect(secondResult.rating, 4.9);
  });

  testWidgets('Calendar 10-day selection updates duration card, bottom bar, confirmation bill, and order', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(412, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    final cameraCard = find.text('Canon EOS R50 Kit');
    await tester.ensureVisible(cameraCard);
    await tester.pumpAndSettle();
    await tester.tap(cameraCard);
    await tester.pumpAndSettle();

    // Open calendar picker and select a 10-day range on the calendar
    final calendarBtn = find.text('Kalender');
    await tester.ensureVisible(calendarBtn);
    await tester.pumpAndSettle();
    await tester.tap(calendarBtn);
    await tester.pumpAndSettle();

    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 9)); // 10 days inclusive

    final startFinder = find.text('${start.day}').first;
    await tester.ensureVisible(startFinder);
    await tester.tap(startFinder);
    await tester.pumpAndSettle();

    final endFinder = end.month == start.month
        ? find.text('${end.day}').first
        : find.text('${end.day}').at(1);
    await tester.ensureVisible(endFinder);
    await tester.tap(endFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pilih'));
    await tester.pumpAndSettle();

    // Verify duration card, bottom bar, and bill reflect 10 Hari (1 Minggu 450rb + 3 Hari 210rb = Rp660.000)
    expect(find.textContaining('Kalender: 10 Hari'), findsOneWidget);
    expect(find.text('Biaya sewa: Rp660.000'), findsOneWidget);
    expect(find.text('/10 hari'), findsOneWidget);
    expect(find.text('Rp660.000'), findsOneWidget);

    await tester.tap(find.text('Sewa Sekarang').last);
    await tester.pumpAndSettle();

    expect(find.text('Biaya Sewa (10 Hari)'), findsOneWidget);
    expect(find.text('Rp660.000'), findsNWidgets(2));
    expect(find.text('Rp100.000'), findsOneWidget);
    expect(find.text('Rp760.000'), findsOneWidget);

    await tester.tap(find.text('Buat Pesanan Sewa'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan Saya'), findsOneWidget);
    expect(find.textContaining('10 Hari ('), findsOneWidget);
    expect(find.text('Rp760.000'), findsOneWidget);
  });

  testWidgets('Payment flow supports BCA Virtual Account and GoPay/OVO confirmation steps', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();

    final payButton = find.text('Bayar Sekarang');
    await tester.ensureVisible(payButton);
    await tester.pumpAndSettle();
    await tester.tap(payButton);
    await tester.pumpAndSettle();

    // Check BCA Virtual Account step 2
    await tester.tap(find.text('BCA Virtual Account'));
    await tester.pumpAndSettle();
    expect(find.text('Nomor Virtual Account BCA'), findsOneWidget);
    expect(find.text('Konfirmasi Sudah Transfer'), findsOneWidget);

    // Go back to method picker and select GoPay / OVO
    await tester.tap(find.byTooltip('Ganti metode'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('GoPay / OVO'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Aplikasi E-Wallet'), findsOneWidget);
    expect(find.text('Bayar dengan GoPay'), findsOneWidget);

    await tester.tap(find.text('OVO'));
    await tester.pumpAndSettle();
    expect(find.text('Bayar dengan OVO'), findsOneWidget);

    await tester.tap(find.text('Bayar dengan OVO'));
    await tester.pumpAndSettle();

    expect(
      find.text('Pembayaran via OVO berhasil! Pesanan sedang aktif.'),
      findsOneWidget,
    );
    expect(find.text('Sedang Disewa'), findsNWidgets(2));
  });
}
