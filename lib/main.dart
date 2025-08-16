import 'package:flutter/material.dart';

void main() {
  runApp(const DiliPrestigeApp());
}

class DiliPrestigeApp extends StatelessWidget {
  const DiliPrestigeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dili Prestige',
      theme: ThemeData(
        primaryColor: const Color(0xFF0D47A1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          secondary: const Color(0xFFFFC107),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.black87),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dili Prestige',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 3,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      offset: Offset(0, 6),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bienvenue chez Dili Prestige',
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Votre partenaire en formation informatique, anglais et impression personnalisée.',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white70),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              Text('Nos Services', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 24),
              Wrap(
                spacing: 28,
                runSpacing: 28,
                children: [
                  _serviceCard(
                    context,
                    Icons.computer,
                    'Formations Informatique',
                    'Cours professionnels adaptés à tous niveaux.',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const InformatiquePage()),
                    ),
                  ),
                  _serviceCard(
                    context,
                    Icons.language,
                    'Formation Anglais',
                    'Améliorez votre anglais pour le travail et la vie.',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AnglaisPage()),
                    ),
                  ),
                  _serviceCard(
                    context,
                    Icons.print,
                    'Impression Personnalisée',
                    'T-shirts, mugs, goodies, flyers sur mesure.',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ImpressionPage()),
                    ),
                  ),
                  _serviceCard(
                    context,
                    Icons.house,
                    'Immobilier',
                    'Services d\'achat, vente et location de biens immobiliers.',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ImmobilierPage()),
                    ),
                  ),
                  _serviceCard(
                    context,
                    Icons.storefront,
                    'Commerce Général',
                    'Vente de produits divers pour vos besoins quotidiens.',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CommercePage()),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Contactez-nous', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(Icons.phone, color: Colors.green, size: 28),
                        SizedBox(width: 14),
                        Text('+223 98 04 22 715', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.red, size: 28),
                        SizedBox(width: 14),
                        Flexible(child: Text('Kati Fouga, Bamako, Mali', style: TextStyle(fontSize: 16))),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.email, color: Colors.blue, size: 28),
                        SizedBox(width: 14),
                        Text('contact@diliprestige.ml', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 80),
              Center(
                child: Text(
                  '© 2025 Dili Prestige - Tous droits réservés',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _serviceCard(BuildContext context, IconData icon, String title, String description, {required VoidCallback onTap}) {
    return SizedBox(
      width: 280,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: Theme.of(context).colorScheme.secondary.withOpacity(0.3),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          shadowColor: Theme.of(context).primaryColor.withOpacity(0.5),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            child: Column(
              children: [
                Icon(icon, size: 56, color: Theme.of(context).primaryColor),
                const SizedBox(height: 20),
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text(description, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== Pages détaillées améliorées =====================

class InformatiquePage extends StatelessWidget {
  const InformatiquePage({super.key});

  final List<Map<String, dynamic>> niveaux = const [
    {
      'niveau': 'Débutant',
      'cours': ['Initiation à l\'informatique', 'Bureautique (Word, Excel, PowerPoint)'],
    },
    {
      'niveau': 'Intermédiaire',
      'cours': ['Programmation en Python', 'Bases de données', 'Réseaux'],
    },
    {
      'niveau': 'Avancé',
      'cours': ['Développement Flutter', 'Sécurité informatique', 'Administration système'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formations Informatique'),
        elevation: 3,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: niveaux.length,
        itemBuilder: (context, index) {
          final niveau = niveaux[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            elevation: 5,
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              title: Text(niveau['niveau'], style: Theme.of(context).textTheme.titleLarge),
              childrenPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              children: (niveau['cours'] as List<String>).map((cours) {
                return ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Theme.of(context).colorScheme.secondary),
                  title: Text(cours, style: const TextStyle(fontSize: 16)),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class AnglaisPage extends StatelessWidget {
  const AnglaisPage({super.key});

  final List<Map<String, dynamic>> niveaux = const [
    {
      'niveau': 'Débutant',
      'cours': ['Anglais basique', 'Expressions courantes'],
    },
    {
      'niveau': 'Intermédiaire',
      'cours': ['Conversation', 'Grammaire et vocabulaire'],
    },
    {
      'niveau': 'Avancé',
      'cours': ['Anglais professionnel', 'Rédaction avancée'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formation Anglais'),
        elevation: 3,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: niveaux.length,
        itemBuilder: (context, index) {
          final niveau = niveaux[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            elevation: 5,
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              title: Text(niveau['niveau'], style: Theme.of(context).textTheme.titleLarge),
              childrenPadding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              children: (niveau['cours'] as List<String>).map((cours) {
                return ListTile(
                  leading: Icon(Icons.check_circle_outline, color: Theme.of(context).colorScheme.secondary),
                  title: Text(cours, style: const TextStyle(fontSize: 16)),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class ImpressionPage extends StatelessWidget {
  const ImpressionPage({super.key});

  final List<String> services = const [
    'Impression sur T-shirts',
    'Impression sur mugs et bols',
    'Création de goodies personnalisés',
    'Conception et impression de flyers',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Impression Personnalisée'),
        elevation: 3,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: services.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.print, color: Theme.of(context).primaryColor, size: 30),
              title: Text(services[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}

class ImmobilierPage extends StatelessWidget {
  const ImmobilierPage({super.key});

  final List<String> services = const [
    'Achat de biens immobiliers',
    'Vente de propriétés',
    'Location d\'appartements et maisons',
    'Conseils en investissement immobilier',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Immobilier'),
        elevation: 3,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: services.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.house, color: Theme.of(context).colorScheme.primary, size: 30),
              title: Text(services[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}

class CommercePage extends StatelessWidget {
  const CommercePage({super.key});

  final List<String> produits = const [
    'Produits alimentaires',
    'Articles ménagers',
    'Équipements électroniques',
    'Vêtements et accessoires',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commerce Général'),
        elevation: 3,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: produits.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: ListTile(
              leading: Icon(Icons.storefront, color: Theme.of(context).colorScheme.primary, size: 30),
              title: Text(produits[index], style: const TextStyle(fontSize: 16)),
            ),
          );
        },
      ),
    );
  }
}
