import 'package:flutter/material.dart';

class List2 extends StatelessWidget {
  const List2({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> mhs = [
      {"nama": "Bobi", "usia": 17},
      {"nama": "Reyna", "usia": 19},
      {"nama": "Musang", "usia": 15},
      {"nama": "Nina Bobo", "usia": 15},
      {"nama": "Asoy", "usia": 16},
    ];
    return Scaffold(
      appBar: AppBar(title: Text("Latihan  layout")),
      body: ListView.builder(
        itemCount: mhs.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: mhs[index]["usia"] <= 16
                    ? Colors.red
                    : Colors.amberAccent,
              ),
              child: ListTile(
                title: Text(mhs[index]["nama"]),
                subtitle: Text(mhs[index]["usia"].toString()),
              ),
            ),
          );
        },
      ),
    );
  }
}
