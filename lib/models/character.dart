class Character {
  final int id;
  final String name;
  final String status;
  final String imageUrl;

  Character({required this.id, required this.name, required this.status, required this.imageUrl});

  // json to model
  factory Character.fromJson(Map<String, dynamic> data) {
    return Character(
      id: data["id"],
      name: data["name"],
      status: data["status"],
      imageUrl: data["image"],
    );
  }
}