class TrailerModel {
  final String key;
  final String site;
  final String type;

  TrailerModel({
    required this.key,
    required this.site,
    required this.type,
  });

  factory TrailerModel.fromJson(Map<String, dynamic> json) {
    return TrailerModel(
      key: json['key'] ?? '',
      site: json['site'] ?? '',
      type: json['type'] ?? '',
    );
  }
}