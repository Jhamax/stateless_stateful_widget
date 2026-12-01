import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Stateless & Stateful Widget'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <Widget>[
              // 1. Stateless Widget
              Heading(text: "Ini Stateless Widget"),
              SizedBox(height: 24.0),
              // 2. Stateful Widget
              BiggerText(text: "Ini Stateful Widget"),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 1. STATELESS WIDGET ---
class Heading extends StatelessWidget {
  final String text;

  const Heading({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

// --- 2. STATEFUL WIDGET ---
class BiggerText extends StatefulWidget {
  final String text;

  const BiggerText({Key? key, required this.text}) : super(key: key);

  @override
  _BiggerTextState createState() => _BiggerTextState();
}

class _BiggerTextState extends State<BiggerText> {
  double _textSize = 16.0;
  bool _isBig = false; // Menyimpan status apakah teks sedang besar atau kecil

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          widget.text,
          style: TextStyle(fontSize: _textSize),
        ),
        const SizedBox(height: 8.0),
        ElevatedButton(
          // Jika sedang besar, teks tombol jadi "Perkecil", jika kecil jadi "Perbesar"
          child: Text(_isBig ? "Perkecil" : "Perbesar"),
          onPressed: () {
            setState(() {
              _isBig = !_isBig; // Balikkan status boolean
              _textSize = _isBig ? 32.0 : 16.0; // Ubah ukuran berdasarkan status
            });
          },
        ),
      ],
    );
  }
}