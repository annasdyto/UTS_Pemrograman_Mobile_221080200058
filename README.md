Widget Pembentuk Struktur Dasar dan Aplikasi
Widget-widget ini adalah fondasi dan kerangka kerja yang membentuk struktur setiap halaman (layar) dalam aplikasi Anda.

1. MaterialApp: Ini adalah widget inti yang harus ada di bagian atas pohon widget Anda. Fungsinya adalah menyediakan fitur-fitur yang diperlukan untuk aplikasi yang mengikuti pedoman Material Design, seperti tema (ThemeData), navigasi (routes), dan scaffolding.

2. Scaffold: Menyediakan struktur halaman dasar untuk aplikasi Material Design. Ini termasuk komponen utama seperti:

    AppBar: Bilah navigasi di bagian atas.

    body: Area utama di mana konten aplikasi ditampilkan.

    bottomNavigationBar: Digunakan di MainNavigationScreen untuk navigasi antar halaman utama.

3. StatelessWidget dan StatefulWidget: Ini adalah dua kelas dasar yang harus diwarisi oleh semua widget kustom Anda.

    StatelessWidget (MyApp, HomeScreen): Digunakan untuk tampilan yang tidak berubah atau hanya tergantung pada data eksternal.

    StatefulWidget (SplashScreen, ProductCard, CartScreen): Digunakan untuk tampilan yang perlu berubah secara dinamis berdasarkan interaksi pengguna atau data internal (seperti ikon favorit yang berubah warna atau penambahan jumlah barang di keranjang).

4. Container: Widget serbaguna yang digunakan untuk mengatur posisi, ukuran, dan dekorasi. Sering digunakan untuk membuat latar belakang berwarna, menambahkan padding atau margin, dan menerapkan box shadow atau gradient (seperti pada Promo Banner di HomeScreen).

5. SizedBox: Widget sederhana yang fungsinya tunggal: menciptakan ruang kosong dengan tinggi dan/atau lebar yang spesifik, membantu dalam mengatur jarak antar elemen.

Widget Pengaturan Tata Letak dan Dekorasi
Ini adalah widget yang mengatur bagaimana elemen-elemen ditampilkan satu sama lain di layar.

1. Column dan Row: Ini adalah widget tata letak fundamental.

    Column menata anak-anaknya secara vertikal (ke bawah).

    Row menata anak-anaknya secara horizontal (ke samping).

    Anda dapat mengontrol perataan dengan properti seperti mainAxisAlignment dan crossAxisAlignment.

2. Padding: Memberikan ruang kosong (bantalan) di sekitar widget anaknya. Ini sangat penting untuk mencegah elemen UI menempel pada tepi layar.

3. Stack: Memungkinkan Anda menumpuk beberapa widget di atas satu sama lain. Contoh terbaiknya adalah di ProductCard di mana ikon favorit ditempatkan di sudut kanan atas gambar produk.

4. Card: Memberikan tampilan kartu yang ditinggikan (elevated) dengan sudut melengkung dan box shadow ringan, memberikan efek visual memisahkan konten dari latar belakang. Digunakan di ProductCard dan CategoryCard.

Widget Guliran dan Tampilan Daftar
Karena aplikasi belanja melibatkan banyak item, widget guliran sangat penting untuk performa dan user experience.

1. SingleChildScrollView: Memungkinkan konten di dalamnya untuk digulir ketika melebihi ukuran layar. Digunakan di ProfileScreen dan body HomeScreen untuk memastikan semua elemen dapat dijangkau.

2. ListView.builder: Widget yang sangat efisien untuk menampilkan daftar panjang item. Ia hanya membangun widget yang terlihat di layar (lazy loading), menghemat sumber daya. Digunakan di CartScreen.

3. GridView.builder: Mirip dengan ListView, tetapi menata item dalam bentuk kisi-kisi (grid). Digunakan di ProductListScreen dan FavoritesScreen untuk produk, serta HomeScreen untuk kategori.

4. CustomScrollView: Memberikan kontrol guliran yang lebih tinggi, memungkinkan penggabungan berbagai efek guliran khusus (Slivers). Digunakan di HomeScreen untuk mengintegrasikan SliverAppBar dan di ProductDetailScreen untuk tampilan header yang dinamis.

5. SliverAppBar: Jenis App Bar khusus yang berada di dalam CustomScrollView. Ia dapat diperluas (expandedHeight) dan diciutkan (pinned: true) saat pengguna menggulir.

Widget Interaksi dan Kontrol
Ini adalah elemen yang memungkinkan pengguna berinteraksi dengan aplikasi.

1. InkWell: Membuat widget apa pun menjadi responsif terhadap ketukan (tap). Saat diketuk, ia menunjukkan efek percikan tinta (splash effect) dari Material Design, memberikan feedback visual.

2. IconButton: Tombol yang hanya berisi ikon, seperti tombol search atau notifications.

3. ElevatedButton: Tombol utama yang menonjolkan aksi penting (misalnya: "Add to Cart" atau "Checkout").

4. TextButton: Tombol yang hanya berupa teks, sering digunakan di dalam dialog (misalnya: "Cancel" pada AlertDialog).

5. PopupMenuButton: Digunakan di ProductListScreen untuk menampilkan menu popup dengan opsi-opsi yang dapat dipilih, seperti opsi pengurutan produk (sort by).

6. TextField: Digunakan di SearchScreen sebagai kotak input bagi pengguna untuk mengetik kueri pencarian mereka.

7. AlertDialog: Digunakan untuk menampilkan pop-up yang memerlukan konfirmasi atau memberikan informasi penting kepada pengguna, seperti sebelum menghapus item dari keranjang atau saat checkout.

8. SnackBar: Pemberitahuan singkat yang muncul di bagian bawah layar untuk memberi tahu pengguna tentang tindakan yang berhasil (misalnya: "Added to favorites!").