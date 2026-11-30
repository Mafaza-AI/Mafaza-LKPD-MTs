GENERATOR PROMPT LKPD MTs - PAKET GITHUB PAGES

Isi paket:
- index.template.html : sumber halaman (berisi penanda alamat situs untuk pratinjau WhatsApp)
- index.html          : hasil jadi (dibuat ulang otomatis oleh deploy-github.bat)
- Mafaza_GP.png       : logo (transparan). Dipakai di kiri atas halaman, ikon tab browser, dan pratinjau WhatsApp
- Mafaza_GP_asli.png  : logo ukuran asli (arsip, tidak dipakai situs)
- deploy-github.bat   : skrip upload ke GitHub dan aktifkan Pages
- .nojekyll           : agar GitHub Pages menayangkan file apa adanya

Cara pakai:
1. Ekstrak semua isi zip ke satu folder (jangan pisahkan file).
2. Pasang Git (https://git-scm.com/download/win). Opsional: GitHub CLI (https://cli.github.com) untuk mode otomatis.
3. Klik dua kali deploy-github.bat, isi username GitHub dan nama repository.
   Skrip otomatis mengisi alamat situs ke tag pratinjau (og:image) di index.html.
4. Mode otomatis (ada GitHub CLI): repository dibuat dan Pages diaktifkan sendiri.
   Mode manual: buat repository kosong di github.com/new, lalu ikuti petunjuk di layar.
5. Situs aktif di https://USERNAME.github.io/NAMA-REPO/ dalam 1-3 menit.

Pratinjau WhatsApp:
- Judul: Mafaza GP - Generator Prompt. Deskripsi: Generator Prompt Worksheet. Gambar: Mafaza_GP.png.
- WhatsApp menyimpan pratinjau lama. Jika belum berubah, kirim link dengan tambahan ?v=2 di belakangnya.
- Gambar pratinjau harus bisa dibuka publik, jadi repository harus Public.

Untuk update: ubah index.template.html (bukan index.html), lalu jalankan lagi deploy-github.bat.


Catatan versi LKPD MTs:
- Kelas 7, 8, 9 MTs (usia 12-13, 13-14, 14-15 tahun). Kelas 7-8 = Fase D, kelas 9 = Fase E (Kurikulum Merdeka Madrasah).
- Mata pelajaran mengikuti struktur kurikulum MTs menurut KMA No. 1503 Tahun 2025 (perubahan atas KMA 450/2024): Al-Qur'an Hadis, Akidah Akhlak, Fikih, Sejarah Kebudayaan Islam (SKI), Bahasa Arab, Pendidikan Pancasila, Bahasa Indonesia, Matematika, IPA, IPS, Bahasa Inggris, PJOK, Informatika, Seni dan Budaya, Prakarya (pilihan), Koding dan Kecerdasan Artifisial (pilihan), Muatan Lokal dan Kekhasan Madrasah, serta Projek Kokurikuler (Panca Cinta, pengganti P5RA). Total 18 pilihan mata pelajaran. Pilihan agama selain Islam dihapus.
- 822 paket siap pakai (602 gaya standar + 220 paket bergaya Kartun chibi bertanda "Chibi"; kelas 7: 248, kelas 8: 304, kelas 9: 270), 56 jenis aktivitas, tombol coba lagi, dan Generator Kode (labirin, cari kata, teka-teki silang, sandi Caesar).
- Aktivitas baru: Tajwid dan Tilawah, Telaah Ayat dan Hadis, Kosakata Arab dan Mufradat, Qawaid dan Tarakib, Tata Cara Ibadah, Kisah Teladan dan Hikmah, Hitungan Fikih dan Zakat, Muhasabah Panca Cinta, Rencana Projek Kokurikuler.
- Pengaman untuk mapel agama: prompt melarang AI menulis ayat atau hadis Arab di gambar (rawan salah huruf; siswa menempel dari mushaf), dan melarang menggambarkan wujud Nabi, Rasul, malaikat, dan sahabat. Tetap periksa ayat, hadis, dan tulisan Arab hasil AI sebelum dicetak.
- Opsi baru: tulisan "Bismillahirrahmanirrahim" di bagian atas halaman (Pengaturan Halaman).
- Daftar topik per mata pelajaran adalah contoh umum. Sesuaikan dengan modul ajar dan buku madrasah Anda.
- Pencarian: kolom cari di Paket Siap Pakai dan Ide Tema Umum. Daftar tema, topik, dan gaya visual menyesuaikan kelas dan mata pelajaran (tanda bintang = gaya disarankan).
- Tampilan: latar gelap (#0b1120) mengikuti contoh, aksen biru tua, judul putih, judul tetap satu baris sejajar logo di layar HP.
- Generator Kode disembunyikan. Muncul otomatis hanya jika aktivitas terkait dicentang: Teka-Teki Silang, Cari Kata, Sandi dan Kriptografi (sandi Caesar), atau Labirin (labirin logika). Contoh kata dan petunjuk menyesuaikan mata pelajaran yang dipilih.
- Video tutorial YouTube melayang di pojok kanan bawah: awalnya berupa stiker tombol play; klik untuk membuka, bisa diperkecil, diperbesar, atau ditutup (kembali menjadi stiker). Tautan: https://youtu.be/KZ8uK8YmZDI
- Pratinjau WhatsApp dan ikon tab memakai Mafaza_GP.png (latar transparan, 512x512) dengan deskripsi "Generator Prompt LKPD Tingkat MTs". Pratinjau WhatsApp hanya muncul jika situs sudah diunggah ke GitHub Pages (alamat https), bukan dari file lokal.
- Gaya visual baru untuk mapel agama: "Ornamen geometri Islami" dan "Siluet dan ikon (tanpa wajah)".
- Gaya visual baru: "Kartun chibi" (karakter siswa berkepala besar, mata besar, warna pastel). Tersedia di semua kelas dan mapel, jadi ikut direkomendasikan (bertanda bintang) untuk semua mapel kecuali SKI. Paket bergaya chibi memilih gaya ini otomatis. Paket chibi tidak dibuat untuk topik yang menyangkut Nabi, Rasul, malaikat, sahabat, dan tokoh nyata.
