// Importation du modèle UserModel utilisé dans les signatures des méthodes
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

// Interface abstraite définissant le contrat pour tout repository d'utilisateurs
abstract class UserRepository {
  // Méthode pour récupérer la liste de tous les utilisateurs (retourne une Future)
  Future<List<UserModel>> fetchAllUsers();
  // Méthode pour récupérer un utilisateur spécifique par son identifiant
  Future<UserModel> fetchUser(int identifiant);
  // Méthode pour mettre à jour un utilisateur existant
  Future<void> updateUser(UserModel user);
  // Méthode pour créer un nouvel utilisateur
  Future<void> createUser(UserModel user);
  // Méthode pour supprimer un utilisateur par son identifiant
  Future<void> deleteUser(int identifiant);
}