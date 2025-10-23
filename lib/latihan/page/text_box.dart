import 'package:flutter/material.dart';

class PageTextBox extends StatefulWidget {
  const PageTextBox({super.key});

  @override
  State<PageTextBox> createState() => _MakeTextBoxState();
}

class _MakeTextBoxState extends State<PageTextBox> {
  bool _showpassword = true; // membuat variable
  final TextEditingController _namacontrol = TextEditingController();
  final TextEditingController _passwordcontrol = TextEditingController();
  final TextEditingController _tanggallahir = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Text Box Flutter")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            // text field nama lengkap
            Text("Nama :"),
            TextField(
              controller: _namacontrol,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person_2),
                hintText: "Masukkan Nama Lengkap",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // text field kata sandi
            Text("Kata Sandi :"),
            TextField(
              controller: _passwordcontrol,
              obscureText: _showpassword,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _showpassword = !_showpassword;
                    });
                  },
                  icon: Icon(
                    // jika kondisi true tampilkan icons remove, jika false tampilan
                    _showpassword
                        ? Icons
                              .remove_red_eye // ? ternery penggati if
                        : Icons.visibility_off,
                  ),
                ),
                hintText: "Masukkan Kata Sandi",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // inputan tanggal lahir
            Text("Tanggal Lahir:"),
            TextField(
              controller: _tanggallahir,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.calendar_month),
                hintText: "dd-mm-yyyy",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onTap: () async {
                DateTime? pilihTanggal = await showDatePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  initialDate: DateTime.now(),
                );
                // cek tanggal yg akan dipilih
                if (pilihTanggal != null) {
                  setState(() {
                    _tanggallahir.text =
                        '${pilihTanggal.day}-${pilihTanggal.month}-${pilihTanggal.year}';
                    //  _namacontrol.text = _tanggallahir.text; untuk membuat terbalik nama dan tgl
                  });
                }
              },
            ),

            ElevatedButton(
              onPressed: () {
                print(_namacontrol.text); // melihatnya di debug console
                print(_passwordcontrol.text);
                print(_tanggallahir.text);
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}

// Membuat TeksBox ke tengah
// body: Center(
      //   child: Padding(
      //     padding: const EdgeInsets.all(8.0),
      //     child: TextField(
      //       maxLength: 50, //minimal yg mau dimasukkan brp kata
      //       obscureText: true, //kegunaannya untuk membuat password
      //       decoration: InputDecoration(
      //         prefixIcon: Icon(Icons.person),
      //         suffixText: "S.T", //ujung form
      //         labelText: "Nama Lengkap",
      //         hintText: "Masukkan nama lengkap",
      //         border: OutlineInputBorder(
      //           borderRadius: BorderRadius.all(Radius.circular(10)),
      //         ),
      //       ),
      //     ),
      //   ),
      // ),