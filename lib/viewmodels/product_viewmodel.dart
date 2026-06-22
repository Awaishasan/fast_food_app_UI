import 'package:flutter/foundation.dart' hide Category;
import '../models/category_model.dart';
import '../models/food_model.dart';
import '../services/product_service.dart';
import '../services/mock_data_service.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _productService = ProductService();
  
  List<FoodModel> _allProducts = [];
  List<Category> _categories = MockDataService.categories;
  List<String> _banners = MockDataService.bannerImages;
  
  String _selectedCategory = '';
  String _searchQuery = '';
  bool _isLoading = false;

  List<Category> get categories => _categories;
  List<String> get banners => _banners;
  bool get isLoading => _isLoading;
  
  String get selectedCategory => _selectedCategory;

  ProductViewModel() {
    _fetchProducts();
  }
  
  Future<void> _fetchProducts() async {
    _isLoading = true;
    notifyListeners();
    try {
      _allProducts = await _productService.getFoods();
      if (_allProducts.isEmpty) {
        _allProducts = MockDataService.products;
      }
    } catch (e) {
      _allProducts = MockDataService.products;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) {
      _selectedCategory = ''; // deselect if already selected
    } else {
      _selectedCategory = category;
    }
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  List<FoodModel> get products {
    List<FoodModel> filtered = _allProducts;
    
    if (_selectedCategory.isNotEmpty) {
      filtered = filtered.where((p) => p.category.toLowerCase() == _selectedCategory.toLowerCase()).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => 
        p.name.toLowerCase().contains(_searchQuery) ||
        p.category.toLowerCase().contains(_searchQuery)
      ).toList();
    }
    
    return filtered;
  }

  List<FoodModel> get popularProducts {
    return _allProducts.where((p) => p.isPopular).toList();
  }
  
  List<FoodModel> get recommendedProducts {
    return _allProducts.where((p) => !p.isPopular).toList();
  }
}
