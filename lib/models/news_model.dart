class NewsModel {
  final String id;
  final String title;
  final String country;
  final String topic;
  final DateTime dateTime;
  final String displayTime;
  final String article;
  final List<String> tags;

  NewsModel({
    required this.id,
    required this.title,
    required this.country,
    required this.article,
    required this.dateTime,
    required this.displayTime,
    required this.topic,
    required this.tags,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      title: json['title'],
      country: json['country'],
      article: json['article'],
      dateTime: DateTime.parse(json['datetime']),
      displayTime: json['display_time'],
      topic: json['topic'],
      tags: List<String>.from(json['tags'] ?? []),
    );
  }
}
