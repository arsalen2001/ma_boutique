import 'package:flutter/material.dart';

import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> produits;
  final rechercheController = TextEditingController();

  @override
  void initState() {
    super.initState();
    produits = chargerProduits();
  }

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  void lancerRecherche() {
    final mot = rechercheController.text.trim();
    setState(() {
      produits = mot.isEmpty ? chargerProduits() : rechercherProduits(mot);
    });
  }

  Future<void> recharger() async {
    setState(() {
      rechercheController.clear();
      produits = chargerProduits();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: rechercheController,
              decoration: InputDecoration(
                hintText: 'Rechercher un produit',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Rechercher',
                  onPressed: lancerRecherche,
                  icon: const Icon(Icons.arrow_forward),
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => lancerRecherche(),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: recharger,
              child: FutureBuilder<List<dynamic>>(
                future: produits,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return ListView(
                      children: [
                        const SizedBox(height: 120),
                        Icon(
                          Icons.cloud_off,
                          size: 64,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Erreur : ${snapshot.error}',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }

                  final liste = snapshot.data!;
                  if (liste.isEmpty) {
                    return ListView(
                      children: const [
                        SizedBox(height: 120),
                        Center(child: Text('Aucun produit trouvé')),
                      ],
                    );
                  }

                  return ListView.builder(
                    itemCount: liste.length,
                    itemBuilder: (context, index) {
                      final produit = liste[index];
                      final num prix = produit['price'];
                      final num note = produit['rating'] ?? 0;

                      return ListTile(
                        leading: Image.network(
                          produit['thumbnail'],
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                          webHtmlElementStrategy:
                              WebHtmlElementStrategy.fallback,
                        ),
                        title: Text(produit['title']),
                        subtitle: Row(
                          children: [
                            Text('${prix.toString()} USD'),
                            const SizedBox(width: 12),
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber,
                            ),
                            Text(note.toStringAsFixed(1)),
                          ],
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProduitPage(
                                titre: produit['title'],
                                prix: prix,
                                image: produit['thumbnail'],
                                stock: produit['stock'] as num,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
