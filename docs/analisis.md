Analisis Kebutuhan dan Perencanaan Aplikasi PinjamYuk

Penanggung Jawab: Beni

PinjamYuk adalah aplikasi penyewaan barang berbasis mobile yang memudahkan pengguna menyewa berbagai macam barang, mulai dari perlengkapan fotografi, elektronik, camping, fashion, peralatan rumah tangga, perlengkapan bayi, olahraga, alat musik, hingga kendaraan. Pengguna dapat langsung memakai aplikasi tanpa login atau registrasi. Aplikasi juga menyediakan halaman admin untuk mengelola produk, pesanan, pembayaran, pengembalian, dan laporan transaksi.

1. Identifikasi Permasalahan dalam Proses Penyewaan Barang
No	Permasalahan	Dampak
1	Informasi barang yang bisa disewa tersebar dan tidak terpusat (grup chat, media sosial, brosur).	Pengguna sulit menemukan barang dan membandingkan pilihan.
2	Harga sewa, durasi, dan deposit sering tidak dijelaskan di awal.	Muncul kesalahpahaman dan biaya tak terduga.
3	Pengajuan sewa dilakukan manual lewat chat.	Prosesnya lambat, data penyewa mudah tercecer, dan stok sulit dipantau.
4	Pengguna tidak tahu status sewanya (diproses, dipinjam, jatuh tempo).	Pengguna harus bertanya berulang kali ke pemilik barang.
5	Pembayaran dan deposit dicatat manual.	Rawan salah catat dan sulit diverifikasi.
6	Pengembalian barang, keterlambatan, dan kerusakan tidak tercatat rapi.	Denda dan pengembalian deposit menjadi tidak jelas.
7	Admin tidak punya laporan transaksi yang terstruktur.	Sulit memantau pendapatan dan performa barang.
8	Aplikasi sewa pada umumnya mewajibkan registrasi.	Pengguna baru enggan mencoba karena prosesnya terasa merepotkan.
2. Latar Belakang dan Tujuan Pembuatan Aplikasi
Latar Belakang

Kebutuhan akan barang yang hanya dipakai sesekali, seperti kamera untuk acara, tenda untuk berkemah, atau perlengkapan bayi, membuat penyewaan lebih hemat daripada membeli. Namun proses penyewaan yang masih manual membuat pengguna kesulitan mencari barang, mengetahui harga, mengajukan sewa, dan memantau statusnya, sementara pengelola kesulitan mencatat pesanan, pembayaran, dan pengembalian. PinjamYuk dibuat untuk memusatkan seluruh proses tersebut dalam satu aplikasi mobile yang praktis.

Tujuan Aplikasi
Mempermudah pengguna menemukan barang yang ingin disewa.
Menyediakan informasi harga dan durasi penyewaan.
Mempermudah proses pengajuan penyewaan.
Membantu pengguna memantau status penyewaan.
Memudahkan admin mengelola barang dan transaksi.
Membantu pengelolaan pengembalian barang penyewaan.
3. Target Pengguna Aplikasi
Pengguna	Deskripsi	Kebutuhan Utama
Penyewa	Masyarakat umum yang ingin menyewa barang untuk keperluan sementara (mahasiswa, keluarga, pelancong, pekerja kreatif, dan lainnya). Tidak perlu akun.	Mencari barang, melihat detail dan harga, mengajukan sewa, membayar, memantau status.
Admin	Pengelola usaha penyewaan yang menyediakan dan mengelola barang.	Mengelola produk, pesanan, pembayaran, pengembalian, dan laporan transaksi.
4. Kebutuhan Fungsional dan Nonfungsional
Kebutuhan Fungsional

Penyewa :
Kode	Kebutuhan
FR-01	Sistem menampilkan rekomendasi dan kategori barang di halaman beranda.
FR-02	Sistem menampilkan katalog barang.
FR-03	Sistem menyediakan pencarian dan pemilihan barang.
FR-04	Sistem menampilkan detail barang: foto, deskripsi, harga sewa, dan deposit.
FR-05	Sistem memungkinkan penyewa memilih durasi penyewaan dan menghitung total biaya.
FR-06	Sistem menerima data penyewa: nama, nomor WhatsApp, dan informasi yang diperlukan.
FR-07	Sistem memungkinkan penyewa mengajukan penyewaan.
FR-08	Sistem menyediakan proses pembayaran.
FR-09	Sistem menampilkan status penyewaan (diproses, dipinjam, jatuh tempo, selesai).
FR-10	Sistem dapat dipakai tanpa login atau registrasi.

Admin :
Kode	Kebutuhan
FR-11	Admin dapat login ke halaman admin.
FR-12	Admin dapat menambah, mengubah, dan menghapus produk.
FR-13	Admin dapat melihat dan mengelola pesanan penyewaan.
FR-14	Admin dapat memverifikasi pembayaran.
FR-15	Admin dapat mencatat barang yang dikembalikan, memeriksa kondisinya, dan memantau keterlambatan.
FR-16	Admin dapat menghitung denda (jika ada) dan mengelola pengembalian deposit.
FR-17	Admin dapat memperbarui status penyewaan menjadi selesai.
FR-18	Admin dapat melihat laporan transaksi.
Kebutuhan Nonfungsional
Kode	Aspek	Kebutuhan
NFR-01	Kemudahan penggunaan	Tampilan sederhana dan mudah dipahami, dengan alur sewa yang singkat.
NFR-02	Kinerja	Halaman utama dan katalog dimuat dalam waktu wajar (target di bawah 3 detik pada koneksi normal).
NFR-03	Responsif	Tampilan menyesuaikan berbagai ukuran layar perangkat mobile.
NFR-04	Keamanan	Halaman admin hanya dapat diakses setelah login, dan data penyewa hanya dapat dilihat admin.
NFR-05	Keandalan	Data pesanan, pembayaran, dan pengembalian tersimpan konsisten dan tidak hilang.
NFR-06	Ketersediaan	Aplikasi dapat diakses kapan saja melalui internet.
NFR-07	Pemeliharaan	Kode terstruktur dan terdokumentasi agar mudah dikembangkan tim.
NFR-08	Kompatibilitas	Dapat dibuka di peramban mobile modern.

Angka target (misalnya waktu muat) bersifat usulan dan dapat disesuaikan dengan kesepakatan tim.

5. Fitur-Fitur Utama

Sisi penyewa :
Beranda dengan rekomendasi dan kategori barang
Katalog, pencarian, dan filter barang
Detail barang (foto, deskripsi, harga, deposit)
Pemilihan durasi dan perhitungan biaya
Form data penyewa dan pengajuan sewa
Pembayaran
Pemantauan status penyewaan
Akses tanpa login atau registrasi

Sisi admin :
Manajemen produk (tambah, ubah, hapus)
Manajemen pesanan penyewaan
Verifikasi pembayaran
Manajemen pengembalian (kondisi barang, keterlambatan, denda, deposit)
Laporan transaksi
6. Batasan dan Ruang Lingkup Pengembangan
Termasuk dalam Lingkup
Aplikasi berbasis mobile untuk penyewa, tanpa login atau registrasi.
Halaman admin untuk mengelola produk, pesanan, pembayaran, pengembalian, dan laporan transaksi.
Alur lengkap penyewaan: pencarian barang hingga pengembalian dan penyelesaian sewa.
Kategori barang: fotografi, elektronik, camping, fashion, peralatan rumah tangga, perlengkapan bayi, olahraga, alat musik, dan kendaraan.
Di Luar Lingkup (Batasan)
Penyewa tidak dapat menyewakan barang miliknya sendiri; seluruh barang dikelola oleh admin.
Tidak ada akun, profil, atau riwayat sewa berbasis login untuk penyewa.
Tidak mencakup pengiriman atau logistik barang (pengambilan dan pengembalian diatur oleh admin dan penyewa).
Tidak mencakup fitur ulasan, chat langsung di dalam aplikasi, maupun notifikasi otomatis (dapat dipertimbangkan pada pengembangan berikutnya).

Poin "di luar lingkup" adalah usulan awal berdasarkan README; mohon dikonfirmasi dengan tim.

7. Dokumentasi Hasil Analisis Kebutuhan

Dokumen ini adalah hasil analisis kebutuhan dan menjadi acuan untuk tahap desain.
