import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config.dart';

class AdminQuizPage extends StatefulWidget {
  @override
  _AdminQuizPageState createState() => _AdminQuizPageState();
}

class _AdminQuizPageState extends State<AdminQuizPage> {
  String selectedKategori = 'Matematika';
  List soalList = [];

  final questionController = TextEditingController();
  final optionAController = TextEditingController();
  final optionBController = TextEditingController();
  final optionCController = TextEditingController();
  final correctAnswerController = TextEditingController();

  List<String> kategoriList = [
    'Matematika',
    'IPA',
    'IPS',
    'Bahasa Indonesia',
    'Bahasa Inggris',
    'Seni Budaya'
  ];

  @override
  void initState() {
    super.initState();
    fetchSoal();
  }

  Future<void> fetchSoal() async {
    final response = await http.get(
      Uri.parse(
          '${AppConfig.baseUrl}get_quiz_admin.php?kategori=${Uri.encodeComponent(selectedKategori)}'),
    );
    if (response.statusCode == 200) {
      setState(() {
        soalList = json.decode(response.body);
      });
    }
  }

  Future<void> addSoal() async {
    final response = await http.post(
      Uri.parse('${AppConfig.baseUrl}add_quiz.php'),
      body: {
        'kategori': selectedKategori,
        'category': selectedKategori,
        'question': questionController.text,
        'option_a': optionAController.text,
        'option_b': optionBController.text,
        'option_c': optionCController.text,
        'correct_answer': correctAnswerController.text,
      },
    );
    final data = json.decode(response.body);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(data['message'])));
    if (data['status']) {
      Navigator.pop(context);
      fetchSoal();
      clearForm();
    }
  }

  Future<void> updateSoal(String id) async {
    final response = await http.post(
      Uri.parse('${AppConfig.baseUrl}update_quiz.php'),
      body: {
        'id': id,
        'kategori': selectedKategori,
        'category': selectedKategori,
        'question': questionController.text,
        'option_a': optionAController.text,
        'option_b': optionBController.text,
        'option_c': optionCController.text,
        'correct_answer': correctAnswerController.text,
      },
    );
    final data = json.decode(response.body);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(data['message'])));
    if (data['status']) {
      Navigator.pop(context);
      fetchSoal();
      clearForm();
    }
  }

  Future<void> deleteSoal(String id) async {
    final response = await http.post(
      Uri.parse('${AppConfig.baseUrl}delete_quiz.php'),
      body: {'id': id},
    );
    final data = json.decode(response.body);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(data['message'])));
    if (data['status']) {
      fetchSoal();
    }
  }

  void clearForm() {
    questionController.clear();
    optionAController.clear();
    optionBController.clear();
    optionCController.clear();
    correctAnswerController.clear();
  }

  void showQuizDialog({Map? soal}) {
    if (soal != null) {
      questionController.text = soal['question'];
      optionAController.text = soal['option_a'];
      optionBController.text = soal['option_b'];
      optionCController.text = soal['option_c'];
      correctAnswerController.text = soal['correct_answer'];
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(soal == null ? 'Tambah Soal' : 'Edit Soal'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _buildInput('Pertanyaan', questionController),
              _buildInput('Pilihan A', optionAController),
              _buildInput('Pilihan B', optionBController),
              _buildInput('Pilihan C', optionCController),
              _buildInput('Jawaban Benar', correctAnswerController),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Batal', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () {
              if (soal == null) {
                addSoal();
              } else {
                updateSoal(soal['id']);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            child: Text(soal == null ? 'Simpan' : 'Perbarui'),
          ),
        ],
      ),
    ).then((_) => clearForm());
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
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Kelola Soal Kuis'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(icon: Icon(Icons.add), onPressed: () => showQuizDialog()),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<String>(
              value: selectedKategori,
              decoration: InputDecoration(
                labelText: 'Pilih Kategori',
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              items: kategoriList.map((kategori) {
                return DropdownMenuItem(
                  value: kategori,
                  child: Text(kategori),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedKategori = value);
                  fetchSoal();
                }
              },
            ),
          ),
          Expanded(
            child: soalList.isEmpty
                ? Center(child: Text('Belum ada soal untuk kategori ini'))
                : ListView.builder(
                    itemCount: soalList.length,
                    itemBuilder: (context, index) {
                      final soal = soalList[index];
                      return Card(
                        margin:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          title: Text(
                            soal['question'],
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle:
                              Text("Jawaban Benar: ${soal['correct_answer']}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: Colors.orange),
                                onPressed: () => showQuizDialog(soal: soal),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => deleteSoal(soal['id']),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
