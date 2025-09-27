import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Percobaan Spacer")),
        body: Row(
          children: [
            kotakUji(Colors.amber),        // Kotak warna amber
            const Spacer(flex: 1),         // Spacer pertama (flex:1)
            SizedBox(                      // Kotak hijau dengan ukuran tetap
              width: 100,
              height: 100,
              child: kotakUji(Colors.green),
            ),
            const Spacer(flex: 2),         // Spacer kedua (flex:2)
            kotakUji(Colors.blue),         // Kotak warna biru
          ],
        ),
      ),
    );
  }
}

// Fungsi untuk membuat kotak berwarna
Widget kotakUji(Color warna) {
  return Container(
    width: 50,
    height: 50,
    color: warna,
  );
}
