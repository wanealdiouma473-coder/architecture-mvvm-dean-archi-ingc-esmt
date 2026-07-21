// Importation des pages de l'application pour les lier aux routes
import 'package:app_mvvm_ingc_esmt/views/page_accueil.dart';
import 'package:app_mvvm_ingc_esmt/views/page_compteur.dart';
import 'package:app_mvvm_ingc_esmt/views/page_profil.dart';
// Importation du package Flutter Material pour utiliser MaterialPageRoute
import 'package:flutter/material.dart';

// Classe abstraite contenant la configuration des routes de navigation
abstract class Routeur {
  // Constante définissant la route initiale (page d'accueil)
  static const String routeInitial = '/page-accueil';
  // Map statique associant chaque route à son widget correspondant
  static final Map<String, WidgetBuilder> routes = {
    // Route "/page-accueil" associée à la PageAccueil
    routeInitial:(context) =>  PageAccueil(),
    // Route "/page-profil" associée à la PageProfil
    '/page-profil':(context) => PageProfil(),
    // Route "/page-compteur" associée à la PageCompteur
    '/page-compteur':(context) => PageCompteur(),
  };
}