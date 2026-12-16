# DOKUMENTASI LENGKAP SISTEM INFORMASI EVENTIX
## Sistem Informasi Manajemen & Pemesanan Tiket Konser Musik (Full-Stack PHP Native Terstruktur)

---

## DAFTAR ISI
1. [Tentang Sistem EVENTIX](#1-tentang-sistem-eventix)
2. [Panduan Instalasi, Menjalankan Lokal & Live Sharing](#2-panduan-instalasi-menjalankan-lokal--live-sharing)
3. [Daftar Akun Login Demo (Pengujian)](#3-daftar-akun-login-demo-pengujian)
4. [Struktur Folder & Penjelasan Fungsi Berkas](#4-struktur-folder--penjelasan-fungsi-berkas)
5. [Skema Database & Relasi Tabel (Entity Relationship)](#5-skema-database--relasi-tabel-entity-relationship)
6. [Alur Bisnis Sistem (User & Admin Journey)](#6-alur-bisnis-sistem-user--admin-journey)
7. [Bedah Kodingan Inti & Konsep Teknis (Bahan Presentasi / Sidang)](#7-bedah-kodingan-inti--konsep-teknis-bahan-presentasi--sidang)
8. [Lampiran Source Code Inti Terpilih](#8-lampiran-source-code-inti-terpilih)
9. [Kesimpulan](#9-kesimpulan)

---

## 1. TENTANG SISTEM EVENTIX

**EVENTIX** adalah aplikasi web full-stack terstruktur yang dibangun khusus untuk manajemen konser musik dan pemesanan tiket resmi (*e-ticketing*) berskala nasional maupun tur artis internasional.

Aplikasi ini dirancang dengan standar arsitektur profesional berbasis **Clean PHP 8+ Native (Terstruktur)**, **MySQL/MariaDB dengan PDO (PHP Data Objects)**, antarmuka modern bertipografi **SF Pro Display** berbasis **Tailwind CSS**, serta interaktivitas real-time menggunakan **Vanilla JavaScript (Fetch API / AJAX)** dan pustaka animasi modern (**GSAP + ScrollTrigger**, **Motion**, serta **Lenis Smooth Scroll**) tanpa ketergantungan framework backend berat.

### Fitur Unggulan Sistem:
1. **Desain Visual Modern & Responsif (SF Pro Display + Animasi Interaktif)**:
   - Komposisi visual bersih dengan lebar kontainer seragam (`max-w-7xl`) di seluruh halaman.
   - Animasi judul per kata saat di-scroll (**GSAP + ScrollTrigger**), animasi masuk & hover kartu (**Motion**), serta *smooth scrolling* (**Lenis**).
   - Navigasi mobile responsif dilengkapi tombol hamburger dan drawer menu interaktif di halaman publik maupun sidebar panel admin.
2. **Katalog & Live Search Real-Time**:
   - Menampilkan **13 jadwal konser musik** (termasuk tur K-Pop dan artis internasional seperti SEVENTEEN, IU, BTS, DAY6, BLACKPINK, wave to earth, aespa, NCT DREAM, TWICE, Stray Kids, TAEYEON, dan BAEKHYUN).
   - Pencarian instan (*asynchronous*) berdasarkan nama konser, artis/band, atau venue tanpa reload halaman melalui `api/events.php`.
   - Konser dengan status **Tiket Habis** tetap dapat diklik (poster, judul, dan tombol) untuk melihat detail acara, denah panggung, dan setlist, sementara kontrol pembelian tiket tetap terkunci (*disabled*).
3. **Halaman Detail Konser Interaktif**:
   - **Denah Panggung & Tata Letak Kursi Interaktif (*Interactive SVG Seating Map*)**: Hover atau klik zona panggung menyorot kategori tiket terkait beserta tooltip harga dan sisa kuota.
   - **Sticky Mobile Action Bar**: Bar melayang di layar ponsel (`< 768px`) yang memudahkan akses cepat ke form pemilihan tiket.
   - **Tombol Bagikan Jadwal (*Share Button*)**: Mendukung Web Share API bawaan perangkat dan salin tautan cepat.
   - **Prediksi Setlist, Ketentuan Masuk & Polling Kuota Live**: Pembaruan ketersediaan tiket otomatis secara berkala melalui `api/check_quota.php`.
4. **Pemesanan Multi-Kategori & Proteksi Race Condition (*Ticket War*)**:
   - Stepper kuantitas tiket dengan kalkulasi subtotal dan grand total otomatis.
   - Menjaga integritas kuota tiket menggunakan **PDO Transaction** dan **Pessimistic Row Locking (`SELECT ... FOR UPDATE`)** agar tidak terjadi *overselling* atau kuota minus.
5. **Checkout Eksklusif QRIS & Countdown Timer 15 Menit**:
   - Metode pembayaran difokuskan secara eksklusif pada **QRIS Standar Pembayaran Nasional** (GoPay Merchant *NAFI, DIGITAL & KREATIF*, NMID `ID1025389679826`) yang mendukung seluruh e-wallet dan mobile banking (GoPay, OVO, DANA, ShopeePay, BCA Mobile, Livin' Mandiri, BRImo, LinkAja).
   - Dilengkapi **Countdown Timer 15 menit** berbasis `localStorage` dengan *progress bar*.
   - Konfirmasi pembayaran instan langsung menerbitkan **E-Ticket QR Code** resmi tanpa antre.
6. **Pembatalan Mandiri, Hapus Pesanan & Pemulihan Kuota Otomatis**:
   - Pengguna dapat membatalkan pesanan yang belum lunas secara mandiri di halaman **Tiket Saya** (`my_orders.php`).
   - Admin dapat melakukan **ACC**, **Tolak / Batalkan** (termasuk pesanan berstatus lunas), maupun **Hapus Permanen** transaksi di `admin/orders.php`, yang secara otomatis mengembalikan seluruh kuota tiket ke database.
7. **Formulir Kontak Riil & Kotak Masuk Admin (`pesan_kontak`)**:
   - Pesan penonton dan pengajuan kemitraan promotor dari `contact.php` disimpan ke database MySQL.
   - Panel Admin dilengkapi halaman **Pesan Masuk** (`admin/messages.php`) dengan badge notifikasi pesan baru, filter status baca, pencarian, modal baca lengkap, tombol balas via email (`mailto:`), toggle status baca, dan hapus pesan.
8. **Panel Administrator Komprehensif**:
   - Manajemen Konser (CRUD + Upload Poster dengan validasi MIME type), Manajemen Kategori & Kuota Tiket, Verifikasi & Kelola Pesanan, serta Manajemen Kotak Masuk Pesan.

---

## 2. PANDUAN INSTALASI, MENJALANKAN LOKAL & LIVE SHARING

### A. Prasyarat Lingkungan (*Environment Prerequisites*)
- **Web Server**: Apache (XAMPP / Laragon / PHP Built-in Server).
- **PHP Version**: PHP 8.0, 8.1, 8.2, atau lebih tinggi dengan ekstensi `pdo_mysql`, `fileinfo`, dan `session` aktif.
- **Database Server**: MySQL 5.7+ atau MariaDB 10.4+.
- **Web Browser**: Google Chrome, Mozilla Firefox, Microsoft Edge, atau Safari.

---

### B. Langkah Instalasi di XAMPP

#### 1. Letakkan Folder Proyek
Salin (*copy*) seluruh folder `eventix` ke dalam direktori root server web Anda (atau konfigurasi DocumentRoot Apache mengarah ke folder proyek):
```text
C:\xampp\htdocs\eventix\
```

#### 2. Jalankan Service XAMPP
Buka **XAMPP Control Panel**, lalu klik tombol **Start** pada modul:
- **Apache** (Port 80/443)
- **MySQL** (Port 3306)

#### 3. Impor Database MySQL
1. Buka browser dan kunjungi: `http://localhost/phpmyadmin/`
2. Klik tab **Databases / Basis data**, masukkan nama database: `eventix`, lalu klik **Create**.
3. Pilih database `eventix` yang baru dibuat di panel sebelah kiri.
4. Klik tab **Import / Impor** pada menu atas.
5. Klik **Choose File / Telusuri**, lalu pilih berkas:
   ```text
   eventix/database/eventix.sql
   ```
6. Gulir ke bawah dan klik tombol **Import / Kirim**.
7. Pastikan seluruh **8 tabel** (`pengguna`, `event`, `konser`, `tiket`, `pesanan`, `detail_pesanan`, `pembayaran`, `pesan_kontak`) berhasil tersedia. *(Jika tabel `pesan_kontak` belum ada pada dump lama, jalankan perintah DDL tabel `pesan_kontak` pada Bagian 5).*

#### 4. Sesuaikan Konfigurasi Database (Jika Diperlukan)
Buka file [config/database.php](file:///d:/nafi/coding/eventix/config/database.php). Konfigurasi bawaan XAMPP standar telah diatur otomatis:
```php
defined('DB_HOST')    or define('DB_HOST', 'localhost');
defined('DB_PORT')    or define('DB_PORT', '3306');
defined('DB_NAME')    or define('DB_NAME', 'eventix');
defined('DB_USER')    or define('DB_USER', 'root');
defined('DB_PASS')    or define('DB_PASS', '');
defined('DB_CHARSET') or define('DB_CHARSET', 'utf8mb4');
```
*Catatan: Jika MySQL Anda memiliki kata sandi root, ubah nilai `DB_PASS` sesuai kata sandi Anda.*

#### 5. Buka Aplikasi di Browser
Akses URL utama melalui browser favorit Anda:
```text
http://localhost/eventix/
```

---

### C. Alternatif Menjalankan Melalui PHP CLI Built-in Server
Jika tidak menggunakan XAMPP, jalankan langsung melalui terminal PowerShell / Command Prompt:
```powershell
cd d:\nafi\coding\eventix
php -S localhost:8000
```
Lalu akses: `http://localhost:8000/`

---

### D. Berbagi Website ke Internet Tanpa Hosting (Cloudflare Tunnel)
Proyek ini dilengkapi skrip siap pakai [share_website.bat](file:///d:/nafi/coding/eventix/share_website.bat) untuk mengekspos server lokal (`http://localhost:80`) ke publik menggunakan **Cloudflare Tunnel (`cloudflared`)**:
1. Pastikan **Apache & MySQL (XAMPP)** sedang menyala.
2. Klik dua kali berkas `share_website.bat`.
3. Tunggu beberapa detik hingga muncul tautan publik berbentuk `https://xxxx.trycloudflare.com`.
4. Tambahkan `/eventix/` di belakang tautan tersebut (contoh: `https://xxxx.trycloudflare.com/eventix/`) untuk dibagikan ke perangkat lain / dosen penguji.
5. Biarkan jendela terminal tetap terbuka selama sesi demo berlangsung.

---

## 3. DAFTAR AKUN LOGIN DEMO (PENGUJIAN)

Sistem telah dilengkapi dengan akun pengujian yang kata sandinya dienkripsi menggunakan algoritma standar **`PASSWORD_BCRYPT`**. Halaman [login.php](file:///d:/nafi/coding/eventix/login.php) dan [register.php](file:///d:/nafi/coding/eventix/register.php) dirancang bersih menggunakan autentikasi email dan kata sandi standar:

| Peran (Role) | Alamat Email | Kata Sandi (Password) | Hak Akses & Menu |
| :--- | :--- | :--- | :--- |
| **Administrator** | `admin@eventix.id` | `admin123` | Akses penuh Panel Admin (`/admin/`): Kelola Konser, Kelola Kategori Tiket, Verifikasi & Kelola Pesanan (ACC / Batalkan / Hapus), dan Kotak Masuk Pesan. |
| **Pengguna / User** | `budi@gmail.com` | `user123` | Jelajahi katalog konser, lihat denah panggung SVG, pemesanan tiket, pembayaran QRIS, pembatalan pesanan mandiri, dan akses E-Ticket QR Code. |

---

## 4. STRUKTUR FOLDER & PENJELASAN FUNGSI BERKAS

Struktur arsitektur folder dirancang modular dengan pemisahan jelas antara konfigurasi, database, controller aksi (*actions*), API JSON, komponen UI, panel admin, dan halaman publik:

```text
eventix/
├── config/
│   ├── database.php            # Koneksi database Singleton berbasis PDO (Exception Error Mode)
│   ├── app.php                 # BASE_URL dinamis, session, role guard, token CSRF, & helper format
│   └── oauth.php               # Konfigurasi pendukung autentikasi eksternal
├── database/
│   ├── eventix.sql             # Skema DDL tabel relasional, FOREIGN KEY CASCADE, & data konser
│   ├── seed_kpop_concerts.php  # Skrip seeder 12+ konser artis internasional & kategori tiket
│   └── generate_posters.py     # Utilitas pembantu pembuatan aset poster
├── assets/
│   ├── css/
│   │   └── style.css           # Styling kustom (SF Pro Display, Hallmark aesthetic, kartu, navbar)
│   ├── images/
│   │   └── qris_payment.png    # Gambar QRIS resmi GoPay Merchant (NAFI, DIGITAL & KREATIF)
│   ├── js/
│   │   ├── animations.js       # Integrasi GSAP + ScrollTrigger, Motion, & Lenis Smooth Scroll
│   │   ├── catalog.js          # Fetch API live search judul/artis/venue & render kartu konser
│   │   └── ticket_booking.js   # Stepper kuantitas, sinkronisasi denah SVG, subtotal, & polling kuota
│   └── uploads/
│       ├── posters/            # Direktori penyimpanan poster konser musik
│       └── payments/           # Direktori arsip bukti pembayaran
├── components/
│   ├── navbar.php              # Navbar atas responsif (desktop + mobile hamburger drawer & JS)
│   ├── footer.php              # Footer informasi navigasi, keamanan, dan layanan pelanggan
│   └── admin_sidebar.php       # Sidebar panel admin responsif + badge counter pesan baru
├── api/
│   ├── events.php              # Endpoint GET JSON: live search jadwal konser di beranda
│   └── check_quota.php         # Endpoint GET JSON: polling sisa kuota tiket real-time
├── actions/
│   ├── auth_login.php          # Proses login: Prepared Statement & password_verify()
│   ├── auth_register.php       # Proses registrasi: validasi server, cek email unik, & password_hash()
│   ├── auth_logout.php         # Pembersihan sesi login dan pengalihan ke beranda
│   ├── order_create.php        # Pembuatan pesanan via PDO Transaction & SELECT FOR UPDATE
│   ├── order_cancel.php        # Pembatalan pesanan mandiri oleh user & restore kuota tiket
│   ├── payment_upload.php      # Konfirmasi pembayaran QRIS & penerbitan E-Ticket instan (Lunas)
│   ├── admin_event_save.php    # Simpan / update data konser (event + konser) & upload poster
│   ├── admin_event_delete.php  # Hapus konser, relasi tiket, dan pembersihan file poster
│   ├── admin_ticket_save.php   # Simpan / update kategori tiket (validasi kuota & harga >= 0)
│   ├── admin_ticket_delete.php # Hapus kategori tiket dari konser
│   ├── admin_payment_verify.php# ACC pesanan (lunas) atau Tolak/Batalkan (restore kuota tiket)
│   ├── admin_order_delete.php  # Hapus permanen pesanan & otomatis kembalikan kuota tiket
│   ├── admin_message_status.php# Ubah status pesan kontak (belum_dibaca / dibaca)
│   └── admin_message_delete.php# Hapus pesan masuk dari tabel pesan_kontak
├── admin/
│   ├── index.php               # Dashboard admin: 4 KPI ringkasan, form konser, & tabel konser
│   ├── tickets.php             # Pemilih konser, form kategori tiket, & tabel kuota tiket
│   ├── orders.php              # Kelola pesanan: filter, pencarian, ACC, Batalkan, & Hapus permanen
│   └── messages.php            # Kotak masuk pesan & kemitraan: filter, baca modal, balas, hapus
├── index.php                   # Beranda utama, hero search, & katalog konser musik
├── detail_event.php            # Detail konser, SVG seating map, setlist, share, & form pesan tiket
├── checkout.php                # Rincian pesanan, countdown 15 menit, QRIS resmi, & konfirmasi bayar
├── my_orders.php               # Riwayat pesanan user, pembatalan mandiri, & modal E-Ticket QR Code
├── about.php                   # Halaman profil & informasi platform EVENTIX
├── faq.php                     # Halaman Pusat Bantuan & Pertanyaan Umum (FAQ)
├── contact.php                 # Halaman Kontak & Kemitraan Promotor (tersimpan ke database)
├── login.php                   # Formulir login pengguna & administrator
├── register.php                # Formulir pendaftaran akun pengguna baru
├── 404.php                     # Halaman kustom galat 404 (Halaman Tidak Ditemukan)
├── share_website.bat           # Skrip 1-klik Cloudflare Tunnel untuk live sharing lokal
└── DOKUMENTASI_LENGKAP_EVENTIX.md # Dokumen spesifikasi & panduan lengkap sistem
```

---

## 5. SKEMA DATABASE & RELASI TABEL (ENTITY RELATIONSHIP)

Database `eventix` terdiri dari **8 tabel** yang dirancang mengikuti kaidah normalisasi relasional dengan `ON DELETE CASCADE` untuk menjaga konsistensi dan integritas referensial:

```mermaid
erDiagram
    PENGGUNA ||--o{ PESANAN : "membuat"
    EVENT ||--|| KONSER : "memiliki rincian musik"
    EVENT ||--|{ TIKET : "memiliki kategori"
    PESANAN ||--|{ DETAIL_PESANAN : "memuat item"
    TIKET ||--o{ DETAIL_PESANAN : "dipesan dalam"
    PESANAN ||--o| PEMBAYARAN : "dibayar via"

    PENGGUNA {
        int id_pengguna PK
        string nama
        string email
        text alamat
        string no_telepon
        string password
        enum role "user, admin"
        timestamp created_at
    }

    EVENT {
        int id_event PK
        string venue
        string nama_event
        date tanggal_event
        time jam_event
        string pengisi_acara
        text deskripsi
        string poster
    }

    KONSER {
        int id_event PK, FK
        text daftar_lagu
        string genre_musik
    }

    TIKET {
        int id_tiket PK
        int id_event FK
        string kategori
        text deskripsi
        int kuota_tersedia
        decimal harga
    }

    PESANAN {
        int id_pesanan PK
        int id_pengguna FK
        datetime tanggal
        decimal harga
        enum status "menunggu, menunggu_verifikasi, lunas, ditolak"
        timestamp created_at
    }

    DETAIL_PESANAN {
        int id_detail_pesanan PK
        int id_pesanan FK
        int id_tiket FK
        int jumlah
        decimal sub_total
    }

    PEMBAYARAN {
        int id_pembayaran PK
        int id_pesanan FK
        datetime tanggal
        string metode
        decimal jumlah
        string bukti_bayar
        enum status "menunggu, lunas, ditolak"
        timestamp created_at
    }

    PESAN_KONTAK {
        int id_pesan PK
        string nama
        string email
        string subjek
        text pesan
        enum status "belum_dibaca, dibaca, dibalas"
        timestamp created_at
    }
```

### Penjelasan Relasi & Tabel:
1. **`event` ke `konser` (One-to-One)**: Setiap event konser terhubung 1:1 dengan tabel `konser` yang menyimpan metadata musik (`genre_musik` dan daftar lagu `daftar_lagu`). Menggunakan `ON DELETE CASCADE`.
2. **`event` ke `tiket` (One-to-Many)**: Satu event konser memiliki banyak kategori tiket (misal: VIP Soundcheck, Platinum, CAT 1–4, Tribune).
3. **`pengguna` ke `pesanan` (One-to-Many)**: Satu pengguna dapat memiliki banyak riwayat transaksi pemesanan.
4. **`pesanan` ke `detail_pesanan` & `tiket` (Many-to-Many via `detail_pesanan`)**: Satu pesanan dapat menampung beberapa kategori tiket sekaligus dengan jumlah dan subtotal masing-masing.
5. **`pesanan` ke `pembayaran` (One-to-One)**: Mencatat metode pembayaran (`QRIS All E-Wallet`), nominal, waktu transaksi, dan status pembayaran.
6. **`pesan_kontak` (Standalone Inbox)**: Menyimpan seluruh pesan pertanyaan penonton dan pengajuan kemitraan promotor yang dikirim melalui halaman `contact.php` untuk dikelola pada `admin/messages.php`.

```sql
-- DDL Tabel pesan_kontak
CREATE TABLE IF NOT EXISTS `pesan_kontak` (
    `id_pesan` int(11) NOT NULL AUTO_INCREMENT,
    `nama` varchar(100) NOT NULL,
    `email` varchar(150) NOT NULL,
    `subjek` varchar(150) NOT NULL,
    `pesan` text NOT NULL,
    `status` enum('belum_dibaca','dibaca','dibalas') NOT NULL DEFAULT 'belum_dibaca',
    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id_pesan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
```

---

## 6. ALUR BISNIS SISTEM (USER & ADMIN JOURNEY)

### A. Alur Pengguna (User Workflow)
```mermaid
flowchart TD
    A(["Pengunjung Buka Beranda"]) --> B["Cari Konser via Live Search"]
    B --> C["Klik Kartu Konser ke detail_event.php (Termasuk Status Habis)"]
    C --> D["Tinjau Denah Panggung SVG, Setlist & Pilih Kuantitas Tiket"]
    D --> E{"Sudah Login?"}
    E -- Belum --> F["Login / Daftar di login.php atau register.php"]
    F --> G["Kembali & Buat Pesanan (Kuota Dikunci FOR UPDATE)"]
    E -- Sudah --> G
    G --> H["Masuk ke checkout.php (Timer 15 Menit & QRIS Resmi)"]
    H --> I{"Keputusan Pembeli"}
    I -- "Scan & Konfirmasi Bayar QRIS" --> J["Status LUNAS & E-Ticket QR Code Langsung Aktif"]
    I -- "Batalkan di my_orders.php" --> K["Status Dibatalkan & Kuota Tiket Otomatis Kembali"]
    J --> L["Buka Modal E-Ticket di my_orders.php saat Masuk Venue"]
```

### B. Alur Administrator (Admin Workflow)
```mermaid
flowchart TD
    A1(["Admin Login admin@eventix.id"]) --> B1["Dashboard admin/index.php (4 KPI Real-Time)"]
    B1 --> C1["Kelola Konser: Tambah / Edit / Upload Poster / Hapus"]
    B1 --> D1["Kelola Tiket (admin/tickets.php): Atur Harga & Kuota"]
    B1 --> E1["Kelola Pesanan (admin/orders.php)"]
    E1 --> F1{"Aksi Pesanan"}
    F1 -- "ACC" --> G1["Status LUNAS via PDO Transaction"]
    F1 -- "Tolak / Batalkan" --> H1["Status Batal & Kuota Tiket Otomatis Dikembalikan"]
    F1 -- "Hapus Permanen" --> I1["Restore Kuota (Jika Belum Batal) & Hapus Transaksi"]
    B1 --> J1["Pesan Masuk (admin/messages.php)"]
    J1 --> K1["Baca Modal Lengkap, Tandai Dibaca, Balas Email, atau Hapus"]
```

---

## 7. BEDAH KODINGAN INTI & KONSEP TEKNIS (BAHAN PRESENTASI / SIDANG)

Bagian ini disusun sebagai bahan referensi teknis untuk presentasi proyek maupun sesi tanya-jawab sidang:

---

### A. Keamanan Database dengan PDO Prepared Statements
**Pertanyaan Penguji**: *"Bagaimana cara sistem Anda mencegah serangan SQL Injection saat pengguna melakukan login, pencarian konser, atau mengirim pesan kontak?"*

**Jawaban & Penjelasan**:
Seluruh interaksi SQL di EVENTIX menggunakan **PDO Prepared Statements** dengan *named placeholders* (`:email`, `:q`, `:id`), tanpa pernah melakukan penggabungan string variabel secara langsung ke query SQL.

```php
// CONTOH KODE: actions/auth_login.php
$stmt = $pdo->prepare("SELECT id_pengguna, nama, email, password, role FROM pengguna WHERE email = :email LIMIT 1");
$stmt->execute([':email' => $email]);
$user = $stmt->fetch(PDO::FETCH_ASSOC);
```
**Cara Kerjanya**:
1. Database mengompilasi struktur query terlebih dahulu (`prepare`), baru kemudian menerima data parameter (`execute`).
2. Input berbahaya seperti `' OR '1'='1` diperlakukan murni sebagai teks literal, sehingga mustahil mengubah logika query SQL.

---

### B. Enkripsi Kata Sandi dengan `password_hash()` dan `password_verify()`
**Pertanyaan Penguji**: *"Mengapa Anda tidak menggunakan MD5 atau SHA1 untuk menyimpan password pengguna?"*

**Jawaban & Penjelasan**:
`MD5` dan `SHA1` rentan terhadap *rainbow table* dan *brute-force*. EVENTIX menggunakan fungsi bawaan PHP modern `password_hash()` dengan algoritma **Bcrypt (`PASSWORD_BCRYPT`)**:

```php
// REGISTRASI (actions/auth_register.php):
$hashedPassword = password_hash($password, PASSWORD_BCRYPT);

// LOGIN (actions/auth_login.php):
if ($user && password_verify($password, $user['password'])) {
    // Kredensial valid
}
```
Setiap proses hashing menghasilkan *cryptographic salt* acak yang unik, sehingga dua akun dengan kata sandi sama akan tetap memiliki hasil hash berbeda di database.

---

### C. Proteksi Ticket War & Race Condition: PDO Transaction + `SELECT ... FOR UPDATE`
**Pertanyaan Penguji**: *"Apa yang terjadi jika sisa kuota tiket tinggal 1, lalu dua pembeli menekan tombol pesan di detik yang bersamaan?"*

**Jawaban & Penjelasan**:
Untuk mencegah *Race Condition* (*overselling* / kuota minus), [actions/order_create.php](file:///d:/nafi/coding/eventix/actions/order_create.php) membungkus proses pemesanan dalam **PDO Transaction Atomik** dengan **Pessimistic Row Locking (`SELECT ... FOR UPDATE`)**:

```php
// CONTOH KODE: actions/order_create.php
$pdo->beginTransaction();

// Kunci baris tiket secara eksklusif di level database
$lockStmt = $pdo->prepare("SELECT id_tiket, kuota_tersedia, harga FROM tiket WHERE id_tiket = :id FOR UPDATE");
$lockStmt->execute([':id' => $ticketId]);
$ticket = $lockStmt->fetch(PDO::FETCH_ASSOC);

if ($ticket['kuota_tersedia'] < $qty) {
    $pdo->rollBack();
    setFlash('error', 'Kuota tiket tidak mencukupi.');
    redirect("detail_event.php?id={$idEvent}");
}

$updateStmt = $pdo->prepare("UPDATE tiket SET kuota_tersedia = kuota_tersedia - :qty WHERE id_tiket = :id");
$updateStmt->execute([':qty' => $qty, ':id' => $ticketId]);

// Simpan pesanan & detail_pesanan...
$pdo->commit();
```
Transaksi pembeli kedua akan ditahan sementara oleh InnoDB hingga transaksi pembeli pertama selesai (`commit`/`rollBack`). Jika kuota sudah habis, pembeli kedua otomatis ditolak dengan aman.

---

### D. Pemulihan (*Restore*) Kuota Otomatis Saat Pembatalan & Penghapusan Pesanan
**Pertanyaan Penguji**: *"Bagaimana sistem memastikan kuota tiket tidak hilang jika pesanan dibatalkan pembeli, ditolak admin, atau dihapus permanen?"*

**Jawaban & Penjelasan**:
Ketiga jalur tersebut (`actions/order_cancel.php`, `actions/admin_payment_verify.php`, dan `actions/admin_order_delete.php`) menggunakan transaksi PDO atomik yang mengecek status pesanan terlebih dahulu (`$currentStatus !== 'ditolak'` agar tidak terjadi *double-restore*), lalu mengembalikan seluruh kuantitas tiket dari `detail_pesanan` ke `tiket.kuota_tersedia`:

```php
// CONTOH KODE: actions/admin_order_delete.php
$pdo->beginTransaction();

if ($currentStatus !== 'ditolak') {
    $stmtItems = $pdo->prepare("SELECT id_tiket, jumlah FROM detail_pesanan WHERE id_pesanan = :id");
    $stmtItems->execute([':id' => $idPesanan]);
    $items = $stmtItems->fetchAll(PDO::FETCH_ASSOC);

    $stmtRestore = $pdo->prepare("UPDATE tiket SET kuota_tersedia = kuota_tersedia + :jumlah WHERE id_tiket = :id_tiket");
    foreach ($items as $item) {
        $stmtRestore->execute([
            ':jumlah'   => (int)$item['jumlah'],
            ':id_tiket' => (int)$item['id_tiket']
        ]);
    }
}

$pdo->prepare("DELETE FROM pesanan WHERE id_pesanan = :id")->execute([':id' => $idPesanan]);
$pdo->commit();
```
Berkat relasi `ON DELETE CASCADE`, penghapusan baris `pesanan` otomatis membersihkan `detail_pesanan` dan `pembayaran` terkait setelah kuota dikembalikan.

---

### E. Live Search, Interactive SVG Seating Map & Real-Time Quota Polling
**Pertanyaan Penguji**: *"Bagaimana katalog konser, denah panggung, dan pembaruan kuota bekerja secara interaktif tanpa reload halaman?"*

**Jawaban & Penjelasan**:
1. **Live Search ([assets/js/catalog.js](file:///d:/nafi/coding/eventix/assets/js/catalog.js))**: Mendengarkan input pencarian dengan *debounce* + `AbortController`, memanggil `api/events.php?q=...`, lalu merender ulang grid kartu konser secara asinkron lengkap dengan *skeleton loading*.
2. **Interactive SVG Seating Map ([detail_event.php](file:///d:/nafi/coding/eventix/detail_event.php))**: Setiap elemen zona SVG (`data-ticket-id`, `data-quota`) terhubung dua arah dengan kartu tiket. Hover menampilkan tooltip melayang, dan klik zona langsung memfokuskan kartu kategori tiket terkait.
3. **Polling Kuota ([assets/js/ticket_booking.js](file:///d:/nafi/coding/eventix/assets/js/ticket_booking.js))**: Melakukan request periodik ke `api/check_quota.php?id_event=...` untuk memperbarui sisa kuota secara live dan menonaktifkan stepper jika tiket terjual habis.

---

### F. Proteksi CSRF, XSS, & Validasi File Upload Poster
1. **Proteksi CSRF**: Setiap formulir `POST` menyertakan token kriptografis melalui `csrf_field()` dan diverifikasi di server menggunakan `csrf_verify()` (`hash_equals`).
2. **Proteksi XSS**: Seluruh data dinamis dari database maupun input pengguna di-escape dengan `htmlspecialchars($str, ENT_QUOTES, 'UTF-8')` di sisi PHP serta `escapeHtml()` di sisi JavaScript.
3. **Validasi Upload Poster (`actions/admin_event_save.php`)**: Memeriksa ukuran berkas, whitelisting ekstensi gambar (`jpg`, `jpeg`, `png`, `webp`), validasi MIME type biner (`finfo_file`), dan pengacakan nama berkas unik.

---

## 8. LAMPIRAN SOURCE CODE INTI TERPILIH

### A. Konfigurasi Inti Aplikasi ([config/app.php](file:///d:/nafi/coding/eventix/config/app.php))
```php
<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

date_default_timezone_set('Asia/Jakarta');

// BASE_URL Otomatis (mendukung localhost & Cloudflare Tunnel HTTPS)
if (!defined('BASE_URL')) {
    $isHttps = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
               || (($_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '') === 'https')
               || (($_SERVER['SERVER_PORT'] ?? 80) == 443);
    $protocol = $isHttps ? 'https://' : 'http://';
    $host = $_SERVER['HTTP_HOST'] ?? 'localhost';
    $scriptDir = str_replace('\\', '/', dirname($_SERVER['SCRIPT_NAME'] ?? ''));
    $pos = strpos($scriptDir, '/eventix');
    $baseFolder = ($pos !== false) ? substr($scriptDir, 0, $pos + 8) : rtrim($scriptDir, '/');
    define('BASE_URL', rtrim($protocol . $host . $baseFolder, '/'));
}

require_once __DIR__ . '/database.php';

function isLoggedIn(): bool { return isset($_SESSION['user']['id_pengguna']); }
function currentUser(): ?array { return $_SESSION['user'] ?? null; }
function isAdmin(): bool { return isLoggedIn() && ($_SESSION['user']['role'] ?? '') === 'admin'; }

function requireLogin(string $redirectTo = 'login.php'): void {
    if (!isLoggedIn()) {
        setFlash('error', 'Silakan login terlebih dahulu untuk mengakses menu ini.');
        redirect($redirectTo);
    }
}

function requireAdmin(string $redirectTo = 'login.php'): void {
    if (!isLoggedIn() || !isAdmin()) {
        setFlash('error', 'Akses ditolak. Halaman khusus Administrator.');
        redirect('index.php');
    }
}

function formatRupiah(float|int|string $angka): string {
    return 'Rp ' . number_format((float)$angka, 0, ',', '.');
}
```

---

### B. Endpoint Live Search Konser ([api/events.php](file:///d:/nafi/coding/eventix/api/events.php))
```php
<?php
require_once __DIR__ . '/../config/app.php';

$query = trim($_GET['q'] ?? '');

$sql = "SELECT 
            e.id_event, e.venue, e.nama_event, e.tanggal_event, e.jam_event, e.pengisi_acara, e.poster,
            k.genre_musik,
            COALESCE(MIN(t.harga), 0) AS harga_termurah,
            COALESCE(SUM(t.kuota_tersedia), 0) AS total_kuota
        FROM event e
        INNER JOIN konser k ON e.id_event = k.id_event
        LEFT JOIN tiket t ON e.id_event = t.id_event
        WHERE 1=1";

$params = [];
if (!empty($query)) {
    $sql .= " AND (e.nama_event LIKE :q OR e.pengisi_acara LIKE :q OR e.venue LIKE :q)";
    $params[':q'] = "%{$query}%";
}

$sql .= " GROUP BY e.id_event ORDER BY e.tanggal_event ASC";
$stmt = $pdo->prepare($sql);
$stmt->execute($params);
$events = $stmt->fetchAll(PDO::FETCH_ASSOC);

jsonResponse(['status' => 'success', 'data' => $events]);
```

---

### C. Penyimpanan Pesan Kontak ke Database ([contact.php](file:///d:/nafi/coding/eventix/contact.php))
```php
if ($_SERVER['REQUEST_METHOD'] === 'POST' && csrf_verify()) {
    $nama   = trim($_POST['nama'] ?? '');
    $email  = trim($_POST['email'] ?? '');
    $subjek = $subjekMap[trim($_POST['subjek'] ?? '')] ?? 'Pertanyaan Umum';
    $pesan  = trim($_POST['pesan'] ?? '');

    if (!empty($nama) && filter_var($email, FILTER_VALIDATE_EMAIL) && !empty($pesan)) {
        $stmt = $pdo->prepare("INSERT INTO pesan_kontak (nama, email, subjek, pesan, status, created_at) 
                               VALUES (:nama, :email, :subjek, :pesan, 'belum_dibaca', NOW())");
        $stmt->execute([
            ':nama'   => $nama,
            ':email'  => $email,
            ':subjek' => $subjek,
            ':pesan'  => $pesan
        ]);
        setFlash('success', 'Pesan Anda telah berhasil dikirim dan tersimpan di sistem!');
    }
}
```

---

## 9. KESIMPULAN

Sistem Informasi **EVENTIX** telah dibangun dan diperbarui secara menyeluruh dengan arsitektur PHP Native terstruktur, antarmuka modern bertipografi SF Pro Display, animasi interaktif (GSAP, Motion, Lenis), denah panggung SVG, pembayaran eksklusif QRIS dengan *countdown timer*, pemulihan kuota tiket otomatis pada pembatalan maupun penghapusan pesanan, serta kotak masuk pesan kontak berbasis database.

Seluruh alur keamanan inti (SQL Injection, XSS, CSRF, Bcrypt Password Hashing, dan Race Condition Locking) telah diterapkan sehingga dokumen ini siap digunakan sebagai laporan proyek, panduan operasional, maupun bahan presentasi/sidang.
