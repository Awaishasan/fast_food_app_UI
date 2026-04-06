import 'package:flutter/foundation.dart' hide Category;
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../services/mock_data_service.dart';

class ProductViewModel extends ChangeNotifier {
  List<Product> _allProducts = MockDataService.products;
  List<Category> _categories = MockDataService.categories;
  List<String> _banners = MockDataService.bannerImages;
  
  String _selectedCategoryId = '';
  String _searchQuery = '';

  List<Category> get categories => _categories;
  List<String> get banners => _banners;
  
  String get selectedCategoryId => _selectedCategoryId;
  
  void selectCategory(String id) {
    if (_selectedCategoryId == id) {
      _selectedCategoryId = ''; // deselect if already selected
    } else {
      _selectedCategoryId = id;
    }
    notifyListeners();
  }

  void search(String query) {
    _searchQuery = query.toLowerCase();
    notifyListeners();
  }

  List<Product> get products {
    List<Product> filtered = _allProducts;
    
    if (_selectedCategoryId.isNotEmpty) {
      filtered = filtered.where((p) => p.categoryId == _selectedCategoryId).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => 
        p.name.toLowerCase().contains(_searchQuery) ||
        p.description.toLowerCase().contains(_searchQuery)
      ).toList();
    }
    
    return filtered;
  }

  List<Product> get featuredProducts {
    return _allProducts.where((p) => p.isFeatured).toList();
  }

  List<Product> get popularProducts {
    return _allProducts.where((p) => p.isPopular).toList();
  }
}
