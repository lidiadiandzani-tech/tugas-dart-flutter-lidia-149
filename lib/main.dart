import 'package:flutter/material.dart';

// Ganti dengan data diri dan warna pilihan Anda
const String nama = 'Maulidia Diandzani';
const String nim = '241080200149';
const String prodi = 'Informatika';
const Color warnaPilihan = Color(0xFFB8F500);

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Project Pertama',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: warnaPilihan),
      ),
      home: const ProfilPage(),
    );
  }
}

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  int _suka = 100;

  void _tambahSuka() => setState(() => _suka++);
  void _reset() => setState(() => _suka = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset',
            onPressed: _reset,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
            const SizedBox(height: 16),
            Text(nama, style: Theme.of(context).textTheme.headlineSmall),
            const Text('NIM: $nim'),
            const Text('Prodi: $prodi'),
            const SizedBox(height: 24),
            Text('Jumlah suka: $_suka'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahSuka,
        tooltip: 'Suka',
        child: const Icon(Icons.thumb_up),
      ),
    );
  }
}
