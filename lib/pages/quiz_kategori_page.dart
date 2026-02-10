import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Model data untuk kategori kuis
class KategoriKuis {
  final String nama; 
  final String deskripsi; 
  final String gambar; 

  KategoriKuis({
    required this.nama,
    required this.deskripsi,
    required this.gambar,
  });
}

class QuizKategoriPage extends StatefulWidget {
  @override
  _QuizKategoriPageState createState() => _QuizKategoriPageState();
}

class _QuizKategoriPageState extends State<QuizKategoriPage> {
  // Daftar semua kategori kuis
  final List<KategoriKuis> kategoriList = [
    KategoriKuis(
      nama: 'Matematika',
      deskripsi: 'Ayo latihan tentang Matematika umum',
      gambar: 'assets/images/matematika.png',
    ),
    KategoriKuis(
      nama: 'IPA',
      deskripsi: 'Belajar tentang Ilmu Pengetahuan Alam pasti menarik',
      gambar: 'assets/images/ipa.png',
    ),
    KategoriKuis(
      nama: 'IPS',
      deskripsi: 'Wah belajar tentang dunia dan lingkungannya',
      gambar: 'assets/images/ips.png',
    ),
    KategoriKuis(
      nama: 'Bahasa Inggris',
      deskripsi: 'Latih kemampuan Bahasa Inggrismu!',
      gambar: 'assets/images/inggris.png',
    ),
    KategoriKuis(
      nama: 'Bahasa Indonesia',
      deskripsi: 'Pelajari Bahasa Indonesia dengan menyenangkan',
      gambar: 'assets/images/indonesia.png',
    ),
    KategoriKuis(
      nama: 'Seni Budaya',
      deskripsi: 'Kenali seni dan budaya Indonesia',
      gambar: 'assets/images/seni.png',
    ),
  ];

  String? kategoriTerakhir; 
  String query = ''; 

  List<KategoriKuis> get hasilPencarian {
    if (query.isEmpty) {
      return kategoriList; 
    } else {
      // Filter kategori berdasarkan nama yang mengandung query
      return kategoriList
          .where((kategori) =>
              kategori.nama.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  @override
  void initState() {
    super.initState();
    ambilKategoriTerakhir(); // Ambil kategori terakhir dari SharedPreferences saat widget pertama kali dibuka
  }

  // Menyimpan nama kategori terakhir ke SharedPreferences
  void simpanKategoriTerakhir(String kategori) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('kategori_terakhir', kategori);
  }

  // Mengambil nama kategori terakhir dari SharedPreferences
  void ambilKategoriTerakhir() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      kategoriTerakhir = prefs.getString('kategori_terakhir');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Judul AppBar
        title: Text(
          'Cari Kuis',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
            letterSpacing: 1.0,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          // Judul halaman
          Text(
            'Pilih Kategori Kuis',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
            ),
          ),
          // Tampilkan kategori terakhir jika ada
          if (kategoriTerakhir != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Kategori terakhir: $kategoriTerakhir',
                style: TextStyle(fontSize: 16, color: Colors.blue),
              ),
            ),
          // Kolom pencarian
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari berdasarkan nama',
                prefixIcon: Icon(Icons.search, color: Colors.blue),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.blue.shade200),
                ),
              ),
              cursorColor: Colors.blue,
              onChanged: (value) {
                setState(() {
                  query = value; 
                });
              },
            ),
          ),
          // Daftar kategori ditampilkan dalam grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                itemCount: hasilPencarian
                    .length, 
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  mainAxisSpacing: 12, 
                  crossAxisSpacing: 12, 
                  childAspectRatio: 0.60, 
                ),
                itemBuilder: (context, index) {
                  final kategori = hasilPencarian[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          // Gambar kategori
                          Image.asset(
                            kategori.gambar,
                            height: 70,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: 6),
                          // Nama kategori
                          Text(
                            kategori.nama,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blue[800],
                            ),
                          ),
                          SizedBox(height: 4),
                          // Deskripsi kategori
                          Expanded(
                            child: Text(
                              kategori.deskripsi,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.blue[600],
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 6),
                          // Tombol "Mulai" untuk masuk ke halaman kuis
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                // Simpan kategori terakhir & navigasi ke halaman kuis
                                simpanKategoriTerakhir(kategori.nama);
                                Navigator.pushNamed(
                                  context,
                                  '/kuis',
                                  arguments: kategori.nama,
                                );
                              },
                              child: Text('Mulai'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue, 
                                foregroundColor:
                                    Colors.white, 
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 10),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
