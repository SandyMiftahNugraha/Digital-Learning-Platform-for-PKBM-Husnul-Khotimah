import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config.dart';

class QuizPage extends StatefulWidget {
  final String kategori;

  const QuizPage({super.key, required this.kategori});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List quizList = [];
  int currentQuestion = 0;
  int score = 0;
  bool isLoading = true;
  bool showResult = false;
  List<Map<String, dynamic>> answered = [];
  bool noData = false;
  String? selectedAnswer;

  Future<void> fetchQuiz() async {
    try {
      final response = await http.get(
        Uri.parse(
            '${AppConfig.baseUrl}get_quiz.php?kategori=${Uri.encodeComponent(widget.kategori)}'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          quizList = data;
          isLoading = false;
          noData = quizList.isEmpty;
        });
      } else {
        throw Exception('Gagal memuat kuis');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        noData = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan koneksi:\n${e.toString()}')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchQuiz();
  }

  void submitAnswer() {
    final current = quizList[currentQuestion];
    final correct = current['correct_answer'];
    bool isCorrect = selectedAnswer == correct;

    if (isCorrect) score++;

    answered.add({
      'question': current['question'],
      'selected': selectedAnswer,
      'correct': correct,
      'isCorrect': isCorrect,
    });

    selectedAnswer = null;
  }

  void nextQuestion() {
    submitAnswer();
    setState(() {
      currentQuestion++;
    });
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        selectedAnswer = null;
        if (answered.length > currentQuestion) {
          answered.removeLast();
          score = answered.where((a) => a['isCorrect'] == true).length;
        }
      });
    }
  }

  void finishQuiz() {
    submitAnswer();
    setState(() {
      showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Quiz: ${widget.kategori}'),
          backgroundColor: Colors.blue,
        ),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (noData) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Quiz: ${widget.kategori}'),
          backgroundColor: Colors.blue,
        ),
        body: Center(child: Text('Belum ada soal untuk kategori ini')),
      );
    }

    if (showResult) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Hasil Kuis: ${widget.kategori}'),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                'Skor Anda: $score dari ${quizList.length}',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: answered.length,
                  itemBuilder: (context, index) {
                    final item = answered[index];
                    return Card(
                      color: item['isCorrect']
                          ? Colors.green[100]
                          : Colors.red[100],
                      child: ListTile(
                        title: Text(item['question']),
                        subtitle: Text(
                          'Jawaban Anda: ${item['selected']}\nJawaban Benar: ${item['correct']}',
                        ),
                      ),
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: Text('Kembali'),
              ),
            ],
          ),
        ),
      );
    }

    var quiz = quizList[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz: ${widget.kategori}'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              color: Colors.blue[50],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Soal ${currentQuestion + 1} dari ${quizList.length}',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(quiz['question'], style: TextStyle(fontSize: 16)),
                    SizedBox(height: 16),
                    for (var opt in ['option_a', 'option_b', 'option_c'])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: selectedAnswer == quiz[opt]
                                ? Colors.green
                                : Colors.blue,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              selectedAnswer = quiz[opt];
                            });
                          },
                          child: Center(
                            child: Text(
                              quiz[opt],
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (currentQuestion > 0)
                  ElevatedButton(
                    onPressed: previousQuestion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Kembali'),
                  ),
                if (currentQuestion < quizList.length - 1)
                  ElevatedButton(
                    onPressed: selectedAnswer != null ? nextQuestion : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Lanjut'),
                  ),
                if (currentQuestion == quizList.length - 1)
                  ElevatedButton(
                    onPressed: selectedAnswer != null ? finishQuiz : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Kirim Jawaban'),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
