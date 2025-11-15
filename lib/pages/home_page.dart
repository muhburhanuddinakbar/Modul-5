import 'package:flutter/material.dart';
import 'temp_page.dart';
import 'dynamic_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home Akbar",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title("Navigasi Dasar"),
            _button("Push & Pop (ke Temp Page)", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TempPage()),
              );
            }),
            SizedBox(height: 20),

            _title("Named Routes + Kirim Data"),
            _button("Kirim Pesan ke About", () {
              Navigator.pushNamed(
                context,
                '/about',
                arguments: "Halo Muh Burhanuddin Akbar.",
              );
            }),
            SizedBox(height: 20),

            _title("Halaman Dinamis"),
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Masukkan judul halaman",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 12),

            _button("Buat Halaman Dinamis", () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DynamicPage(title: titleController.text),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _button(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          backgroundColor: Colors.deepPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: onPressed,
        child: Text(text, style: TextStyle(fontSize: 16, color: Colors.white)),
      ),
    );
  }
}
