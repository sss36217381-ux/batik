# Pengujian *User Acceptance Testing* (UAT) pada Modul *Executive Information System* (EIS) Aplikasi ERP Batik Tulis Madura Berbasis *Green SCOR* dan ANP

**Author:** `[Nama Lengkap Mahasiswa]`  
**NIM:** `[Nomor Induk Mahasiswa]`  
**Program Studi:** `[Nama Program Studi / Fakultas / Universitas]`  
**Email:** `[email.mahasiswa@universitas.ac.id]`  

> [!NOTE]
> **Panduan Penyesuaian Template:** Artikel ini disusun menggunakan struktur standar jurnal ilmiah nasional terakreditasi SINTA dan internasional (IMRAD: *Introduction, Method, Results, and Discussion*) dengan gaya sitasi numerik (`[1]`–`[27]`). Anda dapat menyalin langsung setiap bagian ke dalam template Word (`.docx`) atau LaTeX sesuai ketentuan mata kuliah/jurnal tujuan.

---

## Abstrak

Digitalisasi Usaha Mikro, Kecil, dan Menengah (UMKM) Batik Tulis Madura menuntut tidak hanya pencatatan transaksi operasional, tetapi juga penyediaan informasi strategis bagi pengambil keputusan melalui *Executive Information System* (EIS). Penelitian ini bertujuan untuk melakukan pengujian penerimaan pengguna (*User Acceptance Testing* / UAT) yang berfokus pada lapisan EIS dalam aplikasi *Enterprise Resource Planning* (ERP) Batik Tulis Madura berbasis Laravel 12. Modul EIS yang diuji mencakup *Dashboard* Eksekutif, Keuangan dan Laba Rugi, Pusat Laporan Terpadu, serta Analitik *Green Supply Chain Operations Reference* (GSCOR) dengan pembobotan *Analytic Network Process* (ANP) dan normalisasi *Snorm De Boer*. Metode pengujian mengombinasikan eksekusi skenario UAT langsung terhadap server aplikasi menggunakan peran eksekutif (`Pemilik`), verifikasi kontrol akses berbasis peran (*Role-Based Access Control* / RBAC), serta pengujian regresi otomatis melalui PHPUnit. Hasil pengujian menunjukkan bahwa seluruh 10 skenario UAT pada modul EIS (`UAT-EIS-01` hingga `UAT-EIS-10`) berhasil lulus 100%, didukung oleh 20 *test case* otomatis (68 *assertions*) yang berjalan tanpa kegagalan. Pada lapisan analitik GSCOR-ANP, sistem berhasil menghitung indeks kinerja rantai pasok hijau sebesar `69,52` dari skala `100` (kategori *Average*), yang terdistribusi pada pilar `PLAN` (`12,51`), `SOURCE` (`17,06`), `MAKE` (`24,65`), `DELIVER` (`9,00`), dan `RETURN` (`6,30`). Dengan demikian, modul EIS dinyatakan layak secara fungsional, akurat secara matematis, dan aman secara otorisasi untuk mendukung pengambilan keputusan strategis pimpinan UMKM Batik Tulis Madura.

**Kata Kunci:** *User Acceptance Testing* (UAT), *Executive Information System* (EIS), ERP Batik Madura, *Green SCOR*, *Analytic Network Process* (ANP).

---

## Abstract

The digitalization of Micro, Small, and Medium Enterprises (MSMEs) in Madura hand-drawn batik (*Batik Tulis Madura*) requires not only operational transaction recording but also strategic information delivery for decision-makers through an Executive Information System (EIS). This study aims to conduct User Acceptance Testing (UAT) focusing on the EIS layer within the Laravel 12-based ERP Batik Tulis Madura application. The tested EIS modules comprise the Executive Dashboard, Finance and Profit/Loss, Integrated Reporting Center, and Green Supply Chain Operations Reference (GSCOR) Analytics utilizing Analytic Network Process (ANP) weighting and Snorm De Boer normalization. The testing methodology combines direct UAT scenario execution against the live application server under the executive role (`Pemilik`), Role-Based Access Control (RBAC) verification, and automated regression testing via PHPUnit. The results demonstrate that all 10 EIS UAT scenarios (`UAT-EIS-01` to `UAT-EIS-10`) achieved a 100% pass rate, corroborated by 20 automated test cases (68 assertions) passing without errors. Within the GSCOR-ANP analytics layer, the system accurately computed a green supply chain performance index of `69.52` out of `100` (*Average* category), distributed across `PLAN` (`12.51`), `SOURCE` (`17.06`), `MAKE` (`24.65`), `DELIVER` (`9.00`), and `RETURN` (`6.30`). Consequently, the EIS module is declared functionally feasible, mathematically accurate, and authorization-secure to support strategic decision-making for Madura batik MSME executives.

**Keywords:** User Acceptance Testing (UAT), Executive Information System (EIS), Batik Madura ERP, Green SCOR, Analytic Network Process (ANP).

---

## 1. Pendahuluan

Transformasi digital pada sektor Usaha Mikro, Kecil, dan Menengah (UMKM), khususnya industri kerajinan Batik Tulis Madura (khas Tanjungbumi Bangkalan, Pamekasan, dan Sumenep), menghadapi tantangan ganda antara efisiensi operasional dan keberlanjutan lingkungan [11], [12]. Penerapan sistem *Enterprise Resource Planning* (ERP) pada UMKM terbukti mampu mengintegrasikan aliran data lintas fungsi mulai dari pengadaan bahan baku, produksi, persediaan, hingga penjualan [8], [9], [10]. Namun, data transaksional yang terakumulasi di tingkat operasional tidak akan memberikan nilai strategis apabila tidak dirangkum menjadi indikator kinerja utama (*Key Performance Indicators* / KPI) yang mudah dipahami oleh pimpinan usaha [13], [16], [26].

Pada konteks inilah *Executive Information System* (EIS) berperan sebagai lapisan puncak dalam arsitektur sistem informasi perusahaan. EIS menyajikan ringkasan kinerja finansial, valuasi aset, serta indikator keberlanjutan secara *real-time* untuk mendukung pengambilan keputusan eksekutif [14], [22], [25]. Dalam proyek ERP Batik Tulis Madura ini, lapisan EIS dirancang khusus untuk peran `Pemilik` (*Executive*) melalui empat modul utama: (1) *Dashboard* Operasional & Eksekutif, (2) Keuangan & Laba Rugi, (3) Pusat Laporan Terpadu, dan (4) *Green Supply Chain Analytics* berbasis model *Green SCOR* dan *Analytic Network Process* (ANP) [11].

Sebelum sistem informasi diserahkan kepada pengguna akhir di lingkungan produksi, diperlukan tahapan validasi akhir guna memastikan bahwa seluruh fitur berjalan sesuai kebutuhan bisnis dan ekspektasi pengguna [1], [2], [3]. *User Acceptance Testing* (UAT) merupakan metode pengujian krusial yang berfokus pada verifikasi fungsionalitas, kelayakan antarmuka, akurasi kalkulasi, serta kepatuhan hak akses dari sudut pandang pengguna akhir [4], [5], [6]. Berbagai penelitian terdahulu menegaskan bahwa kombinasi pengujian *black-box* dan UAT mampu meminimalkan cacat logika bisnis serta meningkatkan tingkat penerimaan sistem pada organisasi [5], [17], [23], [24].

Berdasarkan latar belakang tersebut, penelitian ini memfokuskan evaluasi UAT secara mendalam pada bagian EIS dari aplikasi ERP Batik Tulis Madura. Kontribusi utama artikel ini meliputi: (1) pemetaan arsitektur lapisan EIS beserta alur UAT terstruktur, (2) perancangan dan eksekusi 10 skenario uji UAT khusus eksekutif (*Dashboard*, *Finance*, *Reports*, *GSCOR-ANP*, dan *RBAC*), serta (3) validasi empiris terhadap akurasi perhitungan indeks *Green SCOR* dan kesiapan sistem untuk digunakan oleh pemilik UMKM Batik Madura.

---

## 2. Tinjauan Pustaka

### 2.1 *Executive Information System* (EIS) dan Dasbor KPI
*Executive Information System* (EIS) merupakan sistem informasi berbasis komputer yang dirancang untuk menyediakan akses cepat terhadap informasi internal maupun eksternal yang relevan dengan tujuan strategis manajemen puncak [22], [25]. Berbeda dengan sistem pemrosesan transaksi harian, EIS menitikberatkan pada agregasi data, visualisasi KPI, dan pemantauan *Critical Success Factors* (CSFs) melalui antarmuka dasbor yang ringkas [13], [14], [26]. Penelitian Ulfatriyani et al. [16] serta Perkins dan Carrier [14] menunjukkan bahwa penyajian KPI dalam bentuk dasbor interaktif mempercepat proses evaluasi manajerial dibandingkan pembacaan laporan tabular konvensional. Lebih lanjut, kualitas informasi dan keandalan portal manajemen berpengaruh signifikan terhadap efektivitas dukungan keputusan eksekutif [25].

### 2.2 *User Acceptance Testing* (UAT) pada Sistem Informasi Web
*User Acceptance Testing* (UAT) adalah fase pengujian perangkat lunak yang dilakukan untuk memverifikasi apakah sistem yang dibangun telah memenuhi spesifikasi kebutuhan pengguna (*user requirements*) dan siap dioperasikan [1], [2], [3]. Dalam pengembangan aplikasi berbasis web dengan kerangka kerja *Model-View-Controller* (MVC) seperti Laravel, UAT sering dipadukan dengan pengujian fungsional *black-box* untuk menguji validitas input-output tanpa memeriksa struktur kode internal secara langsung [5], [24], [27]. Studi oleh Aliyah et al. [2], Apandi [3], dan Wulandari et al. [4] menunjukkan bahwa penerapan UAT secara sistematis dapat mengidentifikasi ketidaksesuaian alur bisnis, kesalahan otorisasi pengguna, maupun kendala kegunaan (*usability*) sebelum implementasi penuh [18], [19], [20], [21].

### 2.3 Model *Green SCOR*, ANP, dan Normalisasi *Snorm De Boer*
*Green Supply Chain Operations Reference* (GSCOR) mengintegrasikan aspek keberlanjutan lingkungan ke dalam lima proses inti rantai pasok, yaitu *Plan, Source, Make, Deliver,* dan *Return* [11], [12]. Pada industri batik tulis tradisional, pengukuran metrik hijau sangat penting karena proses produksi melibatkan konsumsi air pelorotan, penggunaan lilin malam (*wax*), serta limbah pewarna [11]. Untuk menentukan tingkat kepentingan relatif antarmetrik yang saling bergantung, digunakan metode *Analytic Network Process* (ANP) [11]. Selanjutnya, karena setiap indikator memiliki satuan dan arah optimasi yang berbeda (misalnya *larger-is-better* pada rasio daur ulang versus *lower-is-better* pada konsumsi air dan tingkat retur cacat), nilai aktual dinormalisasi ke skala seragam 0–100 menggunakan pendekatan *Snorm De Boer* sebelum dikalikan dengan bobot ANP [11], [12].

---

## 3. Metodologi Penelitian

### 3.1 Objek dan Lingkungan Pengujian
Objek penelitian adalah aplikasi web **ERP Batik Tulis Madura** yang dibangun menggunakan **PHP 8.2+** dan kerangka kerja **Laravel 12** (*Blade Templating*, *Tailwind CSS*, *Alpine.js*) dengan basis data **SQLite** untuk pengujian lokal serta dukungan **PostgreSQL** untuk produksi. Pengujian UAT dilakukan pada lingkungan server lokal (`http://127.0.0.1:8000`) menggunakan akun eksekutif bawaan (`pemilik@batikmadura.id`) yang memiliki hak akses khusus terhadap lapisan EIS. Selain eksekusi skenario UAT langsung melalui protokol HTTP, validasi regresi otomatis juga dijalankan menggunakan **PHPUnit** (*Feature & Unit Test Suite*).

### 3.2 Arsitektur Lapisan EIS pada ERP Batik Madura
Secara arsitektural, lapisan EIS pada proyek ini bertindak sebagai agregator data dari modul-modul transaksional di bawahnya. Gambar 1 mengilustrasikan hubungan antara lapisan data operasional, lapisan logika dan analitik EIS pada Laravel 12, serta lapisan presentasi eksekutif.

![Arsitektur Executive Information System (EIS) ERP Batik Madura](C:/Users/USER/.gemini/antigravity/brain/fbf59976-28b7-46aa-baf3-3eef352348e2/fig1_eis_architecture_1797817110242.jpg)

**Penjelasan Gambar 1:**  
Gambar 1 memperlihatkan arsitektur tiga lapis (*three-tier architecture*) pada modul EIS ERP Batik Tulis Madura:
1. **Lapisan Data Operasional (Bawah):** Menyimpan seluruh catatan transaksi harian dari modul Penjualan (`Sale`), Pembelian (`Purchase`), Produksi (`ProductionOrder`), Persediaan & Retur (`Product`, `RawMaterial`), serta Beban Operasional & IPAL (`Expense`).
2. **Lapisan Logika & Analitik EIS (Tengah):** Terdiri dari empat *controller* utama di Laravel 12, yaitu `DashboardController` (agregator KPI ringkas), `FinanceController` (kalkulasi laba kotor dan laba bersih), `ReportController` (rekapitulasi terpadu dan valuasi aset), serta `GreenSupplyChainController` (perhitungan normalisasi *Snorm De Boer* dan pembobotan ANP). Seluruh akses sensitif melewati gerbang keamanan *Middleware RBAC* (`role:admin,pemilik`).
3. **Lapisan Presentasi Eksekutif (Atas):** Menyajikan empat antarmuka visual bagi pimpinan UMKM (`Pemilik`), yakni *Dashboard* Eksekutif, Keuangan & Laba Rugi, Pusat Laporan Terpadu, dan Analitik GSCOR berbasis 5 pilar.

### 3.3 Alur Pelaksanaan *User Acceptance Testing* (UAT)
Pelaksanaan UAT mengadopsi pendekatan terstruktur berbasis V-Model yang menghubungkan kebutuhan strategis eksekutif dengan skenario pengujian yang terukur [15], [17]. Alur kerja pengujian ditunjukkan pada Gambar 2.

![Alur Pengujian User Acceptance Testing (UAT) Modul EIS](C:/Users/USER/.gemini/antigravity/brain/fbf59976-28b7-46aa-baf3-3eef352348e2/fig2_uat_eis_workflow_1797817116580.jpg)

**Penjelasan Gambar 2:**  
Gambar 2 menggambarkan lima tahapan sistematis dalam pengujian UAT modul EIS:
1. **Analisis Kebutuhan Eksekutif:** Mengidentifikasi kebutuhan informasi strategis peran `Pemilik`, meliputi pemantauan arus kas/laba bersih, nilai persediaan kain batik, dan indeks keberlanjutan GSCOR.
2. **Perancangan Skenario & *Test Case* UAT:** Menyusun 10 skenario uji (`UAT-EIS-01` s/d `UAT-EIS-10`) yang mencakup autentikasi, tampilan dasbor, analitik GSCOR-ANP, keuangan, laporan terpadu, dan pembatasan akses RBAC.
3. **Eksekusi Pengujian:** Menjalankan skenario uji secara langsung pada rute aplikasi (`/login`, `/dashboard`, `/green-supply-chain`, `/finance`, `/reports`, `/users`) serta memverifikasi aturan bisnis melalui *automated suite* PHPUnit.
4. **Evaluasi Akurasi Data & Penerimaan:** Membandingkan keluaran sistem (*actual result*) dengan ekspektasi matematis dan fungsional (*expected result*). Apabila ditemukan ketidaksesuaian pada gerbang keputusan *"Sesuai Kriteria?"*, sistem dikembalikan ke tahap perbaikan kode dan pengujian regresi.
5. **Persetujuan Rilis (*UAT Sign-Off*):** Apabila seluruh skenario memenuhi kriteria penerimaan, modul EIS dinyatakan lulus UAT dan siap dioperasikan.

### 3.4 Rancangan Skenario Pengujian UAT Modul EIS
Untuk menjamin cakupan pengujian yang menyeluruh pada bagian EIS, dirancang 10 skenario pengujian UAT sebagaimana dirangkum pada Tabel 1.

| Kode Uji | Modul / Rute | Skenario Pengujian | Hasil yang Diharapkan (*Expected Result*) |
| :--- | :--- | :--- | :--- |
| `UAT-EIS-01` | Autentikasi (`/login`) | Akses halaman masuk oleh pengguna tamu (*guest*) | Halaman login tampil (`HTTP 200`) dengan form email dan kata sandi |
| `UAT-EIS-02` | Autentikasi (`POST /login`) | Login menggunakan kredensial eksekutif (`pemilik@batikmadura.id`) | Autentikasi berhasil dan diarahkan ke `/dashboard` (`HTTP 200`) |
| `UAT-EIS-03` | *Dashboard* (`/dashboard`) | Verifikasi *banner* kinerja Green SCOR dan kartu KPI utama | Menampilkan indeks GSCOR, 5 pilar, total penjualan, pembelian, dan stok |
| `UAT-EIS-04` | Analitik GSCOR (`/green-supply-chain`) | Tampilan tabel 9 indikator kinerja, bobot ANP, dan tombol hitung ulang | Tabel indikator tampil lengkap beserta tombol *"Hitung Ulang Indeks"* |
| `UAT-EIS-05` | Kalkulasi GSCOR (`PATCH` & `POST`) | Pembaruan nilai aktual metrik dan eksekusi *recalculate* indeks | Skor normalisasi *Snorm De Boer* & `total_index` terhitung akurat |
| `UAT-EIS-06` | Keuangan (`/finance`) | Akses laporan laba rugi dan form pencatatan beban oleh `Pemilik` | Menampilkan pendapatan, HPP bahan, beban operasional, dan laba bersih |
| `UAT-EIS-07` | Laporan Terpadu (`/reports`) | Verifikasi rekapitulasi penjualan, pengadaan, produksi, dan valuasi aset | Menampilkan kartu ringkasan lintas modul dan tabel valuasi kain batik |
| `UAT-EIS-08` | Keamanan RBAC (`/users`) | Upaya akses menu Manajemen Pengguna (khusus `admin`) oleh `Pemilik` | Sistem menolak akses dengan status `HTTP 403 Forbidden` |
| `UAT-EIS-09` | Regresi Logika GSCOR (PHPUnit) | Pengujian otomatis `GreenScorCalculationTest` | Seluruh *assertion* normalisasi dan pembuatan hasil evaluasi lulus |
| `UAT-EIS-10` | Regresi Otorisasi & Bisnis (PHPUnit) | Pengujian otomatis seluruh *test suite* ERP (`20 tests`) | Seluruh 20 *test case* (68 *assertions*) lulus 100% tanpa *error* |

---

## 4. Hasil dan Pembahasan

### 4.1 Rekapitulasi Hasil Eksekusi UAT dan Pengujian Otomatis
Eksekusi pengujian UAT terhadap server aplikasi yang berjalan pada `http://127.0.0.1:8000` serta eksekusi *automated test suite* PHPUnit menunjukkan bahwa seluruh skenario berjalan sesuai rancangan. Hasil lengkap eksekusi UAT disajikan pada Tabel 2.

| Kode Uji | Hasil Aktual (*Actual Result*) | Status |
| :--- | :--- | :---: |
| `UAT-EIS-01` | `GET /login` mengembalikan `HTTP 200`, form login terdeteksi (`HasForm=True`) | **PASS** |
| `UAT-EIS-02` | `POST /login` dengan akun `pemilik@batikmadura.id` berhasil dan diarahkan ke `/dashboard` (`HTTP 200`) | **PASS** |
| `UAT-EIS-03` | `GET /dashboard` mengembalikan `HTTP 200`, *banner* "Kinerja Rantai Pasok Hijau" & kartu KPI tampil (`HasGreenSCOR=True`, `HasKPI=True`) | **PASS** |
| `UAT-EIS-04` | `GET /green-supply-chain` mengembalikan `HTTP 200`, tabel indikator ANP & tombol *"Hitung Ulang Indeks"* tampil (`HasANPTable=True`, `HasRecalcBtn=True`) | **PASS** |
| `UAT-EIS-05` | Uji pembaruan metrik `TEST-01` (`actual=90`, `weight=0.15`) menghasilkan `normalized_score=90.00` dan `final_score=13.50`; *recalculate* menyimpan kategori `Good` | **PASS** |
| `UAT-EIS-06` | `GET /finance` mengembalikan `HTTP 200`, komponen "Laba Bersih Estimasi" dan form beban IPAL tampil (`HasNetProfit=True`, `HasExpenseForm=True`) | **PASS** |
| `UAT-EIS-07` | `GET /reports` mengembalikan `HTTP 200`, tabel "Valuasi Nilai Persediaan Kain Batik Siap Jual" tampil (`HasValuation=True`) | **PASS** |
| `UAT-EIS-08` | `GET /users` oleh akun `Pemilik` ditolak sistem dengan `HTTP 403 Forbidden` sesuai *middleware* `role:admin` | **PASS** |
| `UAT-EIS-09` | `GreenScorCalculationTest` (2 *test methods*) lulus dalam waktu ~0,14 detik | **PASS** |
| `UAT-EIS-10` | Seluruh *suite* PHPUnit (`AuthenticationTest`, `RoleAuthorizationTest`, `BlackBoxEpBvaTest`, `InventoryBusinessRuleTest`, `MasterDataValidationTest`, `GreenScorCalculationTest`) mencatat **20 Passed (68 assertions)** dalam 5,28 detik | **PASS** |

Tingkat keberhasilan (*success rate*) sebesar **100%** pada 10 skenario UAT membuktikan bahwa integrasi antara *backend* Laravel 12 dan antarmuka *Blade* berjalan stabil tanpa cacat fungsional pada jalur eksekutif.

### 4.2 Evaluasi Antarmuka *Dashboard* Eksekutif dan KPI Operasional
Pada pengujian `UAT-EIS-03`, *Dashboard* Eksekutif berhasil merangkum kondisi aktual basis data UMKM Batik Tulis Madura secara *real-time*. Pada basis data uji, tercatat `4` motif produk batik jadi dengan total stok `62` lembar, `5` jenis bahan baku (mori, malam, pewarna) dengan total stok `420` unit, serta `3` pemasok terdaftar di mana `2` di antaranya telah tersertifikasi ramah lingkungan (*eco-certified*). Visualisasi antarmuka *Dashboard* Eksekutif ditunjukkan pada Gambar 3.

![Visualisasi Antarmuka Dashboard Eksekutif dan Analitik Green SCOR](C:/Users/USER/.gemini/antigravity/brain/fbf59976-28b7-46aa-baf3-3eef352348e2/fig3_dashboard_eis_gscor_1797817116522.jpg)

**Penjelasan Gambar 3:**  
Gambar 3 menampilkan tata letak antarmuka *Dashboard* Operasional ERP yang dirancang berorientasi pada keterbacaan eksekutif (*executive readability*):
- **Bagian Atas (*Hero Banner Green SCOR*):** Menampilkan skor agregat kinerja rantai pasok hijau sebesar **69,52 / 100** dengan kategori mutu **Average**. Di bagian bawah *banner* terdapat lima kotak ringkasan pilar (`PLAN`, `SOURCE`, `MAKE`, `DELIVER`, `RETURN`) yang memungkinkan pimpinan UMKM memantau kontribusi setiap proses rantai pasok secara sekilas.
- **Bagian Bawah (4 Kartu KPI Utama):** Menyajikan metrik finansial dan logistik secara berdampingan, yakni *Total Penjualan*, *Total Pembelian*, *Stok Bahan Baku* (`420 Unit`), dan *Kain Batik Siap Jual* (`62 Lembar` dari `4 Motif`). Penyajian ini sejalan dengan prinsip desain EIS yang memadukan indikator finansial dan non-finansial dalam satu layar ringkas [13], [14].

### 4.3 Validasi Analitik *Green SCOR* dan Pembobotan ANP
Modul *Green Supply Chain Analytics* (`/green-supply-chain`) merupakan inti analitik keberlanjutan pada bagian EIS. Berdasarkan inspeksi data aktual dan pengujian `UAT-EIS-04` serta `UAT-EIS-05`, sistem mengelola `9` indikator kinerja yang tersebar pada 5 dimensi GSCOR dengan total bobot ANP sebesar `1,0000`. Rincian nilai target, nilai aktual, bobot ANP, skor normalisasi, dan skor akhir masing-masing indikator tercantum pada Tabel 3.

| Kode | Dimensi | Nama Indikator Kinerja | Target | Aktual | Bobot ANP | Skor Normalisasi | Skor Akhir |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| `PL-01` | `PLAN` | Akurasi Perencanaan Bahan Ramah Lingkungan | 85,00% | 78,50% | 0,0820 | 76,50 | 6,27 |
| `PL-02` | `PLAN` | Efisiensi Perencanaan Kapasitas Produksi | 90,00% | 82,00% | 0,0780 | 80,00 | 6,24 |
| `SO-01` | `SOURCE` | Rasio Pemasok Bahan Baku Ramah Lingkungan | 75,00% | 66,67% | 0,1150 | 68,00 | 7,82 |
| `SO-02` | `SOURCE` | Tingkat Kualitas Bahan Baku Tanpa Cacat | 95,00% | 91,20% | 0,1050 | 88,00 | 9,24 |
| `MK-01` | `MAKE` | Efisiensi Konsumsi Air per Potong Kain Batik | 45,00 L/kain | 48,50 L/kain | 0,1420 | 62,00 | 8,80 |
| `MK-02` | `MAKE` | Rasio Daur Ulang Lilin Malam (*Wax Recycling*) | 70,00% | 62,00% | 0,1380 | 64,00 | 8,83 |
| `MK-03` | `MAKE` | Penggunaan Pewarna Alami Bebas Logam Berat | 60,00% | 52,00% | 0,1200 | 58,50 | 7,02 |
| `DL-01` | `DELIVER` | Ketepatan Waktu Pengiriman (*On-Time Delivery*) | 95,00% | 88,00% | 0,1200 | 75,00 | 9,00 |
| `RT-01` | `RETURN` | Tingkat Retur Produk Cacat (*Low Defect Rate*) | 2,00% | 3,20% | 0,1000 | 63,00 | 6,30 |
| **Total** | **5 Pilar** | **Indeks Kinerja Green SCOR Komprehensif** | — | — | **1,0000** | — | **69,52** |

Distribusi skor kontribusi tertimbang pada kelima pilar *Green SCOR* divisualisasikan pada Gambar 4.

![Distribusi Skor Kontribusi 5 Pilar Green SCOR](C:/Users/USER/.gemini/antigravity/brain/fbf59976-28b7-46aa-baf3-3eef352348e2/fig4_gscor_pillar_chart_1797817176681.jpg)

**Penjelasan Gambar 4:**  
Gambar 4 memperlihatkan perbandingan kontribusi skor tertimbang ANP antarlima pilar *Green SCOR*:
- Pilar **`MAKE`** memberikan kontribusi terbesar (**24,65** dari bobot gabungan `0,400`), mencerminkan tingginya prioritas proses produksi batik tulis—khususnya pengendalian konsumsi air pelorotan (`MK-01`), daur ulang lilin malam (`MK-02`), dan substitusi pewarna alami (`MK-03`).
- Pilar **`SOURCE`** menempati posisi kedua (**17,06**), diikuti oleh **`PLAN`** (**12,51**), **`DELIVER`** (**9,00**), dan **`RETURN`** (**6,30**).
- Akumulasi kelima pilar menghasilkan **Total Indeks GSCOR sebesar 69,52 / 100 (Kategori: Average)**. Nilai ini melampaui acuan riset terdahulu pada klaster batik tulis Madura sebesar `65,5225` [11], sekaligus menunjukkan ruang perbaikan strategis bagi eksekutif pada indikator `MK-03` (skor normalisasi terendah `58,50`) dan `MK-01` (`62,00`).
- Secara logika perangkat lunak, `GreenScorCalculationTest` (`UAT-EIS-09`) juga memverifikasi bahwa pembaruan dinamis atas nilai aktual dan bobot ANP secara otomatis menghitung ulang `normalized_score` serta mengklasifikasikan kategori mutu (`Excellent` ≥ 90, `Good` ≥ 70, `Average` ≥ 50, `Marginal` ≥ 40, dan `Poor` < 40).

### 4.4 Validasi Modul Keuangan, Laporan Terpadu, dan Keamanan RBAC
Pada pengujian `UAT-EIS-06` (`/finance`), sistem memastikan bahwa `FinanceController` hanya dapat diakses oleh peran `admin` dan `pemilik`. Perhitungan laba kotor (`grossProfit = salesRevenue - purchaseCost`) dan laba bersih (`netProfit = grossProfit - totalExpenses`) berjalan konsisten, termasuk fitur pencatatan beban operasional khusus keberlanjutan seperti biaya pemeliharaan Instalasi Pengolahan Air Limbah (IPAL) dan upah perajin canting.

Sementara itu, `UAT-EIS-07` (`/reports`) memverifikasi ketersediaan pusat laporan terpadu yang mengonsolidasikan total transaksi penjualan, order pembelian (`SOURCE`), Surat Perintah Kerja produksi (`MAKE`), serta tabel valuasi nilai persediaan kain batik siap jual (perbandingan Harga Pokok Produksi terhadap potensi omzet jual). Terakhir, uji negatif keamanan pada `UAT-EIS-08` membuktikan bahwa penerapan *middleware* `role:admin` secara efektif memblokir akses peran `pemilik` ke rute administratif `/users` dengan respons `HTTP 403 Forbidden`, menjaga pemisahan tugas (*segregation of duties*) sesuai prinsip tata kelola sistem informasi eksekutif.

---

## 5. Kesimpulan dan Saran

### 5.1 Kesimpulan
Berdasarkan hasil perancangan dan eksekusi *User Acceptance Testing* (UAT) yang difokuskan pada bagian *Executive Information System* (EIS) aplikasi ERP Batik Tulis Madura, dapat ditarik tiga kesimpulan utama:
1. **Kelayakan Fungsional:** Seluruh modul EIS—yang terdiri dari *Dashboard* Eksekutif, Keuangan & Laba Rugi, Pusat Laporan Terpadu, dan Analitik *Green SCOR*—lulus **100%** pada 10 skenario UAT (`UAT-EIS-01` s/d `UAT-EIS-10`), serta didukung oleh kelulusan penuh 20 *test case* otomatis (68 *assertions*) pada *suite* PHPUnit.
2. **Akurasi Analitik GSCOR-ANP:** Sistem mampu menghitung normalisasi *Snorm De Boer* dan pembobotan ANP secara dinamis dengan total bobot `1,0000`, menghasilkan indeks kinerja rantai pasok hijau aktual sebesar **69,52 / 100 (Average)** yang tersebar secara proporsional pada pilar `PLAN` (`12,51`), `SOURCE` (`17,06`), `MAKE` (`24,65`), `DELIVER` (`9,00`), dan `RETURN` (`6,30`).
3. **Kepatuhan Keamanan Akses:** Mekanisme *Role-Based Access Control* (RBAC) berjalan sesuai rancangan, di mana akun `Pemilik` memiliki akses penuh terhadap seluruh modul EIS termasuk laporan keuangan sensitif (`/finance`), namun dibatasi (`HTTP 403 Forbidden`) dari modul administrasi pengguna (`/users`).

### 5.2 Saran
Untuk pengembangan lanjutan, disarankan agar modul EIS dilengkapi dengan fitur ekspor laporan PDF/Excel langsung dari halaman `/reports` dan `/green-supply-chain`, serta dilakukan survei penerimaan pengguna berbasis *System Usability Scale* (SUS) kepada pemilik UMKM Batik Tulis Madura secara langsung di lapangan guna mengukur persepsi kegunaan jangka panjang.

---

## Daftar Pustaka

[1] D. D. Sari, M. Purba, and N. Umilizah, "Implementasi User Acceptance Testing (UAT) pada Rancang Bangun Sistem Informasi Penerimaan Peserta Didik Baru (PPDB)," *JCOSIS (Journal Computer Science and Information Systems)*, vol. 1, no. 2, 2024, doi: 10.61567/jcosis.v1i2.209.

[2] A. Aliyah, N. Hartono, and A. A. Muin, "Penggunaan User Acceptance Testing (UAT) pada Pengujian Sistem Informasi Pengelolaan Keuangan dan Inventaris Barang," *Switch: Jurnal Sains dan Teknologi Informasi*, vol. 3, no. 1, 2025, doi: 10.62951/switch.v3i1.330.

[3] T. H. Apandi, "Pengujian Sistem SIPERKA (Sistem Informasi Perpustakaan Kabupaten) Menggunakan Metode User Acceptance Testing," *Jurnal Teknologi Informasi dan Komunikasi*, vol. 19, no. 1, 2026, doi: 10.47561/jtik.v19i1.392.

[4] W. Wulandari, N. Nofiyani, and H. Hasugian, "User Acceptance Testing (UAT) pada Electronic Data Preprocessing Guna Mengetahui Kualitas Sistem," *Jurnal Mahasiswa Ilmu Komputer*, vol. 4, no. 1, 2023, doi: 10.24127/ilmukomputer.v4i1.3383.

[5] I. Wahyudi, F. Fahrullah, F. Alameka, and H. Haerullah, "Analisis Blackbox Testing dan User Acceptance Testing Terhadap Sistem Informasi Solusimedsosku," *Jurnal Teknosains Kodepena*, vol. 4, no. 1, pp. 1–9, 2023, doi: 10.54423/jtk.v4i1.54.

[6] I. Afrianto, A. Heryandi, and A. Finandhita, "User Acceptance Test for Digital Signature Application in Academic Domain to Support the Covid-19 Work From Home Program," *IJISTECH (International Journal of Information System and Technology)*, vol. 5, no. 3, 2021.

[7] N. Nofiyani, "Implementasi Sistem Informasi Inventarisasi Barang Guna Pengendalian Internal," *IDEALIS: InDonEsiA journaL Information System*, vol. 4, no. 1, 2021, doi: 10.36080/idealis.v4i1.2775.

[8] I. K. Suabdinegara, G. A. A. Putri, and I. M. S. Raharja, "Reengineering Proses Bisnis Toko Oleh-Oleh Menggunakan Enterprise Resource Planning Odoo 13 dengan User Acceptance Test sebagai Metode Pengujian Sistem," *Jurnal Media Informatika Budidarma*, vol. 5, no. 4, 2021, doi: 10.30865/mib.v5i4.3271.

[9] M. N. Azizah, D. I. A. Setianti, and A. Nugroho, "Penerapan Sistem Enterprise Resource Planning (ERP) Pada Sektor UMKM," *Jurnal Teknologi dan Sistem Informasi Bisnis (JTEKSIS)*, vol. 6, no. 1, 2024, doi: 10.47233/jteksis.v6i1.1090.

[10] S. Ummah et al., "Implementasi Sistem Enterprise Resource (ERP) Odoo pada UMKM Kuliner," *Innovative: Journal of Social Science Research*, vol. 4, no. 6, 2024, doi: 10.31004/innovative.v4i6.16956.

[11] A. K. Darmawan et al., "Penerapan Model Green Supply Chain Management untuk Pengembangan Industri Batik Tulis Madura dengan GSCOR dan ANP," *POSITIF: Jurnal Sistem dan Teknologi Informasi*, vol. 10, no. 2, pp. 91–99, 2024, doi: 10.31961/positif.v10i2.2482.

[12] M. Flodensa Cinta Winarno, N. K. Purnawati, and P. Y. Setiawan, "Analysis of Green Supply Chain Management Performance Using the Green SCOR Method at XYZ Business," *International Research Journal of Economics and Management Studies (IRJEMS)*, 2024.

[13] L. Paulsen and E. Lindsay, "Learning analytics dashboards are increasingly becoming about learning and not just analytics - A systematic review," *Education and Information Technologies*, 2024, doi: 10.1007/s10639-023-12401-4.

[14] M. A. Perkins and J. W. Carrier, "Using R Shiny to develop a dashboard using IPEDS, U.S. Census, and bureau of labor statistics data," *PLoS One*, 2023, doi: 10.1371/journal.pone.0278573.

[15] M. Huseynli, U. Bub, and M. C. Ogbuachi, "Development of a Method for the Engineering of Digital Innovation Using Design Science Research," *Information*, vol. 13, no. 12, 2022, doi: 10.3390/info13120573.

[16] H. Ulfatriyani, E. Prasetyo, and A. Kurnianti, "Visualization of Alumni Performance Using Dashboard to Support Higher Education Decision Making," *Emerging Information Science and Technology*, vol. 1, no. 3, 2020, doi: 10.18196/eist.v1i3.13174.

[17] I. Stefan, L. Miclea, and H. Valean, "Towards Testing Considerations of Experimental Decision Support System Design," in *IEEE International Conference on Automation, Quality and Testing, Robotics (AQTR)*, 2020, doi: 10.1109/AQTR49680.2020.9129954.

[18] S. N. Fitrianingrum et al., "System Usability Scale (SUS) As An Analysis Method For Official Website," *Telematika*, vol. 21, no. 2, 2024, doi: 10.31515/telematika.v21i2.12918.

[19] N. Huda et al., "Analisis Usability Testing Menggunakan Metode SUS (System Usability Scale) Terhadap Kepuasan Pengguna Aplikasi Shopee," *SIMKOM*, vol. 8, no. 2, 2023, doi: 10.51717/simkom.v8i2.158.

[20] M. Bilung, S. Maharani, and D. M. Khairina, "Analisis Kepuasan Pengguna Sistem Informasi Terpadu Layanan Program Studi (SIPLO) Menggunakan System Usability Scale (SUS)," *Adopsi Teknologi dan Sistem Informasi (ATASI)*, vol. 2, no. 2, 2023, doi: 10.30872/atasi.v2i2.387.

[21] T. L. M. Suryanto, A. Faroqi, and W. N. Simarmata, "System Usability Scale (SUS) Sebagai Metode Pengujian Kegunaan Pada Situs Program Studi," *Prosiding Seminar Nasional Teknologi dan Sistem Informasi (SITASI)*, vol. 2, no. 1, 2022, doi: 10.33005/sitasi.v2i1.314.

[22] "Development of Executive Information Systems of Cirebon City Government," *Telematika*, vol. 18, no. 2, 2021, doi: 10.31515/telematika.v18i2.4844.

[23] "Medical Record Information System Testing Using User Acceptance Testing to Determine System Quality," *Brilliance: Research of Artificial Intelligence - Information Technology and Science*, vol. 4, no. 1, 2024, doi: 10.47709/brilliance.v4i1.4451.

[24] "User Acceptance Testing through Blackbox Evaluation for Corn Distribution Information System," *bit-Tech*, vol. 6, no. 2, 2023, doi: 10.32877/bt.v6i2.1065.

[25] "Influence of web portals on management support and university performance: an information quality perspective," *Quality & Quantity*, 2022, doi: 10.1007/s11135-021-01258-w.

[26] "Development of key performance indicators in e-learning implementation in higher education institutions," *IEEE Transactions on Learning Technologies*, vol. 16, no. 3, pp. 345–356, 2023, doi: 10.1109/TLT.2023.3245311.

[27] "Prisoner and Goods Control System Design Evidence using MVC and UAT Models at the Provincial National Narcotics Agency," *Jurnal Sisfokom (Sistem Informasi dan Komputer)*, vol. 11, no. 1, 2022, doi: 10.32736/sisfokom.v11i1.1380.
