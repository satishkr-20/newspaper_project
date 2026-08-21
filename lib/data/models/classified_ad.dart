class ClassifiedAd {
  final String id;
  final String title;
  final String category;
  final String description;
  final String location;
  final String date;
  final String contact;
  final String imageUrl;
  final String price;
  final bool featured;

  const ClassifiedAd({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.location,
    required this.date,
    required this.contact,
    required this.imageUrl,
    required this.price,
    this.featured = false,
  });
}

class NewsArticle {
  final String title;
  final String category;
  final String imageUrl;
  final String time;
  final String summary;

  const NewsArticle({
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.time,
    required this.summary,
  });
}
