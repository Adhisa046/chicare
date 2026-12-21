
import 'package:flutter/material.dart';

void main() {
  runApp(const ChicareApp());
}

class ChicareApp extends StatelessWidget {
  const ChicareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chicare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7FAF7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF238B57),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF238B57),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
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
  int selectedIndex = 0;

  final List<String> titles = [
    'Beranda',
    'Deteksi Penyakit',
    'Informasi Penyakit',
    'Artikel Edukasi',
    'Riwayat Deteksi',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[selectedIndex]),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifikasi Chicare'),
                ),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: const [
          BerandaContent(),
          MenuContent(
            icon: Icons.camera_alt_outlined,
            title: 'Deteksi Penyakit',
            description:
                'Periksa kondisi tanaman cabai melalui foto daun.',
          ),
          MenuContent(
            icon: Icons.local_florist_outlined,
            title: 'Informasi Penyakit',
            description:
                'Pelajari berbagai penyakit pada tanaman cabai.',
          ),
          MenuContent(
            icon: Icons.menu_book_outlined,
            title: 'Artikel Edukasi',
            description:
                'Baca artikel dan tips perawatan tanaman cabai.',
          ),
          MenuContent(
            icon: Icons.history,
            title: 'Riwayat Deteksi',
            description:
                'Lihat riwayat hasil deteksi penyakit tanaman cabai.',
          ),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.camera_alt_outlined),
            label: 'Deteksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.eco_outlined),
            label: 'Penyakit',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Artikel',
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}

class BerandaContent extends StatelessWidget {
  const BerandaContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFFE1F2E7),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang di Chicare!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF175C37),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Kenali penyakit tanaman cabai dan temukan '
                'informasi penanganannya dengan mudah.',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          'Menu Utama',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        const FeatureCard(
          icon: Icons.camera_alt_outlined,
          title: 'Deteksi Penyakit',
          description: 'Deteksi penyakit tanaman cabai.',
        ),

        const FeatureCard(
          icon: Icons.eco_outlined,
          title: 'Informasi Penyakit',
          description: 'Kenali gejala dan penyebab penyakit.',
        ),

        const FeatureCard(
          icon: Icons.menu_book_outlined,
          title: 'Artikel Edukasi',
          description: 'Pelajari cara merawat tanaman cabai.',
        ),

        const FeatureCard(
          icon: Icons.history,
          title: 'Riwayat Deteksi',
          description: 'Lihat hasil deteksi sebelumnya.',
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE1F2E7),
          child: Icon(
            icon,
            color: const Color(0xFF238B57),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class MenuContent extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const MenuContent({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: const Color(0xFF238B57),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}