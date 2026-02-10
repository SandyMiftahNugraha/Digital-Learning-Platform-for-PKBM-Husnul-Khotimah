import 'package:flutter/material.dart';
import 'pages/school_home_page.dart';
import 'pages/quiz_kategori_page.dart';
import 'pages/quiz_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Edukasi',
      home: SchoolHomePage(),
      routes: {
        '/kategori': (context) => QuizKategoriPage(),
        '/kuis': (context) {
          final String kategori =
              ModalRoute.of(context)!.settings.arguments as String;
          return QuizPage(kategori: kategori);
        },
      },
    );
  }
}
