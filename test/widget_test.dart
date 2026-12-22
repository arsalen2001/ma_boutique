import 'package:flutter_test/flutter_test.dart';

import 'package:ma_boutique/main.dart';

void main() {
  testWidgets('affiche l’écran de connexion', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaBoutiqueApp(connecte: false, nom: ''),
    );

    expect(find.text('Ma Boutique'), findsOneWidget);
    expect(find.text('Nom d’utilisateur'), findsOneWidget);
    expect(find.text('Mot de passe'), findsOneWidget);
  });

  testWidgets('affiche l’accueil mémorisé', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaBoutiqueApp(connecte: true, nom: 'Sara'),
    );

    expect(find.text('Bonjour, Sara !'), findsOneWidget);
    expect(find.text('Voir les produits'), findsOneWidget);
  });
}
