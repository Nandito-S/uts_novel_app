class Novel {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String synopsis;
  final double rating;
  final int reviewCount;
  final String viewCount;
  final String genre;
  final List<String> tags;
  final bool isBookmarked;
  final bool isHistory;
  final int? rank;

  const Novel({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.synopsis,
    required this.rating,
    required this.reviewCount,
    required this.viewCount,
    required this.genre,
    required this.tags,
    this.isBookmarked = false,
    this.isHistory = false,
    this.rank,
  });

  Novel copyWith({
    String? id,
    String? title,
    String? author,
    String? coverUrl,
    String? synopsis,
    double? rating,
    int? reviewCount,
    String? viewCount,
    String? genre,
    List<String>? tags,
    bool? isBookmarked,
    bool? isHistory,
    int? rank,
  }) {
    return Novel(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      coverUrl: coverUrl ?? this.coverUrl,
      synopsis: synopsis ?? this.synopsis,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      viewCount: viewCount ?? this.viewCount,
      genre: genre ?? this.genre,
      tags: tags ?? this.tags,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isHistory: isHistory ?? this.isHistory,
      rank: rank ?? this.rank,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Novel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
