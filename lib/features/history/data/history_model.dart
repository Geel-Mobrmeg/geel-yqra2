enum HistoryType {
  viewed,
  listened,
  watched,
  reviewed,
}

class HistoryItem {
  final String id;
  final String userId;
  final String bookId;
  final String bookTitle;
  final String bookCoverUrl;
  final HistoryType type;
  final DateTime timestamp;
  final int? progressSeconds; // For audio/video progress

  HistoryItem({
    required this.id,
    required this.userId,
    required this.bookId,
    required this.bookTitle,
    required this.bookCoverUrl,
    required this.type,
    required this.timestamp,
    this.progressSeconds,
  });

  // From JSON
  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'] as String,
      userId: json['userId'] as String,
      bookId: json['bookId'] as String,
      bookTitle: json['bookTitle'] as String,
      bookCoverUrl: json['bookCoverUrl'] as String,
      type: HistoryType.values.firstWhere(
        (e) => e.toString() == 'HistoryType.${json['type']}',
        orElse: () => HistoryType.viewed,
      ),
      timestamp: DateTime.parse(json['timestamp'] as String),
      progressSeconds: json['progressSeconds'] as int?,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'bookId': bookId,
      'bookTitle': bookTitle,
      'bookCoverUrl': bookCoverUrl,
      'type': type.toString().split('.').last,
      'timestamp': timestamp.toIso8601String(),
      'progressSeconds': progressSeconds,
    };
  }

  // CopyWith method
  HistoryItem copyWith({
    String? id,
    String? userId,
    String? bookId,
    String? bookTitle,
    String? bookCoverUrl,
    HistoryType? type,
    DateTime? timestamp,
    int? progressSeconds,
  }) {
    return HistoryItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bookId: bookId ?? this.bookId,
      bookTitle: bookTitle ?? this.bookTitle,
      bookCoverUrl: bookCoverUrl ?? this.bookCoverUrl,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      progressSeconds: progressSeconds ?? this.progressSeconds,
    );
  }
}
