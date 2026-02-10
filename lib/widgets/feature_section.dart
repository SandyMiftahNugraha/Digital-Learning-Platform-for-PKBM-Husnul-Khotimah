import 'package:flutter/material.dart';
import '../pages/profile_page.dart';
import '../pages/location_page.dart';
import '../pages/module_page.dart';
import '../pages/quiz_kategori_page.dart';

class FeatureSection extends StatefulWidget {
  const FeatureSection({super.key});

  @override
  State<FeatureSection> createState() => _FeatureSectionState();
}

class _FeatureSectionState extends State<FeatureSection> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _allFeatures = [
    {
      'title': 'Profil',
      'icon': Icons.person_outline,
      'color': Colors.blue,
      'page': ProfilePage(),
    },
    {
      'title': 'Lokasi',
      'icon': Icons.location_on_outlined,
      'color': Colors.red,
      'page': LocationPage(),
    },
    {
      'title': 'Modul',
      'icon': Icons.menu_book_outlined,
      'color': Colors.orange,
      'page': ModulePage(),
    },
    {
      'title': 'Quiz',
      'icon': Icons.quiz_outlined,
      'color': Colors.green,
      'page': QuizKategoriPage(),
    },
  ];

  List<Map<String, dynamic>> _filteredFeatures = [];

  @override
  void initState() {
    super.initState();
    _filteredFeatures = _allFeatures;
    _searchController.addListener(_filterFeatures);
  }

  void _filterFeatures() {
    final keyword = _searchController.text.toLowerCase();
    setState(() {
      _filteredFeatures = _allFeatures.where((feature) {
        return feature['title'].toLowerCase().contains(keyword);
      }).toList();
    });
  }

  void _showPanduanDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Panduan Aplikasi'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Berikut ini adalah panduan penggunaan aplikasi:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text('1. Masuk sebagai peserta atau admin.'),
              Text('2. Pilih mata pelajaran pada halaman beranda.'),
              Text('3. Akses modul untuk membaca materi pembelajaran.'),
              Text('4. Ikuti kuis berdasarkan mata pelajaran.'),
              Text('5. Cek hasil nilai setelah menyelesaikan kuis.'),
              Text(
                  '6. Admin dapat menambah, edit, dan hapus data modul & soal.'),
              SizedBox(height: 16),
              Text(
                'Pastikan terhubung dengan internet saat menggunakan fitur kuis dan modul.',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search & Lokasi
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Cari fitur...',
                        border: InputBorder.none,
                        icon: Icon(Icons.search),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.location_on, size: 16),
                  label: Text('PKBM'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            Text(
              'Fitur Utama',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),

            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: _filteredFeatures.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final feature = _filteredFeatures[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => feature['page']),
                    );
                  },
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: feature['color'].withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(feature['icon'],
                            size: 28, color: feature['color']),
                      ),
                      SizedBox(height: 8),
                      Text(
                        feature['title'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: 24),

            // Panduan Aplikasi
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue),
                      SizedBox(width: 10),
                      Text(
                        'Panduan Aplikasi',
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Pelajari cara menggunakan aplikasi ini untuk pembelajaran & manajemen kuis.',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => _showPanduanDialog(context),
                    icon: Icon(Icons.menu_book, color: Colors.white),
                    label: Text('Lebih Lanjut',
                        style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding:
                          EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
