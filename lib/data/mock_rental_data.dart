import 'package:flutter/material.dart';
import 'package:pinjam_yuk/models/rental_category.dart';
import 'package:pinjam_yuk/models/rental_item.dart';

class MockRentalData {
  MockRentalData._();

  static const List<RentalCategory> categories = [
    RentalCategory(
      id: 'all',
      label: 'Semua',
      icon: Icons.grid_view_rounded,
    ),
    RentalCategory(
      id: 'Elektronik',
      label: 'Elektronik',
      icon: Icons.devices_rounded,
    ),
    RentalCategory(
      id: 'Fotografi',
      label: 'Fotografi',
      icon: Icons.camera_alt_outlined,
    ),
    RentalCategory(
      id: 'Outdoor',
      label: 'Outdoor',
      icon: Icons.terrain_outlined,
    ),
    RentalCategory(
      id: 'Acara',
      label: 'Acara',
      icon: Icons.celebration_outlined,
    ),
    RentalCategory(
      id: 'Audio',
      label: 'Audio',
      icon: Icons.mic_none_rounded,
    ),
  ];

  static const List<RentalItem> popularItems = [
    RentalItem(
      id: 'canon-eos-r50',
      name: 'Canon EOS R50 Kit',
      fullName: 'Canon EOS R50 Mirrorless Kit 18–45mm',
      category: 'Fotografi',
      imageAsset: 'assets/images/canon_eos_r50.jpg',
      galleryAssets: [
        'assets/images/canon_eos_r50.jpg',
        'assets/images/canon_eos_r50_rear.jpg',
        'assets/images/canon_eos_r50_kit.jpg',
      ],
      rating: 4.9,
      rentCount: 128,
      pricePerDay: 75000,
      priceLabel: 'Rp75rb',
      depositAmount: 200000,
      description:
          'Kamera mirrorless ultra-compact dengan video 4K & Dual Pixel AF II. Cocok untuk dokumentasi acara, liburan, dan konten media sosial. Dikelola & dirawat 100% langsung oleh tim teknisi.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 75000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 210000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 450000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '5 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Body Canon EOS R50',
          subtitle: 'Cap sensor & strap original terpasang',
          icon: Icons.camera_outlined,
        ),
        PackageIncludeItem(
          title: '1x Lensa RF-S 18–45mm IS STM',
          subtitle: 'Lensa kit serbaguna dengan Image Stabilizer',
          icon: Icons.camera_alt_outlined,
        ),
        PackageIncludeItem(
          title: '2x Baterai & Dual Slot Charger',
          subtitle: 'Baterai penuh siap pakai seharian',
          icon: Icons.battery_charging_full_rounded,
        ),
        PackageIncludeItem(
          title: '1x Tas Kamera & Raincover',
          subtitle: 'Tahan benturan ringan & perlindungan cuaca',
          icon: Icons.work_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Arya Nugraha',
          initials: 'AN',
          timeAgo: '2 hari lalu',
          rating: 5.0,
          comment:
              'Kamera sangat mulus dan batre awet buat motret graduation adek. Kelengkapan tas dan memori sangat siap pakai, teknisinya ramah!',
        ),
      ],
    ),
    RentalItem(
      id: 'tenda-arpenaz-4-1',
      name: 'Tenda Arpenaz 4.1',
      fullName: 'Tenda Camping Quechua Arpenaz 4.1',
      category: 'Outdoor',
      imageAsset: 'assets/images/tenda_arpenaz.jpg',
      galleryAssets: [
        'assets/images/tenda_arpenaz.jpg',
        'assets/images/tenda_arpenaz.jpg',
        'assets/images/tenda_arpenaz.jpg',
      ],
      rating: 4.8,
      rentCount: 85,
      pricePerDay: 40000,
      priceLabel: 'Rp40rb',
      depositAmount: 150000,
      description:
          'Tenda keluarga kapasitas 4 orang dengan ruang tamu luas setinggi 1,9m, tahan air dan angin kencang. Selalu dicuci dan dikeringkan higienis sebelum pengiriman.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 40000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 110000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 240000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Tenda Outer & Inner 4P',
          subtitle: 'Bersih, bebas bau & anti bocor',
          icon: Icons.cabin_outlined,
        ),
        PackageIncludeItem(
          title: '1x Set Frame Fiberglass',
          subtitle: 'Kuat dan mudah dirakit 15 menit',
          icon: Icons.architecture_outlined,
        ),
        PackageIncludeItem(
          title: '16x Pasak & Tali Guyline',
          subtitle: 'Lengkap dengan tas penyimpanan',
          icon: Icons.push_pin_outlined,
        ),
        PackageIncludeItem(
          title: '1x Alas Terpal & Palu Karet',
          subtitle: 'Siap pasang di berbagai medan',
          icon: Icons.layers_outlined,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Dimas Pratama',
          initials: 'DP',
          timeAgo: '4 hari lalu',
          rating: 5.0,
          comment:
              'Tendanya bersih banget, tidak bau apek sama sekali dan pasaknya lengkap. Pas dipakai camping keluarga nyaman sekali.',
        ),
      ],
    ),
    RentalItem(
      id: 'epson-eb-x500',
      name: 'Epson EB-X500',
      fullName: 'Proyektor Epson EB-X500 3LCD 3600 Lumens',
      category: 'Acara',
      imageAsset: 'assets/images/epson_eb_x500.jpg',
      galleryAssets: [
        'assets/images/epson_eb_x500.jpg',
        'assets/images/epson_eb_x500.jpg',
        'assets/images/epson_eb_x500.jpg',
      ],
      rating: 4.9,
      rentCount: 64,
      pricePerDay: 50000,
      priceLabel: 'Rp50rb',
      depositAmount: 200000,
      description:
          'Proyektor 3LCD 3.600 lumens dengan tampilan tajam dan terang bahkan di ruangan bercahaya. Ideal untuk seminar, nobar, maupun acara keluarga.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 50000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 135000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 300000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Unit Proyektor Epson EB-X500',
          subtitle: 'Lampu cerah & filter rutin dibersihkan',
          icon: Icons.videocam_outlined,
        ),
        PackageIncludeItem(
          title: '1x Kabel HDMI 3m & Kabel Power',
          subtitle: 'Kompatibel laptop Windows & Mac',
          icon: Icons.cable_rounded,
        ),
        PackageIncludeItem(
          title: '1x Remote Control',
          subtitle: 'Baterai terpasang siap pakai',
          icon: Icons.settings_remote_outlined,
        ),
        PackageIncludeItem(
          title: '1x Tas Proyektor Tebal',
          subtitle: 'Aman dibawa untuk acara luar ruangan',
          icon: Icons.work_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Nadia Kusuma',
          initials: 'NK',
          timeAgo: '1 minggu lalu',
          rating: 5.0,
          comment:
              'Gambar tajam meski dipakai di ruang rapat siang hari. Kabel HDMI sudah disediakan jadi tinggal colok ke laptop.',
        ),
      ],
    ),
    RentalItem(
      id: 'dji-mic-2',
      name: 'DJI Mic 2 Wireless',
      fullName: 'DJI Mic 2 Dual-Channel Wireless System',
      category: 'Audio',
      imageAsset: 'assets/images/dji_mic_2.jpg',
      galleryAssets: [
        'assets/images/dji_mic_2.jpg',
        'assets/images/dji_mic_2.jpg',
        'assets/images/dji_mic_2.jpg',
      ],
      rating: 5.0,
      rentCount: 92,
      pricePerDay: 45000,
      priceLabel: 'Rp45rb',
      depositAmount: 150000,
      description:
          'Mikrofon nirkabel dual-channel dengan Intelligent Noise Cancelling dan perekaman internal 32-bit float. Cocok untuk wawancara, podcast, dan konten kreator.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 45000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 120000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 270000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '2x Transmitter & 1x Receiver',
          subtitle: 'Sudah ter-pairing dan baterai penuh',
          icon: Icons.mic_none_rounded,
        ),
        PackageIncludeItem(
          title: '1x Charging Case DJI Mic 2',
          subtitle: 'Daya tahan total hingga 18 jam',
          icon: Icons.battery_charging_full_rounded,
        ),
        PackageIncludeItem(
          title: '2x Windscreen Bulu (Deadcat)',
          subtitle: 'Meredam suara angin di luar ruangan',
          icon: Icons.air_rounded,
        ),
        PackageIncludeItem(
          title: '1x Kabel TRS & Adapter USB-C / Lightning',
          subtitle: 'Siap sambung ke kamera & smartphone',
          icon: Icons.usb_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Raka Wijaya',
          initials: 'RW',
          timeAgo: '3 hari lalu',
          rating: 5.0,
          comment:
              'Suaranya jernih banget buat syuting wawancara outdoor. Adapter USB-C dan windscreen sudah lengkap di dalam tas.',
        ),
      ],
    ),
  ];

  static const List<RentalItem> extraCatalogItems = [
    RentalItem(
      id: 'dji-mini-2-se',
      name: 'DJI Mini 2 SE 4K',
      fullName: 'DJI Mini 2 SE 4K Quadcopter Fly More',
      category: 'Elektronik',
      imageAsset: 'assets/images/canon_eos_r50_kit.jpg',
      galleryAssets: [
        'assets/images/canon_eos_r50_kit.jpg',
        'assets/images/canon_eos_r50_rear.jpg',
      ],
      rating: 4.9,
      rentCount: 74,
      pricePerDay: 95000,
      priceLabel: 'Rp95rb',
      depositAmount: 250000,
      description:
          'Drone ringkas 249g dengan kamera 2.7K/4K stabil 3-axis gimbal dan jarak transmisi hingga 10 km. Cocok untuk liputan wisata dan properti.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 95000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 260000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 550000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Drone DJI Mini 2 SE',
          subtitle: 'Gimbal protector & baling-baling cadangan',
          icon: Icons.control_camera_rounded,
        ),
        PackageIncludeItem(
          title: '2x Baterai Flight & Hub Charger',
          subtitle: 'Total waktu terbang hingga 60 menit',
          icon: Icons.battery_charging_full_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Fajar Ramadhan',
          initials: 'FR',
          timeAgo: '5 hari lalu',
          rating: 5.0,
          comment:
              'Drone stabil banget diterbangkan di pantai, baterai dikasih 2 buah dan semua terisi penuh.',
        ),
      ],
    ),
    RentalItem(
      id: 'canon-eos-r50-body',
      name: 'Canon EOS R50 Body Only',
      fullName: 'Canon EOS R50 Mirrorless Camera Body',
      category: 'Elektronik',
      imageAsset: 'assets/images/canon_eos_r50_rear.jpg',
      galleryAssets: [
        'assets/images/canon_eos_r50_rear.jpg',
        'assets/images/canon_eos_r50.jpg',
      ],
      rating: 4.8,
      rentCount: 41,
      pricePerDay: 60000,
      priceLabel: 'Rp60rb',
      depositAmount: 175000,
      description:
          'Body kamera mirrorless Canon EOS R50 dengan layar vari-angle sentuh, siap dipadukan dengan lensa RF atau RF-S milik Anda.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 60000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 165000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 360000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Body Canon EOS R50',
          subtitle: 'Sensor bersih & firmware terbaru',
          icon: Icons.camera_outlined,
        ),
        PackageIncludeItem(
          title: '2x Baterai & Charger',
          subtitle: 'Siap pakai untuk pemotretan seharian',
          icon: Icons.battery_charging_full_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Sinta Dewi',
          initials: 'SD',
          timeAgo: '6 hari lalu',
          rating: 5.0,
          comment:
              'Unit sangat mulus dan bersih, cocok buat tambahan kamera kedua saat event.',
        ),
      ],
    ),
  ];

  static List<RentalItem> get allItems => [
        ...popularItems,
        ...extraCatalogItems,
      ];
}
