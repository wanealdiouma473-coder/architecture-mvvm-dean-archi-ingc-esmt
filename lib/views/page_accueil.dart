// Importation de AppState pour accéder à l'état global de l'application
import 'package:app_mvvm_ingc_esmt/app_state.dart';
// Importation du repository API pour récupérer les utilisateurs depuis une API
import 'package:app_mvvm_ingc_esmt/repositories/api_user_repository.dart';
// Importation du ViewModel pour gérer la logique d'affichage des utilisateurs
import 'package:app_mvvm_ingc_esmt/view_models/user_view_model.dart';
// Importation du package Flutter Material Design
import 'package:flutter/material.dart';

// Classe PageAccueil, widget avec état (StatefulWidget)
class PageAccueil extends StatefulWidget {
  // Constructeur const avec clé optionnelle
  const PageAccueil({super.key});

  // Création de l'état mutable associé à ce widget
  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

// Classe d'état privée de PageAccueil
class _PageAccueilState extends State<PageAccueil> {
  // Déclaration tardive du ViewModel (initialisé plus tard dans initState)
  late UserViewModel _uvm; 
  @override
  void initState() {
    // Appel obligatoire du initState parent
    super.initState();
  // Initialisation du ViewModel avec le repository API concret
  _uvm = UserViewModel(ApiUserRepository());
  }

  // Méthode privée pour récupérer les utilisateurs (ignore l'avertissement de variable non utilisée)
  // ignore: unused_element
  Future<void> _recuperUsers() async{
    // Appel de setState pour forcer la reconstruction du widget
    setState(() {
      // Bloc vide car le simple appel à setState suffit à redessiner la page
    });
    // Appel asynchrone au ViewModel pour charger les utilisateurs
    await _uvm.chargementUtilisateur();
    // Nouvel appel à setState après le chargement pour mettre à jour l'affichage
    setState(() {
      // Bloc vide, le setState suffit
    });
  }
  @override
  Widget build(BuildContext context) {
    // Retourne la structure de base de la page avec AppBar et body
    return Scaffold(
      // Barre d'application avec le titre "Accueil"
      appBar: AppBar(
        title: Text("Accueil"),
        // Liste des actions dans l'AppBar
        actions:[
          // Bouton pour activer le mode clair
          IconButton(
            onPressed: () {
              // Message dans la console
              print("passe en mode clair");
              // Modification de la variable themeChoisi avec le mode clair
              AppState().themeChoisi = ThemeMode.light;
              // Appel de update pour reconstruire toutes les pages abonnées
              AppState().update((){});
            },
            // Icône représentant le soleil (mode clair)
            icon: Icon(Icons.light_mode),
          ),
          // Bouton pour activer le mode sombre
          IconButton(
            onPressed: () {
              // Message dans la console
              print("passe en mode sombre");
              // Modification de la variable themeChoisi avec le mode sombre
              AppState().themeChoisi = ThemeMode.dark;
              // Appel de update pour reconstruire toutes les pages abonnées
              AppState().update((){});
            },
            // Icône représentant la lune (mode sombre)
            icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      // Corps centré de la page
      body: Center(child:_buildBody(context)),
    );
  }

  // Méthode privée qui construit le contenu du body selon l'état du ViewModel
  Widget _buildBody(BuildContext context){
    // 1. Si le chargement est en cours, on affiche un indicateur de progression
    if(_uvm.isloading){
      return CircularProgressIndicator();
    }

    // 2. Si une erreur s'est produite, on affiche le message d'erreur
    if(_uvm.erreur != null){
      return Text("une erreur est survenu: ${_uvm.erreur}",
        // Style avec la couleur d'erreur du thème
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      );
    }
    // 3. Si la liste des utilisateurs est vide, on affiche un message
    if(_uvm.utilisateur.isEmpty){
      return Text("aucun utilisateur trouver");
    }

    // 4. Si on arrive ici, la liste contient des utilisateurs, on affiche une ListView
    return ListView.separated(
      // Constructeur de chaque élément de la liste
      itemBuilder:(context,index){
        // Récupération de l'utilisateur à l'index courant
        final user = _uvm.utilisateur[index];
        // Retourne un ListTile contenant les informations de l'utilisateur
        return ListTile(
          // Titre : prénom et nom de l'utilisateur
          title: Text(user.prenomNom),
          // Sous-titre : email de l'utilisateur
          subtitle: Text(user.emailUtilisateur),
          // Avatar circulaire avec une image provenant d'un service en ligne
          leading: CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage("https://i.pravatar.cc/160?img=${user.identifiant}"),
          ),
        );
      },  
      // Séparateur entre les éléments : une fine ligne horizontale
      separatorBuilder: (context, index) => Divider(height:3), 
      // Nombre total d'éléments dans la liste
      itemCount: _uvm.utilisateur.length);
  }
}