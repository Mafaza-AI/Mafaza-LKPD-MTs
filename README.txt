GENERATOR PROMPT LKPD MTs - PAKET GITHUB PAGES

Isi paket:
- index.template.html : sumber halaman (berisi penanda alamat situs untuk pratinjau WhatsApp)
- index.html          : hasil jadi (dibuat ulang otomatis oleh deploy-github.bat)
- Mafaza_GP.png       : logo (transparan). Dipakai di kiri atas halaman, ikon tab browser, dan pratinjau WhatsApp
- deploy-github.bat   : skrip upload PERTAMA KALI (membuat repository baru dan mengaktifkan Pages)
- update-github.bat   : skrip memperbarui repository yang SUDAH ADA di GitHub (riwayat dan file lain tetap aman)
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

Memperbarui repository yang sudah ada di GitHub (pakai update-github.bat):
1. Ekstrak semua isi zip ke satu folder, lalu klik dua kali update-github.bat.
2. Isi username GitHub dan nama repository yang sudah ada (tersimpan di github-config.txt untuk berikutnya, tinggal Enter).
3. Skrip mengunduh repository Anda, menimpa file generator dengan versi terbaru (index.template.html, index.html, Mafaza_GP.png, README.txt, kedua file .bat, .nojekyll), membuat commit, dan mengirimkannya. File lain di repository tidak dihapus dan riwayat commit tetap utuh.
4. Jika Windows atau GitHub meminta login, masuklah dengan akun GitHub Anda. Situs diperbarui dalam 1-3 menit; tekan Ctrl+F5, dan untuk WhatsApp kirim link dengan tambahan ?v=3.
5. Jika tertulis "Tidak ada perubahan", berarti isi GitHub sudah sama dengan folder ini.
Untuk perubahan berikutnya: ubah index.template.html (bukan index.html), lalu jalankan update-github.bat lagi.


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
- Materi Sumber (opsional): tempel teks materi atau unggah file DOCX, PDF, atau TXT. Teks dibaca di browser (tidak dikirim ke server) dan sekitar 3.000 karakter pertamanya disisipkan ke prompt tiap halaman isi sebagai dasar soal dan bacaan. Centang "Saya akan melampirkan file materi langsung ke AI" jika file dilampirkan sendiri ke AI: prompt hanya berisi perintah memakai file lampiran, tanpa menyisipkan teks. Tombol "Hapus materi" mengosongkan semuanya.
- Batasan materi: membaca PDF memerlukan internet (PDF.js dimuat dari cdnjs); DOCX dan TXT bisa dibaca tanpa internet. PDF hasil scan (gambar) dan file .doc lama tidak bisa dibaca; simpan .doc sebagai .docx. Maksimal 20 MB dan 60.000 karakter teks.
- Kondisi awal kosong: semua pilihan (kelas, mapel, topik, tema, aktivitas, gaya visual, gaya halaman, identitas, branding, bundling, ukuran kertas) tidak terpilih. Prompt baru dibuat setelah kelas dan minimal satu jenis aktivitas dipilih. Pilihan yang dikosongkan tidak ikut ditulis ke prompt (ukuran kertas yang kosong memakai A4 potret).
- Rekomendasi AI untuk Jenis Aktivitas (kotak di atas "Soal dan Latihan"): jika dicentang, aktivitas dipilihkan sesuai paket siap pakai, atau sesuai kelas, mata pelajaran, topik, dan tema yang dipilih (diambil dari paket yang paling cocok; jika belum ada kecocokan memakai aktivitas yang paling sering dipakai untuk mapel itu). Pilihan ikut berubah saat kelas, mapel, topik, atau tema diganti. Mengubah centang aktivitas secara manual melepas centang rekomendasi; membatalkan centang rekomendasi mengosongkan semua aktivitas.
- Rekomendasi AI untuk Pengaturan Halaman (kotak di atas "Gaya Visual"): jika dicentang, gaya visual, gaya halaman, blok Profil Tokoh, identitas, Basmalah (untuk mapel agama), bundling, jumlah halaman, dan kunci jawaban dipilihkan sesuai paket, tema, kelas, dan jenis aktivitas yang dicentang (ikut menyesuaikan saat aktivitas berubah). Mengubah salah satu pengaturan di panel melepas centang; membatalkan centang mengosongkan semua pengaturan di panel itu.
- Memilih paket siap pakai otomatis mencentang kedua kotak rekomendasi AI.
- Jumlah per aktivitas: tiap jenis aktivitas yang dicentang menampilkan kotak jumlah (spin button, 1-10) di sisi kanan namanya; disembunyikan jika tidak dicentang. Jumlah = banyaknya aktivitas jenis itu (yang ke-2 dan seterusnya otomatis meminta isi yang berbeda, ditulis "variasi 2" dst.). Total aktivitas maksimal 30. Mengubah jumlah manual melepas centang "Jenis Aktivitas Rekomendasi AI".
- Jumlah rekomendasi AI (saat pilih paket, topik, atau materi sumber): dasar 1 halaman per aktivitas; Matematika kelas 8-9: soal hitung (Pilihan Ganda, Isian Singkat, Uraian, Soal Cerita, Aljabar, Geometri) 2 halaman; Kosakata Arab (Bahasa Arab) dan Vocabulary and Grammar (Bahasa Inggris) 2 halaman; materi sumber >1.500 karakter menambah 1 halaman dan >3.000 karakter menambah 2 halaman untuk aktivitas berbasis soal atau bacaan (maksimal 4). Angka "halaman" pada daftar paket sudah memakai aturan ini.
- Kunci jawaban dirombak agar akurat: prompt tiap halaman soal (jika kunci jawaban dicentang) meminta AI menuliskan "KUNCI HALAMAN n" dalam teks balasan beserta format yang sesuai jenis aktivitas, dan memeriksa ulang jawaban terhadap soal yang benar-benar tertulis di gambar. Halaman Kunci Jawaban lalu menyalin kunci tersebut (tidak membuat soal atau jawaban baru), memakai nomor halaman yang sama dengan daftar prompt, menandai "[belum dibuat]" jika belum ada, dan mengarahkan teka-teki silang, cari kata, labirin, dan sandi ke Generator Kode. Aktivitas tanpa jawaban pasti diberi "bebas" beserta kriteria penilaian. Tetap periksa kunci hasil AI sebelum dibagikan.
- Jumlah Halaman (di Pengaturan Halaman): total aktivitas (jumlah semua aktivitas yang dipilih) dibagi merata ke sejumlah halaman yang Anda isi. Kosong = 1 halaman per aktivitas. Contoh: 3 aktivitas dengan 1 halaman = semuanya digabung di 1 halaman; 30 aktivitas dengan 3 halaman = 10 aktivitas per halaman. Halaman gabungan berisi beberapa "BAGIAN" bernomor dengan judul dan kolom identitas sekali di atas, dan AI diminta mengurangi jumlah butir tiap bagian agar semua muat. Nilai maksimal = jumlah aktivitas. Rekomendasi AI mengisi jumlah halaman (sama dengan jumlah aktivitas sampai 10, di atas itu dibagi dua). Kunci jawaban dan halaman sampul mengikuti nomor halaman hasil pembagian ini.
- Jumlah Halaman Isi: bagian "Bundling" diganti dua kotak centang terpisah, "Sertakan halaman sampul" dan "Sertakan kunci jawaban untuk guru/orang tua" (kunci jawaban sekarang bisa dipakai tanpa sampul). Penomoran halaman di kunci jawaban otomatis menyesuaikan ada atau tidaknya sampul. Rekomendasi AI mencentang sampul jika ada minimal 3 aktivitas dan mencentang kunci jika ada aktivitas yang punya jawaban pasti.
