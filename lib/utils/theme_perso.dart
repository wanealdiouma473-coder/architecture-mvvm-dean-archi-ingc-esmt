// Importation du package Flutter Material pour utiliser ThemeData
import 'package:flutter/material.dart';

// Classe abstraite contenant les thèmes personnalisés de l'application
abstract class ThemePerso {
  // Thème clair statique et final (ne peut pas être modifié après initialisation)
  static final ThemeData modeClair = ThemeData(
    // Schéma de couleur généré à partir d'une couleur de base (rose)
    colorScheme:ColorScheme.fromSeed(
      seedColor: Colors.pink,  // Couleur de départ pour générer la palette
      brightness: Brightness.light,  // Luminosité claire
    ),
    // Utilisation de Material Design 3
    useMaterial3: true,
    // Thème de la barre d'application (AppBar)
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.pink,  // Fond rose
      foregroundColor: Colors.white,  // Texte blanc
      centerTitle: true,  // Titre centré
    )
  );
  // Thème sombre statique et final
  static final ThemeData modeSombre = ThemeData(
    // Schéma de couleur généré à partir de la couleur violette
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.purple,  // Couleur de départ violette
      brightness: Brightness.dark,  // Luminosité sombre
    ),
    // Utilisation de Material Design 3
    useMaterial3: true,
    // Thème de la barre d'application
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.purple,  // Fond violet
      centerTitle: true,  // Titre centré
    )
  );
}