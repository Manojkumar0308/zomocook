class CmsModel {
  final String pageName;
  final String heading;
  final String description;

  CmsModel({
    required this.pageName,
    required this.heading,
    required this.description,
  });

  factory CmsModel.fromJson(Map<String, dynamic> json) {
    return CmsModel(
      pageName: json['pagename'] ?? '',
      heading: json['heading'] ?? '',
      description: json['description'] ?? '',
    );
  }
}
