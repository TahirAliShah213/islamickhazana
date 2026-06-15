import 'package:flutter/services.dart';
import '../model/dua_model.dart';

class DuaService {
  static Future<List<DuaModel>> loadDuas() async {
    final String response =
    await rootBundle.loadString('assets/json/duas.json');

    return DuaModel.fromJsonList(response);
  }
}