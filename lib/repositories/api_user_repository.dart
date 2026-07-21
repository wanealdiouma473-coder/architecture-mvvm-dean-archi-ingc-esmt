// Importation du package dart:convert pour la conversion JSON
import 'dart:convert';

// Importation du DTO (Data Transfer Object) pour la désérialisation JSON
import 'package:app_mvvm_ingc_esmt/dto/user_dto.dart';
// Importation du modèle métier UserModel
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
// Importation de l'interface UserRepository pour l'implémenter
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';
// Importation du package http pour effectuer des requêtes HTTP
import 'package:http/http.dart' as http;

// Classe concrète qui implémente UserRepository en utilisant une API REST
class ApiUserRepository implements UserRepository{
  // URL de base de l'API (statique et privée)
  static const String _baseUrl = "https://jsonplaceholde/typicode.com";

  @override
  // Méthode pour créer un utilisateur via l'API (non implémentée)
  Future<void> createUser(UserModel user) {
    throw UnimplementedError();
  }

  @override
  // Méthode pour supprimer un utilisateur via l'API (non implémentée)
  Future<void> deleteUser(int identifiant) {
    throw UnimplementedError();
  }

  @override
  // Méthode pour récupérer tous les utilisateurs depuis l'API
  Future<List<UserModel>> fetchAllUsers() async{
    // Liste vide qui sera remplie avec les utilisateurs récupérés
    List<UserModel> users = [];
    try {
      // Requête HTTP GET vers l'endpoint /users de l'API
      final response = await http.get(Uri.parse('$_baseUrl/users'));
      // Vérification du code de réponse HTTP (200 = succès)
      if (response.statusCode == 200) {
        // Affichage du corps de la réponse dans la console (debug)
        print(response.body);
        // Étape 1 : Décodage du JSON en une structure de données Dart (Map)
        final resultat = jsonDecode(response.body);
        // Étape 2 : Conversion du résultat en une liste de Maps
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(resultat);
        // Étape 3 : Transformation de chaque Map en objet UserModel via UserDto
        users = contenu.map((utilisateurEnCours){
          // Création d'un UserDto à partir du Map JSON
          UserDto dto = UserDto.fromJson(utilisateurEnCours);
          // Création d'un UserModel à partir du UserDto
          UserModel user = UserModel(
            identifiant: dto.id,  // ID du DTO vers le modèle
            prenomNom: dto.name,  // Nom du DTO vers le modèle
            nomUtilisateur: dto.username,  // Username du DTO vers le modèle
            emailUtilisateur: dto.email  // Email du DTO vers le modèle
          );
          // Retourne l'utilisateur converti
          return user;
        }).toList();  // Conversion de la liste en List<UserModel>

        // Retourne la liste des utilisateurs
        return users;
      }else{
        // Si le statut HTTP n'est pas 200, on lève une exception
        throw Exception("Erreur de chargement d'utilisateur");
      }
    } catch (e) {
      // Capture et affichage de l'erreur
      print("erreur de chargement");
      // Relance de l'exception (important pour le traitement par l'appelant)
      rethrow;
    }
  }

  @override
  // Méthode pour récupérer un utilisateur spécifique via l'API (non implémentée)
  Future<UserModel> fetchUser(int identifiant) {
    throw UnimplementedError();
  }

  @override
  // Méthode pour mettre à jour un utilisateur via l'API (non implémentée)
  Future<void> updateUser(UserModel user) {
    throw UnimplementedError();
  }
}