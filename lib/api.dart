import 'dart:convert';

import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits() async {
  final reponse = await http.get(
    Uri.parse('https://dummyjson.com/products?limit=20'),
  );
  if (reponse.statusCode != 200) {
    throw Exception('Erreur API : ${reponse.statusCode}');
  }
  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}

Future<List<dynamic>> rechercherProduits(String mot) async {
  final reponse = await http.get(
    Uri.parse(
      'https://dummyjson.com/products/search?q=${Uri.encodeComponent(mot)}',
    ),
  );
  if (reponse.statusCode != 200) {
    throw Exception('Erreur API : ${reponse.statusCode}');
  }
  final donnees = jsonDecode(reponse.body);
  return donnees['products'];
}
