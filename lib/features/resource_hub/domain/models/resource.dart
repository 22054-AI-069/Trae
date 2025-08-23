class Resource {
  final String id;
  final String title;
  final String description;
  final String url;
  final String imageUrl;
  final String category;
  final bool isFavorite;

  Resource({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
    required this.category,
    required this.isFavorite,
  });

  Resource copyWith({
    String? id,
    String? title,
    String? description,
    String? url,
    String? imageUrl,
    String? category,
    bool? isFavorite,
  }) {
    return Resource(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      url: url ?? this.url,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'url': url,
      'imageUrl': imageUrl,
      'category': category,
      'isFavorite': isFavorite,
    };
  }

  factory Resource.fromMap(Map<String, dynamic> map) {
    return Resource(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      url: map['url'] as String,
      imageUrl: map['imageUrl'] as String,
      category: map['category'] as String,
      isFavorite: map['isFavorite'] as bool,
    );
  }
}