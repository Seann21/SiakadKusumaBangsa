# SIAKAD SMK Kusuma Bangsa

Sistem Informasi Akademik Sekolah (**SIAKAD**) berbasis web untuk **SMK Kusuma Bangsa** yang dibangun menggunakan **Laravel 6** dan **AdminLTE 3**. Aplikasi ini mengelola kegiatan akademik sekolah secara terpusat, mulai dari jadwal pelajaran harian, presensi guru, manajemen data induk (guru, siswa, kelas, mata pelajaran), hingga pengolahan nilai ulangan, nilai sikap, dan e-rapot semester berdasarkan hak akses pengguna.

---

## Tampilan Aplikasi

### Halaman Login & Akun Demo Interaktif
![Halaman Login SIAKAD](docs/screenshots/login.jpg)

### Portal Admin (Manajemen Pengumuman Akademik)
![Portal Admin Pengumuman](docs/screenshots/admin-pengumuman.png)

### Portal Guru (Presensi Harian Guru)
![Portal Guru Absensi Harian](docs/screenshots/guru-absen.png)

### Portal Siswa / Murid (Rekap Nilai Ulangan & Rapot)
![Portal Murid Nilai](docs/screenshots/murid-nilai.png)

---

## Fitur Utama

### 1. Dashboard Jadwal & Informasi Real-Time
- Menampilkan jadwal pelajaran yang sedang berlangsung secara otomatis berdasarkan hari dan jam aktif server/klien (AJAX polling).
- Mendeteksi waktu upacara bendera, jam istirahat, jam pulang sekolah, serta hari libur secara otomatis.
- Menampilkan indikator warna kehadiran pengajar pada setiap kelas aktif (`Hadir`, `Izin`, `Bertugas Keluar`, `Sakit`, `Terlambat`, `Tanpa Keterangan`).
- Papan pengumuman akademik sekolah yang dapat diperbarui oleh Admin menggunakan editor *rich text*.

### 2. Hak Akses Multi-Role
Sistem membagi hak akses melalui middleware khusus untuk empat peran:
- **Admin:** Akses penuh ke statistik dashboard, seluruh Master Data, *Import/Export* Excel, cetak PDF, pemantauan nilai & absensi guru, manajemen pengumuman, serta pemulihan data terhapus (*View Trash* / *Soft Deletes*).
- **Operator:** Mengelola Master Data operasional, jadwal, absensi guru, dan pengumuman tanpa akses ke menu penghapusan permanen (*Trash*) maupun manajemen user level Admin.
- **Guru:** Melakukan presensi harian menggunakan Nomor ID Card, melihat jadwal mengajar, mengatur KKM beserta deskripsi predikat (`A`, `B`, `C`, `D`), serta menginput Nilai Ulangan (`ULHA 1`, `ULHA 2`, `UTS`, `ULHA 3`, `UAS`), Nilai Sikap (khusus guru pengampu PAI & PPKn), dan Nilai Rapot (Pengetahuan & Keterampilan).
- **Siswa (Murid):** Melihat jadwal pelajaran kelas, rekap nilai ulangan, nilai sikap, serta hasil e-rapot semester secara daring.

### 3. Pengolahan Dokumen & Pemulihan Data
- **Import & Export Excel:** Mendukung unggah dan unduh data massal berformat `.xlsx` untuk data Guru, Siswa, dan Jadwal Pelajaran.
- **Cetak Laporan PDF:** Mencetak daftar siswa per kelas dan jadwal pelajaran kelas ke dalam dokumen PDF siap cetak.
- **Recycle Bin (Soft Deletes):** Data yang dihapus tersimpan terlebih dahulu di menu *View Trash* sehingga Admin dapat melakukan *Restore* atau penghapusan permanen (*Force Delete*).

---

## Teknologi & Paket yang Digunakan

### Backend
| Komponen | Teknologi / Paket | Kegunaan |
| :--- | :--- | :--- |
| **Bahasa Pemrograman** | PHP `^7.2 \| ^8.0` (kompatibel PHP 8.1) | Bahasa utama sisi server |
| **Framework Web** | Laravel `^6.20` | Arsitektur MVC, routing, autentikasi, Eloquent ORM, middleware |
| **Database** | MySQL / MariaDB | Penyimpanan data relasional akademik (`siakad_sekolah`) |
| **Excel Processing** | `maatwebsite/excel` (`^3.1`) | Import & export data Guru, Siswa, dan Jadwal ke spreadsheet |
| **PDF Generator** | `barryvdh/laravel-dompdf` (`^0.8.7`) | Pembuatan laporan PDF jadwal kelas dan daftar siswa |
| **Notifikasi Server** | `yoeunes/toastr` & `uxweb/sweet-alert` | Flash notification untuk umpan balik aksi CRUD |

### Frontend
| Komponen | Teknologi / Library | Kegunaan |
| :--- | :--- | :--- |
| **Template Engine & UI** | Laravel Blade, Bootstrap 4, AdminLTE 3 | Struktur antarmuka responsif dan layout dashboard |
| **Interaktivitas & AJAX** | jQuery | Validasi login real-time, pembaruan jadwal aktif, input nilai dinamis |
| **Tabel Data** | DataTables (Bootstrap 4) | Pencarian, pengurutan (*sorting*), dan paginasi tabel data |
| **Visualisasi Grafik** | Chart.js | Grafik statistik rasio guru, siswa, dan distribusi jurusan di Dashboard Admin |
| **Rich Text Editor** | Summernote | Editor WYSIWYG untuk menyusun pengumuman akademik |
| **Komponen Form & Alert** | Select2, iCheck Bootstrap, Toastr, SweetAlert2 | Dropdown pencarian, input form, dan dialog konfirmasi |
| **Ikon & Aset Build** | Font Awesome 5, Laravel Mix (Webpack) | Ikon antarmuka dan kompilasi aset CSS/JS |

---

## Akun Demo

Halaman login dilengkapi panel akun demo sekali klik (*one-click auto-fill*). Anda juga dapat masuk secara manual menggunakan kredensial berikut:

| Peran (Role) | Nama | Email | Password |
| :--- | :--- | :--- | :--- |
| **Admin** | Admin | `admin123@gmail.com` | `admin123` |
| **Guru** | Suwanto | `suwanto123@gmail.com` | `suwanto123` |
| **Murid (Siswa)** | Handika | `handika234@gmail.com` | `handika234` |

---

## Panduan Instalasi Lokal

### Prasyarat
- **PHP** `>= 7.2` hingga `8.1` (disertai ekstensi `pdo_mysql`, `mbstring`, `gd`, `zip`, `xml`)
- **Composer** `2.x`
- **MySQL** `5.7+` / `8.0+` atau **MariaDB** (misalnya melalui Laragon atau XAMPP)

### Langkah Instalasi

1. **Clone repositori ini**
   ```bash
   git clone <url-repository-anda>
   cd SiakadKusumaBangsa
   ```

2. **Instal dependensi PHP melalui Composer**
   ```bash
   composer install --ignore-platform-reqs
   ```

3. **Salin file konfigurasi `.env` dan buat Application Key**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

4. **Sesuaikan konfigurasi database di file `.env`**
   ```env
   APP_NAME="SIAKAD Kusuma Bangsa"
   APP_ENV=local
   APP_DEBUG=true
   APP_URL=http://127.0.0.1:8000

   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=siakad_sekolah
   DB_USERNAME=root
   DB_PASSWORD=
   ```

5. **Siapkan database `siakad_sekolah`**
   - Buat database kosong bernama `siakad_sekolah` di MySQL/phpMyAdmin.
   - **Opsi A (Direkomendasikan, lengkap dengan akun demo & data akademik contoh):**
     Import file [`database/siakad_sekolah.sql`](database/siakad_sekolah.sql) ke database `siakad_sekolah`:
     ```bash
     mysql -u root -p siakad_sekolah < database/siakad_sekolah.sql
     ```
   - **Opsi B (Database kosong dengan data referensi awal):**
     ```bash
     php artisan migrate --seed
     ```

6. **Jalankan server pengembangan Laravel**
   ```bash
   php artisan serve
   ```
   Buka `http://127.0.0.1:8000` pada browser.

---

## Struktur Direktori Penting

```text
SiakadKusumaBangsa/
├── app/
│   ├── Exports/            # Kelas export Excel (Guru, Siswa, Jadwal)
│   ├── Imports/            # Kelas import Excel (Guru, Siswa, Jadwal)
│   ├── Http/
│   │   ├── Controllers/    # Logika bisnis akademik, nilai, rapot, user
│   │   └── Middleware/     # Proteksi rute berdasarkan role (Admin, Guru, Siswa, Trash)
│   └── *.php               # Model Eloquent (Guru, Siswa, Kelas, Mapel, Jadwal, Nilai, Rapot, Sikap, Ulangan)
├── database/
│   ├── migrations/         # Skema 18 tabel database SIAKAD
│   ├── seeds/              # Seeder data referensi (Hari, Kehadiran, Paket Jurusan, Ruang, User)
│   └── siakad_sekolah.sql  # Dump SQL siap pakai beserta akun demo & data contoh
├── docs/
│   └── screenshots/        # Cuplikan layar antarmuka aplikasi
├── public/                 # Aset statis, plugin AdminLTE, dan foto profil
├── resources/
│   └── views/              # Template Blade (auth, admin, guru, siswa, template_backend)
└── routes/
    └── web.php             # Definisi seluruh rute aplikasi web
```

---

## Lisensi

Proyek ini dirilis dengan lisensi [MIT](https://opensource.org/licenses/MIT).

