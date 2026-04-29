import 'package:flutter/material.dart';

class HalamanKalkulator extends StatefulWidget {
  const HalamanKalkulator({super.key});

  @override
  State<HalamanKalkulator> createState() => _HalamanKalkulatorState();
}

class _HalamanKalkulatorState extends State<HalamanKalkulator> {
  String display = "";
  double hasil = 0;
  String operator = "";
  double angkaPertama = 0;

  void tekanAngka(String angka) {
    setState(() {
      display += angka;
    });
  }

  void pilihOperator(String op) {
    setState(() {
      angkaPertama = double.tryParse(display) ?? 0;
      operator = op;
      display = "";
    });
  }

  void hitung() {
    double angkaKedua = double.tryParse(display) ?? 0;

    setState(() {
      if (operator == "+") hasil = angkaPertama + angkaKedua;
      if (operator == "-") hasil = angkaPertama - angkaKedua;
      if (operator == "×") hasil = angkaPertama * angkaKedua;
      if (operator == "÷") {
        hasil = angkaKedua == 0 ? 0 : angkaPertama / angkaKedua;
      }

      display = hasil.toString();
    });
  }

  void clear() {
    setState(() {
      display = "";
      hasil = 0;
      operator = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.black,
            child: Text(
              display.isEmpty ? "0" : display,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 40, color: Colors.white),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              children: [
                tombol("7"),
                tombol("8"),
                tombol("9"),
                tombolOp("÷"),
                tombol("4"),
                tombol("5"),
                tombol("6"),
                tombolOp("×"),
                tombol("1"),
                tombol("2"),
                tombol("3"),
                tombolOp("-"),
                tombol("0"),
                tombol("C"),
                tombol("="),
                tombolOp("+"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget tombol(String text) {
    return InkWell(
      onTap: () {
        if (text == "C")
          clear();
        else if (text == "=")
          hitung();
        else
          tekanAngka(text);
      },
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(text, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }

  Widget tombolOp(String op) {
    return InkWell(
      onTap: () => pilihOperator(op),
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            op,
            style: const TextStyle(fontSize: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
