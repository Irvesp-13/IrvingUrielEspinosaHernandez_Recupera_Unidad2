import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/plant.dart';

class PlantService {
  static Future<List<Plant>> loadPlants() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/plants.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      
      return jsonList
          .map((json) => Plant.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error loading plants data: $e');
    }
  }
}