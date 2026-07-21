// Classe représentant le modèle métier d'un utilisateur
class UserModel {
  // Attribut privé : identifiant unique (final car il ne change jamais)
  final int _identifiant;
  // Attribut privé : prénom et nom de l'utilisateur (modifiable)
  String _prenomNom;
  // Attribut privé : nom d'utilisateur (modifiable)
  String _nomUtilisateur;
  // Attribut privé : email de l'utilisateur (modifiable)
  String _emailUtilisateur;

  // Constructeur principal avec paramètres nommés et obligatoires
  UserModel({
    required int identifiant,  // Identifiant requis
    required String prenomNom,  // Prénom et nom requis
    required String nomUtilisateur,  // Nom d'utilisateur requis
    required String emailUtilisateur,  // Email requis
  }): 
    // Initialisation des attributs privés avec les valeurs passées en paramètre
    _identifiant = identifiant,
    _prenomNom = prenomNom,
    _nomUtilisateur = nomUtilisateur,
    _emailUtilisateur = emailUtilisateur{
      // Application des règles métier (validations) après l'initialisation
      _validationIdentifiant(_identifiant);
      _validationPrenomNom(_prenomNom);
      _validationNomUtilisateur(_nomUtilisateur);
      _validationEmailUtilisateur(_emailUtilisateur);
    }

    // Règle métier privée : validation de l'identifiant
    _validationIdentifiant(int identifiant){
      // Si l'identifiant est négatif, on lève une exception
      if (identifiant < 0) {
        throw Exception("Identifiant ne peut pas être inférieur à zéro");
      }
    }
    // Règle métier privée : validation du prénom et nom
    _validationPrenomNom(String prenomNom){
      // Si le prénom et nom sont vides (après suppression des espaces), on lève une exception
      if (prenomNom.trim().isEmpty) {
        throw Exception("Le prénom et nom ne doivent pas être vides");
      }
    }
    // Règle métier privée : validation du nom d'utilisateur
    _validationNomUtilisateur(String nomUtilisateur){
      // Si le nom d'utilisateur contient un espace, on lève une exception
      if (nomUtilisateur.trim().contains('')) {
        throw Exception("Le nom d'utilisateur ne doit pas contenir d'espace");
      }
    }
    // Règle métier privée : validation de l'email
    _validationEmailUtilisateur(String emailUtilisateur){
      // Si l'email ne contient pas le symbole @, on lève une exception
      if (!emailUtilisateur.trim().contains('@')) {
        throw Exception("L'email ne doit contenir l'@ ");
      }
    }
    // Getter public : retourne l'identifiant
    int get identifiant => _identifiant;
    // Getter public : retourne le prénom et nom
    String get prenomNom => _prenomNom;
    // Getter public : retourne le nom d'utilisateur
    String get nomUtilisateur =>_nomUtilisateur;
    // Getter public : retourne l'email
    String get emailUtilisateur =>_emailUtilisateur;

    // Méthode métier : changer le prénom et nom avec validation
    void changePrenomNom(String nouveauPrenomNom){
      // Validation du nouveau prénom et nom avant modification
      _validationPrenomNom(nouveauPrenomNom);
      // Affectation de la nouvelle valeur
      _prenomNom = nouveauPrenomNom;
    }

    // Méthode métier : changer le nom d'utilisateur avec validation
    void changerNomUtilisateur(String nouveauNomUtilisateur){
      // Validation du nouveau nom d'utilisateur avant modification
      _validationNomUtilisateur(nouveauNomUtilisateur);
      // Affectation de la nouvelle valeur
      _nomUtilisateur = nouveauNomUtilisateur;
    }

    // Méthode métier : changer l'email avec validation
    void changerEmailUtilisateur(String nouveauEmailUtilisateur){
      // Validation du nouveau nom d'utilisateur (attention : devrait valider l'email)
      _validationNomUtilisateur(nouveauEmailUtilisateur);
      // Affectation de la nouvelle valeur
      _emailUtilisateur = nouveauEmailUtilisateur;
    }
}