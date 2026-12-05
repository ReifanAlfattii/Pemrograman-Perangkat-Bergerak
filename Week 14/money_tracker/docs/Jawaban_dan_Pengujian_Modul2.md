# Money Tracker – Modul 2: Dashboard UI

## Data akhir yang dipakai

5 data HOL (nominal Freelance diubah 500.000 → 750.000 dan Transportasi 150.000 → 175.000, sesuai Tugas 3) + 3 transaksi baru.

| Transaksi | Jenis | Nominal |
|---|---|---|
| Belanja Bulanan | Expense | 300.000 |
| Makan Siang | Expense | 50.000 |
| Freelance | Income | 750.000 |
| Transportasi | Expense | 175.000 |
| Uang Saku | Income | 2.000.000 |
| Beasiswa (baru) | Income | 1.000.000 |
| Langganan Internet (baru) | Expense | 100.000 |
| Kopi (baru) | Expense | 25.000 |

Total pemasukan = 750.000 + 2.000.000 + 1.000.000 = **Rp 3.750.000**
Total pengeluaran = 300.000 + 50.000 + 175.000 + 100.000 + 25.000 = **Rp 650.000**
Saldo = 3.750.000 − 650.000 = **Rp 3.100.000**

(Dengan data asli HOL tanpa perubahan: Rp 2.500.000 − Rp 500.000 = Rp 2.000.000.)

## Hasil pengujian (HOL bagian G)

| No | Skenario | Hasil yang diharapkan | Hasil | Cara cek |
|---|---|---|---|---|
| 1 | Membuka aplikasi | Dashboard tampil | Lulus | `flutter test` |
| 2 | Melihat kartu saldo | Saldo sesuai (Rp 3.100.000) | Lulus | `flutter test` |
| 3 | Melihat pemasukan | Rp 3.750.000 | Lulus | `flutter test` |
| 4 | Melihat pengeluaran | Rp 650.000 | Lulus | `flutter test` |
| 5 | Melihat daftar transaksi | 8 transaksi tampil | Lulus | `flutter test` |
| 6 | Transaksi income | Warna hijau | Lulus | Dicek lewat kode (`Colors.green`) |
| 7 | Transaksi expense | Warna merah | Lulus | Dicek lewat kode (`Colors.red`) |
| 8 | Menekan tombol tambah | Tombol merespons klik | Lulus | Ikon `add` ada; `onPressed` masih kosong (form baru di Modul 3) |
| 9 | Memilih Bottom Navigation | Indikator menu berubah | Lulus | `flutter test` (selectedIndex berubah ke 1) |

`flutter analyze`: No issues found. `flutter test`: All tests passed.

## Jawaban pertanyaan evaluasi

1. **Fungsi Scaffold.** Kerangka dasar halaman Material. Scaffold menyediakan tempat untuk AppBar, body, FloatingActionButton, BottomNavigationBar, Drawer, dan SnackBar sehingga tata letak halaman konsisten.

2. **Row vs Column.** Row menyusun anak-anaknya secara horizontal (sumbu utama = mendatar). Column menyusun secara vertikal (sumbu utama = menurun). Keduanya sama-sama memakai `mainAxisAlignment` dan `crossAxisAlignment`.

3. **Mengapa Expanded di SummaryCard.** Dua kartu berada dalam satu Row. Expanded membuat tiap kartu mengambil sisa lebar secara proporsional (masing-masing sama lebar) dan mencegah overflow di layar sempit. Expanded juga dipakai pada Text judul agar teks panjang tidak mendorong keluar kartu.

4. **Keuntungan Reusable Widget.** Kode tidak diulang. Satu desain dipakai berkali-kali dengan parameter berbeda (contoh: SummaryCard untuk pemasukan dan pengeluaran). Perubahan tampilan cukup dilakukan di satu tempat, kode lebih rapi, mudah diuji, dan mudah dipelihara.

5. **Fungsi StatelessWidget.** Widget yang tampilannya hanya bergantung pada parameter yang diberikan dan tidak punya state yang berubah. Contoh: SummaryCard, TransactionTile, HeaderDashboard.

6. **Fungsi StatefulWidget pada Dashboard.** HomePage punya data yang bisa berubah, yaitu `selectedIndex` pada Bottom Navigation. Saat menu dipilih, `setState()` dipanggil sehingga Flutter membangun ulang tampilan dan indikator menu berpindah. Ke depan, daftar transaksi juga akan berubah saat ditambah, diedit, atau dihapus.

7. **Cara menghitung saldo.** `saldo = totalIncome − totalExpense`. Total pemasukan didapat dari `transactions.where((t) => t.isIncome).fold(0.0, (sum, t) => sum + t.amount)`. Total pengeluaran dihitung sama untuk transaksi yang bukan income.

8. **Fungsi ListTile.** Baris siap pakai untuk item daftar. Ia punya slot `leading` (ikon/avatar), `title`, `subtitle`, dan `trailing` (misalnya nominal), jadi tidak perlu menyusun Row dan Column manual.

9. **Card vs Container.** Container adalah wadah serbaguna untuk mengatur padding, margin, warna, ukuran, dan dekorasi, tanpa gaya bawaan. Card adalah widget Material dengan bentuk bertepi membulat, elevasi (bayangan), dan warna permukaan sesuai tema.

10. **Pentingnya struktur folder.** Memisahkan `models`, `pages`, dan `widgets` membuat kode mudah dicari, dibaca, dan dikembangkan oleh tim. Perubahan di satu bagian tidak mengganggu bagian lain, komponen mudah dipakai ulang, dan project tetap rapi saat fitur bertambah (form, database, repository).

## Ringkasan tugas pengembangan

- **Tugas 1 (UI):** warna utama diganti dari biru ke indigo (`ColorScheme.fromSeed(seedColor: Colors.indigo)` di `main.dart`), ikon dompet ditambahkan di kartu saldo, tanggal tampil di setiap transaksi (`dd/mm/yyyy`), dan layout responsif (lebar dibatasi 600 px dengan `ConstrainedBox`, nominal memakai `FittedBox`).
- **Tugas 2 (Reusable widget):** `SummaryCard` mendapat parameter baru `subtitle`, desain `TransactionTile` diubah (kartu putih tanpa bayangan dengan garis tepi berwarna, tanggal di subtitle), widget `HeaderDashboard` dibuat di `widgets/header_dashboard.dart`, dan `SummaryCard` dipakai ulang untuk pemasukan dan pengeluaran.
- **Tugas 3 (Data):** 3 transaksi baru ditambahkan, nominal Freelance (pemasukan) dan Transportasi (pengeluaran) diubah, dan saldo dihitung otomatis dari data.
