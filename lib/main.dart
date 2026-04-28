import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final a = TextEditingController();
  final b = TextEditingController();
  final c = TextEditingController();

  String r = '';

  void x() {
    double n1 = double.tryParse(a.text) ?? 0;
    double n2 = double.tryParse(b.text) ?? 0;
    double n3 = double.tryParse(c.text) ?? 0;

    double m = (n1 + n2 + n3) / 3;

    String s = '';

    if (m >= 7) {
      s = 'Aprovado';
    } else if (m >= 5) {
      s = 'Recuperação';
    } else {
      s = 'Reprovado';
    }

    setState(() {
      r = 'Média: ${m.toStringAsFixed(1)} - $s';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: a,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nota 1'),
            ),
            TextField(
              controller: b,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nota 2'),
            ),
            TextField(
              controller: c,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nota 3'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: x, child: const Text('Calcular')),
            const SizedBox(height: 20),
            Text(r, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
