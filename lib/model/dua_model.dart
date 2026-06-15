import 'dart:convert';

class DuaModel {
  final int id;
  final String arabic;
  final String meaning;
  final String reference;

  DuaModel({
    required this.id,
    required this.arabic,
    required this.meaning,
    required this.reference,
  });

  factory DuaModel.fromMap(Map<String, dynamic> map) {
    return DuaModel(
      id: map['id'],
      arabic: map['arabic'],
      meaning: map['meaning'],
      reference: map['reference'],
    );
  }

  static List<DuaModel> fromJsonList(String source) {
    final data = json.decode(source);
    return List<DuaModel>.from(
      data.map((item) => DuaModel.fromMap(item)),
    );
  }
}