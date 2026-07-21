// Importation du modèle UserModel pour le typage des retours
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
// Importation de l'interface UserRepository pour l'implémenter
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';

// Classe concrète qui implémente l'interface UserRepository pour Firestore (base de données Firebase)
class FirestoreUserRepository implements UserRepository{
  @override
  // Méthode pour créer un utilisateur dans Firestore (non implémentée)
  Future<void> createUser(UserModel user) {
    // Lance une erreur indiquant que la méthode n'est pas encore implémentée
    throw UnimplementedError();
  }

  @override
  // Méthode pour supprimer un utilisateur dans Firestore (non implémentée)
  Future<void> deleteUser(int identifiant) {
    // Lance une erreur indiquant que la méthode n'est pas encore implémentée
    throw UnimplementedError();
  }

  @override
  // Méthode pour récupérer tous les utilisateurs depuis Firestore (non implémentée)
  Future<List<UserModel>> fetchAllUsers()  async{
    // Récupération des données depuis Firestore (à implémenter)
    // Lance une erreur indiquant que la méthode n'est pas encore implémentée
    throw UnimplementedError();
  }

  @override
  // Méthode pour récupérer un utilisateur spécifique depuis Firestore (non implémentée)
  Future<UserModel> fetchUser(int identifiant) {
    // Lance une erreur indiquant que la méthode n'est pas encore implémentée
    throw UnimplementedError();
  }

  @override
  // Méthode pour mettre à jour un utilisateur dans Firestore (non implémentée)
  Future<void> updateUser(UserModel user) {
    // Lance une erreur indiquant que la méthode n'est pas encore implémentée
    throw UnimplementedError();
  }
}