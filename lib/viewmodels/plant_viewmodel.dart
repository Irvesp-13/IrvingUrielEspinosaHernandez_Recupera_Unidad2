import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../services/plant_service.dart';

class PlantViewModel extends ChangeNotifier {
  List<Plant> _plants = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Plant> get plants => _plants;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;

  Future<void> loadPlants() async {
    _setLoading(true);
    _clearError();
    
    try {
      _plants = await PlantService.loadPlants();
      notifyListeners();
    } catch (e) {
      _setError('Error al cargar las plantas: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}