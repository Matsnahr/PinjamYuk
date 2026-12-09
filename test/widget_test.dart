import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pinjam_yuk/main.dart';

void main() {
  testWidgets('PinjamYuk home screen renders key sections and filters items', (
    WidgetTester tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const PinjamYukApp());
    await tester.pumpAndSettle();

    expect(find.text('PinjamYuk'), findsOneWidget);
    expect(find.text('Halo, Benny!'), findsOneWidget);
    expect(find.text('Terverifikasi'), findsOneWidget);
    expect(find.text('Butuh barang tanpa harus\nbeli?'), findsOneWidget);
    expect(find.text('Kategori Pilihan'), findsOneWidget);
    expect(find.text('Produk Terpopuler'), findsOneWidget);

    expect(find.text('Canon EOS R50 Kit'), findsOneWidget);
    expect(find.text('Tenda Arpenaz 4.1'), findsOneWidget);
    expect(find.text('Epson EB-X500'), findsOneWidget);
    expect(find.text('DJI Mic 2 Wireless'), findsOneWidget);

    expect(find.text('Jaminan PinjamYuk Direct'), findsOneWidget);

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

  testWidgets('Tapping product opens Detail Barang screen and switches duration', (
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
    expect(find.text('Deposit: Rp200.000'), findsOneWidget);
    expect(find.text('Pilihan Durasi Sewa'), findsOneWidget);
    expect(find.text('Deskripsi Barang'), findsOneWidget);
    expect(find.text('Kelengkapan Paket Sewa'), findsOneWidget);
    expect(find.text('Ulasan Penyewa'), findsOneWidget);
    expect(find.text('1/3'), findsOneWidget);

    // Select 3 Hari duration and verify bottom bar price updates
    final threeDaysOption = find.text('3 Hari');
    await tester.ensureVisible(threeDaysOption);
    await tester.pumpAndSettle();
    await tester.tap(threeDaysOption);
    await tester.pumpAndSettle();

    expect(find.text('/3 hari'), findsOneWidget);
    expect(find.text('Rp210.000'), findsNWidgets(2));
  });

  testWidgets('Pesanan tab renders rental orders and filters by status', (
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
    expect(find.text('Sedang Disewa'), findsOneWidget);
    expect(find.text('Menunggu Bayar'), findsNWidgets(2));
    expect(find.text('Selesai Disewa'), findsOneWidget);

    // Filter to Selesai
    final selesaiChip = find.text('Selesai');
    await tester.ensureVisible(selesaiChip);
    await tester.pumpAndSettle();
    await tester.tap(selesaiChip);
    await tester.pumpAndSettle();

    expect(find.text('#PY-20240928-03'), findsOneWidget);
    expect(find.text('#PY-20241018-09'), findsNothing);
  });
}
