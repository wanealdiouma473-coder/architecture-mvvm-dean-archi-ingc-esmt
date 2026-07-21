// Importation du package Flutter Material Design
import 'package:flutter/material.dart';

// Classe PageCompteur, widget avec état
class PageCompteur extends StatefulWidget {
  // Constructeur const avec clé optionnelle
  const PageCompteur({super.key});

  // Création de l'état mutable associé à ce widget
  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

// Classe d'état privée de PageCompteur
class _PageCompteurState extends State<PageCompteur> {
  @override
  // Méthode de construction du widget
    Widget build(BuildContext context) {
      // Widget temporaire (Placeholder) à remplacer par le contenu réel
      return const Placeholder();
  }
}