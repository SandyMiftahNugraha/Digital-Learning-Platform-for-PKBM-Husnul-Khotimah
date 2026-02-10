import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config.dart';

class AdminModulPage extends StatefulWidget {
  @override
  _AdminModulPageState createState() => _AdminModulPageState();
}

class _AdminModulPageState extends State<AdminModulPage> {
  List modulList = [];

  @override
  void initState() {
    super.initState();
    fetchModul();
  }

  Future<void> fetchModul() async {
    final response =
        await http.get(Uri.parse('${AppConfig.baseUrl}get_modul.php'));
    if (response.statusCode == 200) {
      setState(() {
        modulList = json.decode(response.body);
      });
    }
  }

  Future<void> deleteModul(String id) async {
    final response = await http.post(
      Uri.parse('${AppConfig.baseUrl}delete_modul.php'),
      body: {'id': id},
    );
    final data = json.decode(response.body);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(data['message'])));
    if (data['status']) {
      fetchModul();
    }
  }

  void showModulDialog({Map? modul}) {
    final titleController = TextEditingController(text: modul?['title'] ?? '');
    final descController =
        TextEditingController(text: modul?['description'] ?? '');
    final subjectController =
        TextEditingController(text: modul?['subject'] ?? '');
    final detailController =
        TextEditingController(text: modul?['detail'] ?? '');
    final fileController =
        TextEditingController(text: modul?['file_url'] ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(modul != null ? 'Edit Modul' : 'Tambah Modul'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildInput('Judul', titleController),
              _buildInput('Deskripsi', descController),
              _buildInput('Pelajaran', subjectController),
              _buildInput('Detail', detailController),
              _buildInput('File URL', fileController),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () async {
              final isEdit = modul != null;
              final modulId = modul != null ? modul['id'] ?? '' : '';

              final response = await http.post(
                Uri.parse(
                    '${AppConfig.baseUrl}${isEdit ? 'update_modul.php' : 'add_modul.php'}'),
                body: {
                  if (isEdit) 'id': modulId,
                  'title': titleController.text,
                  'description': descController.text,
                  'subject': subjectController.text,
                  'detail': detailController.text,
                  'file_url': fileController.text,
                },
              );
              final data = json.decode(response.body);
              Navigator.pop(context);
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(data['message'])));
              if (data['status']) fetchModul();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: Text(modul != null ? 'Update' : 'Simpan'),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kelola Modul Pembelajaran'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => showModulDialog(),
          ),
        ],
      ),
      body: modulList.isEmpty
          ? Center(child: Text('Belum ada modul'))
          : ListView.builder(
              itemCount: modulList.length,
              itemBuilder: (context, index) {
                final modul = modulList[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    title: Text(modul['title']),
                    subtitle: Text(modul['subject'] ?? ''),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => showModulDialog(modul: modul),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text('Hapus Modul'),
                              content: Text(
                                  'Apakah yakin ingin menghapus modul ini?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Batal'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    deleteModul(modul['id']);
                                  },
                                  child: Text('Hapus'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
