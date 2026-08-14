import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

double hitungTotal(int jumlah, double harga) {
  return jumlah * harga;
}
double hitungHargaAkhir(double total, double persenPotongan) {
  return total - (total * persenPotongan / 100);
}
double hitungHarga(bool anggota, double hAnggota, double hUmum) {
  if (anggota) {
    return hAnggota;
  } else {
    return hUmum;
  }
}
  // Penentuan harga dibuat dalam fungsi agar tidak perlu menulis kode yang sama berulang.
  // Jika aturan harga berubah, cukup mengubah fungsi hitungHarga() saja.
  // Dengan begitu risiko kesalahan pada bagian lain menjadi lebih kecil.

  double bayarAkhir(
  int jumlah,
  double harga,
  double persenPotongan,
) {
  double total = hitungTotal(jumlah, harga);
  return hitungHargaAkhir(total, persenPotongan);
}
class Barang {
  String nama;
  double harga;
  int _stok;

  Barang(this.nama, this.harga, this._stok);

  int get stok => _stok;

  void tampilkan() {
    print("=== KARTU BARANG ===");
    print("Nama: $nama");
    print("Harga: Rp$harga");
    print("Stok: $stok");
  }

  double nilaiStok() {
    return harga * _stok;
  }
  bool bisaDijual(int diminta) {
    return diminta <= _stok;
  }
  bool jual(int n) {
    if (n > 0 && n <= _stok) {
      _stok -= n;
      return true;
    }
    return false;
  }
}
class Pembeli {
  String nama;
  bool statusAnggota;
  int poin = 0;

  Pembeli(this.nama, this.statusAnggota);

  void tambahPoin() {
    if (statusAnggota) {
      poin++;
    }
  }
}

class BarangPromo extends Barang {
  double diskon;

  BarangPromo(String nama, double harga, int stok, this.diskon)
      : super(nama, harga, stok);

  double hargaPromo() {
    return harga - (harga * diskon / 100);
  }

  @override
  void tampilkan() {
    print("=== PROMO ===");
    print("Nama: $nama");
    print("Harga Coret: Rp$harga");
    print("Harga Promo: Rp${hargaPromo()}");
    print("Stok: $stok");
  }
}

class BarangGrosir extends Barang {
  int minimalBeli;

  BarangGrosir(
    String nama,
    double harga,
    int stok,
    this.minimalBeli,
  ) : super(nama, harga, stok);

  double hargaGrosir() {
    return harga * 0.9;
  }
}
  Future<void> muatLaporan() async {
  print("Menyiapkan laporan...");

  try {
    await Future.delayed(Duration(seconds: 1));

    throw Exception("Laporan gagal dimuat");
  } catch (e) {
    print("Gagal memuat laporan, silakan coba lagi.");
  }
}

  // Lima konsep TP 12.2 digunakan bersama dalam program koperasi sekolah.
  // Tipe data dan variabel digunakan untuk menyimpan data barang, harga, stok,
  // dan status anggota. Percabangan digunakan untuk menentukan harga, diskon,
  // dan kondisi transaksi. Perulangan digunakan untuk mengolah daftar barang
  // dan mengecek stok. Fungsi digunakan untuk menghitung total dan harga akhir
  // serta menentukan harga berdasarkan status anggota. Objek dan kelas digunakan
  // untuk mengatur data barang dan pembeli agar lebih mudah dikelola.
  // Kelima konsep tersebut saling melengkapi sehingga proses transaksi koperasi
  // dapat berjalan sesuai aturan dan program menjadi lebih teratur.

Future<void> main() async {
  await muatLaporan();
  
  String namaBarang = "Buku Tulis";
  int hargaAnggota = 4500;
  int hargaUmum = 5000;
  int jumlahStok = 120;
  bool anggota = true;
  Pembeli pembeli = Pembeli("Della", anggota);
  String kategori = "atk";
  bool tersedia;

  final rupiah = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp',
  decimalDigits: 0,
);
  if (jumlahStok == 0) {
    tersedia = false;
  } else {
    tersedia = true;
  }

  int jumlahBeli = 3;
  // Menentukan harga berdasarkan jenis pembeli
  double harga = hitungHarga(
  anggota,
  hargaAnggota.toDouble(),
  hargaUmum.toDouble(),
  );
  double total = hitungTotal(jumlahBeli, harga);

  if (total < 0) {
    print("Error: Total belanja tidak boleh bernilai negatif.");
    return;
  }
  double persenPotongan = 0;
  if (anggota && total > 500000) {
    persenPotongan = 15;
  } else if (total > 200000) {
    persenPotongan = 10;
  } else if (total > 100000) {
    persenPotongan = 5;
  } else {
    persenPotongan = 0;
  }

double potongan = total * persenPotongan / 100;
double hargaAkhir = bayarAkhir(
  jumlahBeli,
  harga,
  persenPotongan,
);
  String rak;
  switch (kategori) {
    case "atk":
      rak = "Rak 1";
      break;
    case "makanan":
      rak = "Rak 2";
      break;
    case "minuman":
      rak = "Rak 3";
      break;
    default:
      rak = "Rak lain";
  }
  // Switch lebih rapi karena hanya mengecek satu variabel.
  // Kodenya lebih singkat dan mudah dibaca daripada banyak if/else.

  print("=== KARTU DATA BARANG ===");
  print("Nama Barang: $namaBarang");
  print("Kategori: $kategori");
  print("Letak Rak: $rak");
  print("Nama Pembeli: ${pembeli.nama}");
  print("Status Anggota: ${pembeli.statusAnggota}");
  print("Harga Anggota: ${rupiah.format(hargaAnggota)}");
  print("Harga Umum: ${rupiah.format(hargaUmum)}");
  print("Jenis Pembeli: ${anggota ? "Anggota" : "Umum"}");
  print("Jumlah Beli: $jumlahBeli");
  print("Stok Tersedia: $tersedia");
  print("Total: ${rupiah.format(total)}");
  print("Potongan: ${rupiah.format(potongan)}");
  print("Harga Akhir: ${rupiah.format(hargaAkhir)}");

  print("\n=== DAFTAR BARANG ===");
  List<String> daftarBarang = [
    "Buku Tulis",
    "Pulpen",
    "Penghapus",
    "Roti",
  ];
  List<int> daftarHarga = [
    3000,
    2500,
    1500,
    5000,
  ];
  for (int i = 0; i < daftarBarang.length; i++) {
    print("${i + 1}. ${daftarBarang[i]} - ${rupiah.format(daftarHarga[i])}");
  }
  List<int> daftarStok = [
    40,
    3,
    2,
    15,
  ];
  int totalNilaiStok = 0;
  for (int i = 0; i < daftarBarang.length; i++) {
    totalNilaiStok += daftarHarga[i] * daftarStok[i];
  }
  print("\n=== TOTAL NILAI STOK ===");
  print("Total nilai seluruh stok: ${rupiah.format(totalNilaiStok)}");

  print("\n=== STOK MENIPIS ===");
  for (int i = 0; i < daftarBarang.length; i++) {
    if (daftarStok[i] < 5) {
      print("${daftarBarang[i]} - Sisa stok: ${daftarStok[i]}");
    }

  }
  print("\n--- Penjualan Buku Tulis ---");
  int stokBuku = 3;
  while (stokBuku > 0) {
    stokBuku--;
    print("Terjual 1, sisa stok: $stokBuku");
  }
  // Jika kondisi while salah, program bisa terus berjalan sehingga barang
  // terjual melebihi stok yang tersedia dan stok menjadi negatif.
  // Agar hal itu tidak terjadi, gunakan kondisi while (stokBuku > 0)
  // supaya penjualan berhenti tepat saat stok habis.

  // Pemilihan tipe data penting agar data yang disimpan sesuai dengan fungsinya.
  // Misalnya, harga menggunakan int supaya perhitungan tidak salah, sedangkan
  // ketersediaan menggunakan bool agar hanya bernilai true atau false.

  // Dengan memecah program menjadi fungsi, kode menjadi lebih rapi dan mudah dirawat.
  // Jika aturan potongan berubah, cukup mengubah fungsi hitungHargaAkhir()
  // atau logika penentuan persenPotongan di satu tempat saja.
  // Bagian program yang lain tidak perlu diubah sehingga lebih mudah diperbarui
  // dan mengurangi risiko kesalahan.

  List<Barang> daftarBarangObjek = [
  Barang("Buku Tulis", 3000, 40),
  Barang("Pulpen", 2500, 3),
  Barang("Roti", 5000, 15),
  ];
  for (Barang barang in daftarBarangObjek) {
  print("");
  barang.tampilkan();
  print("Nilai stok: ${rupiah.format(barang.nilaiStok())}");
  print("Bisa dijual 2 pcs: ${barang.bisaDijual(2)}");
}
  print("");
  print("=== UJI PENJUALAN ===");

  Barang bukuTulis = daftarBarangObjek[0];
  void prosesBeli(String inputJumlah) {
  try {
    int jumlah = int.parse(inputJumlah);

    if (jumlah > bukuTulis.stok) {
      print("Jumlah beli melebihi stok. Stok tersedia: ${bukuTulis.stok}");
    } 
     else if (bukuTulis.jual(jumlah)) {
        print("Penjualan $jumlah pcs berhasil.");
        print("Sisa stok: ${bukuTulis.stok}");

        pembeli.tambahPoin();
        print("Poin anggota: ${pembeli.poin}");
  }
  } catch (e) {
    print('"$inputJumlah" bukan angka, silakan masukkan angka.');
  } finally {
    print("Transaksi dicatat di log");
  }
}

  print("");
  print("=== PROSES BELI ===");
  prosesBeli("2");
  prosesBeli("dua");
  prosesBeli("50");

  // Penanganan error membuat program tetap berjalan saat terjadi salah input.
  // Petugas tidak perlu khawatir transaksi langsung berhenti atau data hilang.
  // Hal ini membuat sistem lebih aman dan meningkatkan kepercayaan pengurus.

  print("Stok awal: ${bukuTulis.stok}");
  print("Jual 3 pcs: ${bukuTulis.jual(3)}");
  print("Stok setelah dijual: ${bukuTulis.stok}");
  print("Jual 50 pcs: ${bukuTulis.jual(50)}");
  print("Stok setelah percobaan: ${bukuTulis.stok}");

  print("");
  print("=== UJI SERANGAN ===");
  bukuTulis._stok = 100;

  BarangPromo promo = BarangPromo("Buku Tulis Promo", 3000, 10, 20);
  print ("");
  promo.tampilkan();

  BarangGrosir grosir = BarangGrosir("Buku Tulis Grosir", 3000, 50, 10);

  print("");
  print("=== BARANG GROSIR ===");
  grosir.tampilkan();
  print("Minimal beli: ${grosir.minimalBeli}");
  print("Harga Grosir: Rp${grosir.hargaGrosir()}");
  
// Dibandingkan Sprint 3 yang menggunakan beberapa List terpisah,
// List<Barang> lebih rapi karena nama, harga, dan stok menjadi satu objek.
// Jika barang bertambah, cukup menambahkan objek Barang baru ke dalam List.

// Memodelkan barang sebagai objek membuat data lebih rapi dan mudah dikelola.
// Jika sistem koperasi dikembangkan, data barang dan fitur baru bisa ditambahkan
// ke dalam class Barang sehingga program lebih mudah dikembangkan.

// Melindungi _stok penting agar jumlah stok tidak dapat diubah sembarangan.
// Dengan begitu, data stok tetap akurat dan perubahan stok hanya dilakukan
// melalui proses penjualan yang sudah ditentukan.

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Latihan Flutter Della'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
