import 'package:flutter/material.dart';

void main() {
  runApp(const SimonVsAnimeWikiApp());
}

class SimonVsAnimeWikiApp extends StatelessWidget {
  const SimonVsAnimeWikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simon vs Anime Wiki',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff9b6cff),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xff0e0d16),
        useMaterial3: true,
      ),
      home: const WikiHomePage(),
    );
  }
}

class WikiHomePage extends StatelessWidget {
  const WikiHomePage({super.key});

  static const categories = <({String title, IconData icon, String subtitle})>[
    (title: 'Χαρακτήρες', icon: Icons.people_alt_outlined, subtitle: 'Ήρωες, αντίπαλοι και σύμμαχοι'),
    (title: 'Φατρίες', icon: Icons.groups_outlined, subtitle: 'Ομάδες και οργανισμοί'),
    (title: 'Δυνάμεις', icon: Icons.auto_awesome_outlined, subtitle: 'Ικανότητες, τεχνικές και πρωτόκολλα'),
    (title: 'Αντικείμενα', icon: Icons.inventory_2_outlined, subtitle: 'Όπλα, artifacts και σύμβολα'),
    (title: 'Τοποθεσίες', icon: Icons.location_on_outlined, subtitle: 'Μέρη, realms και πεδία μάχης'),
    (title: 'Timeline', icon: Icons.timeline_outlined, subtitle: 'Κεφάλαια και σημαντικά γεγονότα'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simon vs Anime'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: 'Αναζήτηση',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Το Wiki του κόσμου',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Μια offline εγκυκλοπαίδεια για το Simon vs Anime.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white70,
                ),
          ),
          const SizedBox(height: 28),
          for (final category in categories) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                leading: Icon(category.icon, size: 30),
                title: Text(category.title),
                subtitle: Text(category.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
