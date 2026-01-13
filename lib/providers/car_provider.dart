import 'package:flutter/foundation.dart';
import '../models/car_model.dart';
import '../data/mock_data.dart';

/// Car Provider
/// Manages car listing state and filtering using Provider pattern
/// Handles car data, search, and category filtering
class CarProvider with ChangeNotifier {
  List<CarModel> _allCars = [];
  List<CarModel> _filteredCars = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;

  /// Get all cars
  List<CarModel> get allCars => _allCars;

  /// Get filtered cars based on search and category
  List<CarModel> get filteredCars => _filteredCars;

  /// Get selected category
  String get selectedCategory => _selectedCategory;

  /// Get search query
  String get searchQuery => _searchQuery;

  /// Check if loading
  bool get isLoading => _isLoading;

  /// Get available categories
  List<String> get categories => MockCarData.getCategories();

  /// Initialize and load cars
  Future<void> loadCars() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));

      _allCars = MockCarData.getCars();
      _filteredCars = _allCars;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading cars: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Filter cars by category
  void filterByCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  /// Search cars by name or brand
  void searchCars(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  /// Apply all filters (category + search)
  void _applyFilters() {
    _filteredCars = _allCars;

    // Apply category filter
    if (_selectedCategory != 'All') {
      _filteredCars = _filteredCars
          .where((car) => car.category == _selectedCategory)
          .toList();
    }

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      _filteredCars = _filteredCars.where((car) {
        final nameLower = car.name.toLowerCase();
        final brandLower = car.brand.toLowerCase();
        final queryLower = _searchQuery.toLowerCase();
        return nameLower.contains(queryLower) ||
            brandLower.contains(queryLower);
      }).toList();
    }

    notifyListeners();
  }

  /// Get car by ID
  CarModel? getCarById(String id) {
    try {
      return _allCars.firstWhere((car) => car.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Clear all filters
  void clearFilters() {
    _selectedCategory = 'All';
    _searchQuery = '';
    _filteredCars = _allCars;
    notifyListeners();
  }

  /// Get available cars only
  List<CarModel> get availableCars {
    return _filteredCars.where((car) => car.isAvailable).toList();
  }
}
