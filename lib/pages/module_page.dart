import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';

import '../config.dart';

class ModulePage extends StatefulWidget {
  @override
  _ModulePageState createState() => _ModulePageState();
}

class _ModulePageState extends State<ModulePage> {
  List modulList = [];

  // Fungsi untuk mengambil data modul dari server
  Future<void> fetchModul() async {
    final response =
        await http.get(Uri.parse('${AppConfig.baseUrl}get_modul.php'));
    if (response.statusCode == 200) {
      setState(() {
        modulList = json.decode(response.body);
      });
    } else {
      throw Exception('Failed to load modul');
    }
  }

  // Fungsi untuk membuka file modul (URL)
  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak bisa membuka file modul')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchModul(); // Ambil data modul saat halaman dibuka
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Modul Pembelajaran',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: modulList.length,
        itemBuilder: (context, index) {
          var modul = modulList[index];
          return Card(
            color: Colors.blue[50],
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            margin: EdgeInsets.symmetric(vertical: 10),
            elevation: 5,
            child: ListTile(
              leading: Icon(Icons.book, color: Colors.blue, size: 36),
              title: Text(
                modul['title'],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(modul['description']),
              trailing:
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.blue),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(modul['title']),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Mata Pelajaran: ${modul['subject'] ?? '-'}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(modul['detail'] ?? 'Tidak ada penjelasan.'),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Tutup'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _launchURL(modul['file_url']);
                        },
                        child: Text('Lihat Detail'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white, // teks putih
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
