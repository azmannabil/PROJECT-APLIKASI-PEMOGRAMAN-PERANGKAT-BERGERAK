class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.ingredients,
    required this.instructions,
    this.description = '',
  });

  final String id;
  final String name;
  final String category;
  final String ingredients;
  final String instructions;
  final String description;

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'category': category,
        'ingredients': ingredients,
        'instructions': instructions,
        'description': description,
      };

  factory Recipe.fromMap(Map<String, dynamic> map) => Recipe(
        id: map['id'] as String,
        name: map['name'] as String,
        category: map['category'] as String,
        ingredients: map['ingredients'] as String,
        instructions: map['instructions'] as String,
        description: (map['description'] as String?) ?? '',
      );

  Recipe copyWith({
    String? name,
    String? category,
    String? ingredients,
    String? instructions,
    String? description,
  }) =>
      Recipe(
        id: id,
        name: name ?? this.name,
        category: category ?? this.category,
        ingredients: ingredients ?? this.ingredients,
        instructions: instructions ?? this.instructions,
        description: description ?? this.description,
      );
}
