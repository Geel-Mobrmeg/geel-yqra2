class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  final String coverUrl;
  final String description;
  final String summaryText;
  final String? audioUrl;
  final String? videoUrl;
  final double rating;
  final int ratingCount;
  final bool isPremium;
  final DateTime? publishedDate;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.coverUrl,
    required this.description,
    required this.summaryText,
    this.audioUrl,
    this.videoUrl,
    this.rating = 0.0,
    this.ratingCount = 0,
    this.isPremium = false,
    this.publishedDate,
  });

  // From JSON
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      category: json['category'] as String,
      coverUrl: json['coverUrl'] as String,
      description: json['description'] as String,
      summaryText: json['summaryText'] as String,
      audioUrl: json['audioUrl'] as String?,
      videoUrl: json['videoUrl'] as String?,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['ratingCount'] as int? ?? 0,
      isPremium: json['isPremium'] as bool? ?? false,
      publishedDate: json['publishedDate'] != null
          ? DateTime.parse(json['publishedDate'] as String)
          : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'coverUrl': coverUrl,
      'description': description,
      'summaryText': summaryText,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'rating': rating,
      'ratingCount': ratingCount,
      'isPremium': isPremium,
      'publishedDate': publishedDate?.toIso8601String(),
    };
  }

  // CopyWith method for easy updates
  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? category,
    String? coverUrl,
    String? description,
    String? summaryText,
    String? audioUrl,
    String? videoUrl,
    double? rating,
    int? ratingCount,
    bool? isPremium,
    DateTime? publishedDate,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      coverUrl: coverUrl ?? this.coverUrl,
      description: description ?? this.description,
      summaryText: summaryText ?? this.summaryText,
      audioUrl: audioUrl ?? this.audioUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      rating: rating ?? this.rating,
      ratingCount: ratingCount ?? this.ratingCount,
      isPremium: isPremium ?? this.isPremium,
      publishedDate: publishedDate ?? this.publishedDate,
    );
  }
}
