import 'package:flutter/material.dart';

class Statel extends StatefulWidget {
  const Statel({super.key});

  @override
  State<Statel> createState() => _StatelState();
}

class _StatelState extends State<Statel> {
  int totalKlik = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Latihan state")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Text(totalKlik.topString(), style: TextStyle(fontSize: 28))
            Text("Hasil dari klik"), Text('$totalKlik'),
          ],
        ),
      ),
      // ketika ada perubahandata hrs di ksh tau untuk di render ulg
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            //  totalKlik += 1;
          });
          totalKlik += 1;
          print(totalKlik);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
