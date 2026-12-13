class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    this.category = '',
    required this.ingredients,
    required this.instructions,
    this.description = '',
    this.porsi = 1,
    this.waktu = '30 Menit',
    this.gambar = '',
  });

  final String id;
  final String name;
  final String category;
  final String ingredients;
  final String instructions;
  final String description;
  final int porsi;
  final String waktu;
  final String gambar;

  List<String> get bahanList => ingredients
      .split('\n')
      .map((item) => item.trim())
      .where((item) => item.isNotEmpty)
      .toList();

  List<String> get langkahList => instructions
      .split('\n')
      .map((item) => item.trim())
      .where((item) => item.isNotEmpty)
      .toList();

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'category': category,
        'ingredients': ingredients,
        'instructions': instructions,
        'description': description,
        'porsi': porsi,
        'waktu': waktu,
        'gambar': gambar,
      };

  factory Recipe.fromMap(Map<String, dynamic> map) => Recipe(
        id: map['id'] as String,
        name: map['name'] as String,
        category: (map['category'] as String?) ?? '',
        ingredients: map['ingredients'] as String,
        instructions: map['instructions'] as String,
        description: (map['description'] as String?) ?? '',
        porsi: (map['porsi'] as num?)?.toInt() ?? 1,
        waktu: (map['waktu'] as String?) ?? '30 Menit',
        gambar: (map['gambar'] as String?) ?? '',
      );

  Recipe copyWith({
    String? name,
    String? category,
    String? ingredients,
    String? instructions,
    String? description,
    int? porsi,
    String? waktu,
    String? gambar,
  }) =>
      Recipe(
        id: id,
        name: name ?? this.name,
        category: category ?? this.category,
        ingredients: ingredients ?? this.ingredients,
        instructions: instructions ?? this.instructions,
        description: description ?? this.description,
        porsi: porsi ?? this.porsi,
        waktu: waktu ?? this.waktu,
        gambar: gambar ?? this.gambar,
      );
}
