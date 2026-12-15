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
    RentalCategory(
      id: 'Kendaraan',
      label: 'Kendaraan',
      icon: Icons.two_wheeler_rounded,
    ),
    RentalCategory(
      id: 'Sepatu',
      label: 'Sepatu',
      icon: Icons.hiking_rounded,
    ),
    RentalCategory(
      id: 'Olahraga',
      label: 'Olahraga',
      icon: Icons.sports_tennis_rounded,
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
    RentalItem(
      id: 'vespa-primavera-150',
      name: 'Vespa Primavera 150',
      fullName: 'Vespa Primavera 150 i-get ABS (Milik Pribadi)',
      category: 'Kendaraan',
      imageAsset: 'assets/images/vespa_primavera.jpg',
      galleryAssets: [
        'assets/images/vespa_primavera.jpg',
      ],
      rating: 4.9,
      rentCount: 32,
      pricePerDay: 150000,
      priceLabel: 'Rp150rb',
      depositAmount: 500000,
      isOfficialGear: false,
      description:
          'Motor matic Vespa Primavera 150 terawat milik pribadi. Mesin halus, bensin irit, cocok untuk keliling kota, sesi foto prewedding, atau acara akhir pekan.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 150000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 420000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 900000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Unit Vespa Primavera 150 + STNK',
          subtitle: 'Pajak hidup & servis rutin resmi',
          icon: Icons.two_wheeler_rounded,
        ),
        PackageIncludeItem(
          title: '2x Helm Half-Face SNI',
          subtitle: 'Visor bening & busa bersih wangi',
          icon: Icons.sports_motorsports_outlined,
        ),
        PackageIncludeItem(
          title: '1x Jas Hujan & Kunci Ganda',
          subtitle: 'Tersimpan rapi di bagasi jok',
          icon: Icons.lock_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Bagas Saputra',
          initials: 'BS',
          timeAgo: '3 hari lalu',
          rating: 5.0,
          comment:
              'Vespanya bersih dan tarikan enteng banget. Pemiliknya juga fleksibel soal jam serah terima.',
        ),
      ],
    ),
    RentalItem(
      id: 'brompton-c-line',
      name: 'Brompton C Line',
      fullName: 'Sepeda Lipat Brompton C Line Explore 6-Speed',
      category: 'Kendaraan',
      imageAsset: 'assets/images/brompton_c_line.jpg',
      galleryAssets: [
        'assets/images/brompton_c_line.jpg',
      ],
      rating: 4.9,
      rentCount: 24,
      pricePerDay: 120000,
      priceLabel: 'Rp120rb',
      depositAmount: 400000,
      isOfficialGear: false,
      description:
          'Sepeda lipat Brompton 6-speed milik pribadi yang ringkas masuk bagasi mobil maupun MRT. Cocok untuk car free day dan gowes santai di dalam kota.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 120000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 330000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 700000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Sepeda Lipat Brompton C Line',
          subtitle: 'Rem pakem & perpindahan gigi mulus',
          icon: Icons.pedal_bike_rounded,
        ),
        PackageIncludeItem(
          title: '1x Helm Sepeda & Lampu LED',
          subtitle: 'Aman dipakai pagi maupun malam',
          icon: Icons.light_mode_outlined,
        ),
        PackageIncludeItem(
          title: '1x Pompa Mini & Kunci Lipat',
          subtitle: 'Praktis dibawa di tas depan',
          icon: Icons.build_outlined,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'kevin Haryanto',
          initials: 'KH',
          timeAgo: '5 hari lalu',
          rating: 5.0,
          comment:
              'Lipatannya praktis banget buat naik MRT ke Sudirman. Kondisi sepeda mulus seperti baru.',
        ),
      ],
    ),
    RentalItem(
      id: 'nike-alphafly-3',
      name: 'Nike Alphafly 3',
      fullName: 'Sepatu Lari Nike Alphafly 3 (Size 42)',
      category: 'Sepatu',
      imageAsset: 'assets/images/nike_alphafly_3.jpg',
      galleryAssets: [
        'assets/images/nike_alphafly_3.jpg',
      ],
      rating: 4.8,
      rentCount: 19,
      pricePerDay: 85000,
      priceLabel: 'Rp85rb',
      depositAmount: 250000,
      isOfficialGear: false,
      description:
          'Sepatu race-day berpelat karbon Nike Alphafly 3 ukuran EU 42 (26.5 cm). Cocok buat kamu yang ingin coba performa sepatu marathon sebelum beli atau ikut event lari.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 85000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 230000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 480000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '2 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1 Pasang Nike Alphafly 3 (EU 42)',
          subtitle: 'Sudah dicuci higienis & disemprot anti-bakteri',
          icon: Icons.directions_run_rounded,
        ),
        PackageIncludeItem(
          title: '1x Tas Sepatu & Silica Gel',
          subtitle: 'Praktis dibawa ke venue race',
          icon: Icons.work_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Reza Mahendra',
          initials: 'RM',
          timeAgo: '4 hari lalu',
          rating: 5.0,
          comment:
              'Bantu banget buat tembus PB di Half Marathon! Sol masih empuk dan sepatu wangi bersih.',
        ),
      ],
    ),
    RentalItem(
      id: 'salomon-x-ultra-4',
      name: 'Salomon X Ultra 4',
      fullName: 'Sepatu Gunung Salomon X Ultra 4 GTX (Size 43)',
      category: 'Sepatu',
      imageAsset: 'assets/images/salomon_x_ultra_4.jpg',
      galleryAssets: [
        'assets/images/salomon_x_ultra_4.jpg',
      ],
      rating: 4.8,
      rentCount: 27,
      pricePerDay: 55000,
      priceLabel: 'Rp55rb',
      depositAmount: 200000,
      isOfficialGear: false,
      description:
          'Sepatu hiking waterproof Gore-Tex ukuran EU 43 (27.5 cm) milik pribadi. Grip Contagrip kuat di jalur basah dan berbatu, pas untuk naik gunung akhir pekan.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 55000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 150000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 310000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '2 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1 Pasang Salomon X Ultra 4 (EU 43)',
          subtitle: 'Dicuci bersih bebas lumpur & cepat kering',
          icon: Icons.hiking_rounded,
        ),
        PackageIncludeItem(
          title: '1x Gaiter Pendek & Dry Bag',
          subtitle: 'Melindungi dari kerikil dan hujan',
          icon: Icons.backpack_outlined,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Ilham Fauzi',
          initials: 'IF',
          timeAgo: '1 minggu lalu',
          rating: 5.0,
          comment:
              'Dipakai ke Gunung Prau pas hujan tetap kering dan gak licin sama sekali.',
        ),
      ],
    ),
    RentalItem(
      id: 'oxford-kulit-pria',
      name: 'Sepatu Oxford Kulit',
      fullName: 'Sepatu Formal Oxford Kulit Asli (Size 42)',
      category: 'Sepatu',
      imageAsset: 'assets/images/oxford_kulit.jpg',
      galleryAssets: [
        'assets/images/oxford_kulit.jpg',
      ],
      rating: 4.7,
      rentCount: 16,
      pricePerDay: 45000,
      priceLabel: 'Rp45rb',
      depositAmount: 150000,
      isOfficialGear: false,
      description:
          'Sepatu formal pria model Oxford kulit cokelat tua ukuran EU 42. Sudah disemir mengilap, cocok untuk wisuda, lamaran, atau meeting penting tanpa harus beli baru.',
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
          price: 250000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1 Pasang Sepatu Oxford Kulit (EU 42)',
          subtitle: 'Insole empuk & sudah disemir rapi',
          icon: Icons.work_outline_rounded,
        ),
        PackageIncludeItem(
          title: '1x Shoe Horn & Dust Bag',
          subtitle: 'Memudahkan pemakaian & penyimpanan',
          icon: Icons.check_circle_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Andika Putra',
          initials: 'AP',
          timeAgo: '5 hari lalu',
          rating: 5.0,
          comment:
              'Pas banget buat acara wisuda kemarin, kulitnya mengilap dan nyaman dipakai seharian.',
        ),
      ],
    ),
    RentalItem(
      id: 'bullpadel-vertex-04',
      name: 'Bullpadel Vertex 04',
      fullName: 'Raket Padel Bullpadel Vertex 04 Carbon',
      category: 'Olahraga',
      imageAsset: 'assets/images/raket_padel.jpg',
      galleryAssets: [
        'assets/images/raket_padel.jpg',
      ],
      rating: 4.9,
      rentCount: 38,
      pricePerDay: 90000,
      priceLabel: 'Rp90rb',
      depositAmount: 300000,
      isOfficialGear: false,
      description:
          'Raket padel performa tinggi berbahan 12K carbon milik pribadi. Overgrip baru dipasang, cocok buat main bareng teman atau latihan sebelum punya raket sendiri.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 90000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 240000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 500000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Raket Bullpadel Vertex 04',
          subtitle: 'Frame bebas retak & overgrip baru',
          icon: Icons.sports_tennis_rounded,
        ),
        PackageIncludeItem(
          title: '1x Tabung Isi 3 Bola Padel',
          subtitle: 'Tekanan bola masih kencang siap tanding',
          icon: Icons.sports_baseball_outlined,
        ),
        PackageIncludeItem(
          title: '1x Tas Padel Thermal',
          subtitle: 'Melindungi raket dari panas berlebih',
          icon: Icons.work_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Tania Larasati',
          initials: 'TL',
          timeAgo: '2 hari lalu',
          rating: 5.0,
          comment:
              'Power smash-nya mantap dan sudah bonus bola padel juga. Hemat daripada sewa di lapangan.',
        ),
      ],
    ),
    RentalItem(
      id: 'wilson-blade-98',
      name: 'Wilson Blade 98 v9',
      fullName: 'Raket Tenis Wilson Blade 98 16x19 v9',
      category: 'Olahraga',
      imageAsset: 'assets/images/raket_tenis.jpg',
      galleryAssets: [
        'assets/images/raket_tenis.jpg',
      ],
      rating: 4.8,
      rentCount: 29,
      pricePerDay: 70000,
      priceLabel: 'Rp70rb',
      depositAmount: 250000,
      isOfficialGear: false,
      description:
          'Raket tenis Wilson Blade 98 v9 grip L2 (4 1/4) dengan senar Luxilon ALU Power 52 lbs. Kontrol sangat presisi untuk pemain intermediate hingga advanced.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 70000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 190000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 390000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Raket Wilson Blade 98 v9',
          subtitle: 'Senar kencang & dampener terpasang',
          icon: Icons.sports_tennis_rounded,
        ),
        PackageIncludeItem(
          title: '1x Kaleng 3 Bola Tenis',
          subtitle: 'Siap dipakai sparing atau latihan',
          icon: Icons.sports_baseball_outlined,
        ),
        PackageIncludeItem(
          title: '1x Cover Raket Wilson',
          subtitle: 'Mudah diselempangkan saat bawa motor',
          icon: Icons.work_outline_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Dito Pradipta',
          initials: 'DP',
          timeAgo: '3 hari lalu',
          rating: 5.0,
          comment:
              'Feel pukulannya enak banget dan senarnya masih segar. Sangat terbantu buat coba sebelum beli.',
        ),
      ],
    ),
    RentalItem(
      id: 'taylormade-stealth-golf',
      name: 'TaylorMade Stealth',
      fullName: 'Full Set Stick Golf TaylorMade Stealth + Stand Bag',
      category: 'Olahraga',
      imageAsset: 'assets/images/golf_set.jpg',
      galleryAssets: [
        'assets/images/golf_set.jpg',
      ],
      rating: 4.9,
      rentCount: 15,
      pricePerDay: 220000,
      priceLabel: 'Rp220rb',
      depositAmount: 600000,
      isOfficialGear: false,
      description:
          'Set lengkap stick golf tangan kanan (Driver, Wood, Iron 5-PW, Sand Wedge, Putter) milik pribadi dalam stand bag ringan. Cocok untuk driving range atau 18-hole.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 220000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 600000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 1250000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '3 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '12x Stick Golf TaylorMade Stealth',
          subtitle: 'Grip bersih & headcover lengkap',
          icon: Icons.golf_course_rounded,
        ),
        PackageIncludeItem(
          title: '1x Stand Bag + Rain Hood',
          subtitle: 'Ringan dan kokoh berdiri di lapangan',
          icon: Icons.work_outline_rounded,
        ),
        PackageIncludeItem(
          title: '6x Bola Golf & Tee Kayu',
          subtitle: 'Bonus siap pakai untuk tee-off',
          icon: Icons.sports_golf_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Hendra Wijaya',
          initials: 'HW',
          timeAgo: '1 minggu lalu',
          rating: 5.0,
          comment:
              'Setnya lengkap dan mulus, jauh lebih hemat dibanding sewa di clubhouse.',
        ),
      ],
    ),
    RentalItem(
      id: 'nintendo-switch-oled',
      name: 'Nintendo Switch OLED',
      fullName: 'Nintendo Switch OLED White + 2 Game Party',
      category: 'Elektronik',
      imageAsset: 'assets/images/switch_oled.jpg',
      galleryAssets: [
        'assets/images/switch_oled.jpg',
      ],
      rating: 5.0,
      rentCount: 47,
      pricePerDay: 65000,
      priceLabel: 'Rp65rb',
      depositAmount: 300000,
      isOfficialGear: false,
      description:
          'Konsol Nintendo Switch OLED pribadi lengkap dengan dock TV dan game party (Mario Kart 8 & Overcooked). Seru untuk nongkrong, staycation, atau perjalanan jauh.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 65000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 175000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 370000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Console Nintendo Switch OLED',
          subtitle: 'Layar mulus terpasang tempered glass',
          icon: Icons.sports_esports_outlined,
        ),
        PackageIncludeItem(
          title: '2x Pasang Joy-Con + Strap',
          subtitle: 'Bisa main bareng hingga 4 orang',
          icon: Icons.gamepad_outlined,
        ),
        PackageIncludeItem(
          title: '1x TV Dock, Kabel HDMI & Charger',
          subtitle: 'Tinggal colok ke TV kamar atau hotel',
          icon: Icons.cable_rounded,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Naufal Hakim',
          initials: 'NH',
          timeAgo: '2 hari lalu',
          rating: 5.0,
          comment:
              'Seru banget buat mabar pas staycation! Joy-Con aman gak ada drift sama sekali.',
        ),
      ],
    ),
    RentalItem(
      id: 'paddle-board-sup',
      name: "Paddle Board SUP 10'6\"",
      fullName: "Inflatable Stand-Up Paddle Board 10'6\" Full Kit",
      category: 'Olahraga',
      imageAsset: 'assets/images/paddle_board.jpg',
      galleryAssets: [
        'assets/images/paddle_board.jpg',
      ],
      rating: 4.8,
      rentCount: 21,
      pricePerDay: 130000,
      priceLabel: 'Rp130rb',
      depositAmount: 350000,
      isOfficialGear: false,
      description:
          'Papan Stand-Up Paddle (SUP) tiup milik pribadi yang mudah dibawa dalam tas ransel. Stabil untuk pemula di pantai tenang, danau, atau kolam besar.',
      durationOptions: [
        RentalDurationOption(
          label: '1 Hari',
          unitLabel: 'hari',
          price: 130000,
        ),
        RentalDurationOption(
          label: '3 Hari',
          unitLabel: '3 hari',
          price: 350000,
        ),
        RentalDurationOption(
          label: '1 Minggu',
          unitLabel: 'minggu',
          price: 750000,
          badgeText: 'Hemat',
        ),
      ],
      packageSummaryLabel: '4 Item Lengkap',
      packageItems: [
        PackageIncludeItem(
          title: '1x Papan SUP Tiup + Fin Lepas-Pasang',
          subtitle: 'Daya tahan hingga 140 kg, anti bocor',
          icon: Icons.surfing_rounded,
        ),
        PackageIncludeItem(
          title: '1x Dayung Aluminium & Ankle Leash',
          subtitle: 'Panjang dayung bisa diatur sesuai tinggi badan',
          icon: Icons.rowing_rounded,
        ),
        PackageIncludeItem(
          title: '1x Pompa Manual Dual-Action & Ransel',
          subtitle: 'Cepat mengembang dalam 8 menit',
          icon: Icons.backpack_outlined,
        ),
      ],
      reviews: [
        RentalReview(
          reviewerName: 'Clara Oktavia',
          initials: 'CO',
          timeAgo: '6 hari lalu',
          rating: 5.0,
          comment:
              'Masuk bagasi mobil dengan mudah dan papannya sangat stabil buat pemula.',
        ),
      ],
    ),
  ];

  static List<RentalItem> get allItems => [
        ...popularItems,
        ...extraCatalogItems,
      ];
}
