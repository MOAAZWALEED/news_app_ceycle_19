class ScourceModel {

  final String status;
  final List <Source> sources;

  ScourceModel({required this.status, required this.sources});


  factory ScourceModel.fromJson(Map<String, dynamic> json) {
    return ScourceModel(status: json["status"], sources:
    (json["sources"] as List)
        .map<Source>((e) => Source.fromJson(e))
        .toList(),
    );
  }
}

class Source {

  final String id;
  final String name;
  final String description;
  final String url;
  final String category;
  final String language;
  final String country;

  Source({
    required this.id,
    required this.name,
    required this.description,
    required this.url,
    required this.category,
    required this.language,
    required this.country,
  });



  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      url: json['url'],
      category: json['category'],
      language: json['language'],
      country: json['country'],
    );
  }
}

