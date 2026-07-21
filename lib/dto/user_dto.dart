// Classe UserDto (Data Transfer Object) pour transporter les données JSON de l'API
class UserDto {
  // Identifiant de l'utilisateur provenant de l'API
  final int id;
  // Nom complet de l'utilisateur provenant de l'API
  final String name;
  // Nom d'utilisateur provenant de l'API
  final String username;
  // Email de l'utilisateur provenant de l'API
  final String email;

  // Constructeur principal avec paramètres nommés et obligatoires
  UserDto({
    required this.id,  // Identifiant requis
    required this.name,  // Nom requis
    required this.username,  // Nom d'utilisateur requis
    required this.email  // Email requis
  });

  // Factory pour créer un UserDto à partir d'un Map JSON (désérialisation)
  factory UserDto.fromJson(Map<String, dynamic> json){
    return UserDto(
      // Extraction et conversion de la valeur 'id' en int
      id: json['id'] as int,
      // Extraction et conversion de la valeur 'name' en String
      name: json['name'] as String,
      // Extraction et conversion de la valeur 'username' en String
      username: json['username'] as String,
      // Extraction et conversion de la valeur 'email' en String
      email: json['email'] as String,
    );
  }

  // Méthode pour convertir un UserDto en Map JSON (sérialisation)
  Map<String, dynamic> toJson(UserDto userDto){
    return {
      'id': userDto.id,  // Identifiant dans le JSON
      'name': userDto.name,  // Nom dans le JSON
      'username': userDto.username,  // Nom d'utilisateur dans le JSON
      'email': userDto.email  // Email dans le JSON
    };
  }
}