// Importation du fichier AppState qui gère l'état global de l'application
import 'package:app_mvvm_ingc_esmt/app_state.dart';
// Importation du fichier Routeur qui définit les routes de navigation
import 'package:app_mvvm_ingc_esmt/utils/Routeur.dart';
// Importation du fichier ThemePerso qui définit les thèmes personnalisés
import 'package:app_mvvm_ingc_esmt/utils/theme_perso.dart';
// Importation de la page d'accueil
import 'package:app_mvvm_ingc_esmt/views/page_accueil.dart';
// Importation du package Flutter Material Design
import 'package:flutter/material.dart';
// Importation pour la localisation globale (traduction des composants Flutter)
import 'package:flutter_localizations/flutter_localizations.dart';
// Importation du package Provider pour la gestion d'état
import 'package:provider/provider.dart';

// Fonction principale, point d'entrée de l'application
void main(){
  // Création d'une instance de AppState (singleton)
  AppState appState = AppState();
  // Lancement de l'application avec un ChangeNotifierProvider qui met AppState à disposition de tous les widgets
  runApp( ChangeNotifierProvider(
    // Création du provider avec l'instance de AppState
    create:(context)=> appState,
    // Widget racine de l'application
    child: MonApplication()
  ));
}
// Classe principale de l'application, widget sans état
class MonApplication extends StatelessWidget {
  // Constructeur const avec une clé optionnelle
  const MonApplication({super.key});

  // Méthode de construction du widget (appelée automatiquement par Flutter)
  @override
  Widget build(BuildContext context) {
    // Affichage d'un message dans la console lors de la construction
    print("construction de l'apllication");
    // Abonnement de MonApplication à AppState pour réagir aux changements d'état
    context.watch<AppState>();
    // Retourne l'application Material Design
    return MaterialApp(
      // Désactive la bannière "Debug" en haut à droite
      debugShowCheckedModeBanner: false,
      // Route initiale définie dans Routeur
      initialRoute: Routeur.routeInitial,
      // Tableau des routes de navigation
      routes: Routeur.routes,
      // Gestion des routes inconnues (redirection vers PageAccueil)
      onUnknownRoute: (settings) =>
        MaterialPageRoute(builder: (context) => const PageAccueil()),
      // Langue par défaut : français de France
      locale: Locale('fr','FR'),
      // Langues supportées : français et anglais
      supportedLocales: [Locale('fr','FR'), Locale('en','US')],
      // Délégués pour la traduction des widgets Material, Cupertino et widgets généraux
      localizationsDelegates:{
        GlobalWidgetsLocalizations.delegate, 
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      },
      // Thème clair personnalisé
      theme: ThemePerso.modeClair,
      // Thème sombre personnalisé
      darkTheme: ThemePerso.modeSombre,

      // Sélection du thème en fonction du choix de l'utilisateur (clair/sombre/système)
      themeMode: AppState().themeChoisi ?? ThemeMode.system,

    );
  }
}