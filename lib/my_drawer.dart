import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'apropos_page.dart';
import 'home_page.dart';
import 'login_page.dart';
import 'produits_page.dart';

class MyDrawer extends StatelessWidget {
  final String nom;

  const MyDrawer({super.key, required this.nom});

  Future<void> deconnexion(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('connecte');
    await prefs.remove('nom');
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(nom),
              accountEmail: null,
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: ClipOval(
                  child: Image.asset(
                    'assets/logo.png',
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage(nom: nom)),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Produits'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProduitsPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('À propos'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AproposPage()),
                );
              },
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Déconnexion'),
              onTap: () => deconnexion(context),
            ),
          ],
        ),
      ),
    );
  }
}
