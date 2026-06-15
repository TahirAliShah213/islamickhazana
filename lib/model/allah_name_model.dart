import 'dart:convert';

class AllahName {
  final String arabic;
  final String transliteration;
  final String meaning;
  final String benefit;

  AllahName({
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.benefit,
  });

  // Parse single JSON object
  factory AllahName.fromJson(Map<String, dynamic> json) {
    return AllahName(
      arabic: json['arabic'] ?? '',
      transliteration: json['transliteration'] ?? '',
      meaning: json['meaning'] ?? '',
      benefit: json['benefit'] ?? '',
    );
  }

  // Parse JSON list
  static List<AllahName> fromJsonList(String source) {
    final List data = json.decode(source) as List;
    return data.map((item) => AllahName.fromJson(item)).toList();
  }

  // Optional: convert to Map (if needed)
  Map<String, dynamic> toJson() {
    return {
      'arabic': arabic,
      'transliteration': transliteration,
      'meaning': meaning,
      'benefit': benefit,
    };
  }
}