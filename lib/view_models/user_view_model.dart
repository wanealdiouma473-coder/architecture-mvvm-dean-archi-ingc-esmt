// Sans utilisation du package Provider (gestion d'état manuelle)

// Importation du modèle UserModel pour le typage des données
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
// Importation de l'interface UserRepository pour la récupération des données
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';

// Classe ViewModel qui fait le pont entre la vue et le repository (pattern MVVM)
class UserViewModel {
  // Référence au repository (polymorphisme : peut être API ou Firestore)
  final UserRepository Repository;

  // Constructeur qui reçoit le repository par injection de dépendance
  UserViewModel(this.Repository);

  // Liste des utilisateurs chargés (variable d'état qui gère l'affichage)
  List<UserModel> utilisateur =[];

  // Message d'erreur éventuel (null si pas d'erreur)
  String? erreur;
  // Booléen indiquant si un chargement est en cours
  bool isloading = false;

  // Méthode asynchrone pour charger les utilisateurs depuis le repository
  Future<void> chargementUtilisateur() async{
    // Réinitialisation de l'erreur avant le chargement
    erreur = null;
    // Passage de l'état en chargement
    isloading = true;
    try {
      // Appel au repository pour récupérer tous les utilisateurs
      await Repository.fetchAllUsers();
    } catch (e) {
      // En cas d'erreur, stockage du message d'erreur
      erreur = e.toString();
      // Désactivation de l'état de chargement
      isloading = false;
    } finally{
      // Dans tous les cas (succès ou erreur), désactivation de l'état de chargement
      isloading = false;
    }
  }
}