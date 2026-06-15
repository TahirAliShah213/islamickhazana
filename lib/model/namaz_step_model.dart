class NamazStepModel {
  final String title;
  final String description;
  final String imagePath;

  NamazStepModel({
    required this.title,
    required this.description,
    required this.imagePath,
  });

  factory NamazStepModel.fromJson(Map<String, dynamic> json) {
    return NamazStepModel(
      title: json['title'],
      description: json['description'],
      imagePath: json['imagePath'],
    );
  }

}