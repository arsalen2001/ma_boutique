import 'package:flutter/material.dart';

import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatelessWidget {
  final String nom;

  const HomePage({super.key, required this.nom});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shopping_bag_outlined,
                size: 96,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Bonjour, $nom !',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Découvrez nos produits',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProduitsPage()),
                  );
                },
                icon: const Icon(Icons.store),
                label: const Text('Voir les produits'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
