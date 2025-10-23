import 'package:flutter/material.dart';
import 'package:latihan_flutter/latihan/page/text_box.dart';
import 'package:latihan_flutter/tugas/quizLayout1.dart';

void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Quiz1());
    //   routes: {
    //     "/": (context) => Page1(),
    //     "/Ini Halaman2": (context) => Page2(),
    //   },
    //   initialRoute: "/", membuat url di website menjdi berbeda
  }
}
