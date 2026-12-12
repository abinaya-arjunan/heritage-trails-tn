class Place {
  final String id;
  final String name;
  final String city;
  final String category;
  final String description;
  final String imagePath;

  const Place({
    required this.id,
    required this.name,
    required this.city,
    required this.category,
    required this.description,
    required this.imagePath,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as String,
      name: json['name'] as String,
      city: json['city'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      imagePath: json['imagePath'] as String,
    );
  }
}