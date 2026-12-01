# Jelajah Masjid

Aplikasi Flutter sederhana untuk melihat lokasi masjid di Kota Bandung. Project
ini mencakup alur autentikasi, peta interaktif, daftar masjid, navigasi, dan
halaman About.

![Tampilan 1](gambar1.png)
![Tampilan 2](gambar2.png)
![Tampilan 3](gambar3.png)

## Fitur

- Splash screen dan halaman login/register dengan validasi form.
- Peta masjid interaktif menggunakan [`flutter_map`](https://pub.dev/packages/flutter_map)
  dan tile [OpenStreetMap](https://www.openstreetmap.org/copyright).
- Daftar masjid dan detail alamat/deskripsi.
- Navigasi bawah: Peta, Daftar, dan Tentang.
- Halaman About dengan teks copyright yang dapat disesuaikan.

## Menjalankan aplikasi

```shell
flutter pub get
flutter run
```

Jalankan pemeriksaan dan test dengan:

```shell
flutter analyze
flutter test
```

## Catatan

- Login dan register hanya simulasi lokal; belum terhubung ke backend.
- Data lokasi dan alamat merupakan contoh. Periksa kembali sebelum digunakan
  sebagai direktori nyata.
- Peta membutuhkan koneksi internet. OpenStreetMap tile attribution ditampilkan
  di atas peta; gunakan tile server sesuai kebijakan penggunaan OpenStreetMap.
- Ganti `Nama_NPM` pada halaman Tentang dengan nama dan NPM pemilik project.