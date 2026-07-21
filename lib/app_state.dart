// Importation du package Flutter Material pour utiliser ChangeNotifier
import 'package:flutter/material.dart';

// Classe AppState qui hérite de ChangeNotifier pour le pattern observable
class AppState extends ChangeNotifier{
  // Instance statique privée pour le design pattern Singleton
  static final AppState _singleton = AppState._internal();

  // Constructeur privé nommé _internal (empêche l'instanciation directe)
   AppState._internal();

  // Factory qui retourne toujours la même instance unique (Singleton)
  factory AppState() => _singleton;

  // Variable qui stocke le thème choisi (clair, sombre ou système)
  ThemeMode? themeChoisi;

  // Booléen indiquant si l'utilisateur est connecté
  bool estConnect = false;

  // Méthode pour mettre à jour l'état et notifier tous les widgets abonnés
  void update(VoidCallback callback){
    // Exécution du callback passé en paramètre
    callback();
    // Notification de tous les widgets écoutant cette instance pour qu'ils se reconstruisent
    notifyListeners();
  }
}