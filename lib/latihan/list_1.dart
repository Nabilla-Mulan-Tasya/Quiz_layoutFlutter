import 'package:flutter/material.dart';

class List1 extends StatelessWidget {
  const List1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Latihan Layout")),
      body: ListView(
        //jika ingin scroll gunakan ini
        padding: EdgeInsets.all(9),
        children: [
          ListTile(
            title: Text("Bunga melati"),
            subtitle: Text("Manager"),
            leading: Icon(Icons.person),
            hoverColor: Colors.brown,
            //   Container(
            //   height: 400,
            //   decoration: BoxDecoration(color: Colors.blueAccent),
            // ),
            // Container(
            //   height: 400,
            //   decoration: BoxDecoration(color: Colors.blueGrey),
            // ),
          ),
          ListTile(
            title: Text("Annisoy"),
            subtitle: Text("Leader"),
            leading: Icon(Icons.person),
            hoverColor: Colors.brown,
          ),
        ],
      ),
    );
  }
}
