import 'package:flutter/material.dart';
import 'package:wordpress_app/providers/shopprovider.dart';

import '../api/product_services.dart' show ProductServices, AppException;
import '../models/woocomerce/product.dart' show Product;

enum HomeState { loading, success, error, empty }

class Catalogprovider extends ChangeNotifier {
  ProductServices? productServices;
  Catalogprovider({required this.productServices});

  final Map<String, bool> _loadings = {
    LoadingKeys.search: false,
  };

  bool isLoading(String key) => _loadings[key] ?? false;

  bool __noInternet = false;

  // Getter برای خواندن متغیر در UI
  bool get noInternet => __noInternet;

  set _noInternet(bool value) {
    if (value == true) {
      __noInternet = false;
    } else {
      __noInternet = false;
    }
    notifyListeners();
  }

  void _setLoading(String key, bool value) {
    _loadings[key] = value;
    notifyListeners();
  }

  List<Product> _products = [];
  List<Product> get products => _products;
  HomeState _state = HomeState.loading;
  HomeState get state => _state;

  Future<void> getCatalog(
      {int? pageNumber,
      int? pageSize,
      String? searchKeyword,
      String? tagname,
      String? sortby,
      String? sortOrder = "desc"}) async {
    _products.clear();
    _noInternet = false;
    _setLoading(LoadingKeys.search, true);
    notifyListeners();
    try {
      _products = await productServices!.getCatalog(
          pageSize: pageSize,
          searchKeyword: searchKeyword,
          tagname: tagname,
          sortby: sortby,
          sortOrder: sortOrder);
      _state = HomeState.success;
      notifyListeners();
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      _state = HomeState.error;
      notifyListeners();
    } catch (e) {
      _state = HomeState.error;
    } finally {
      _setLoading(LoadingKeys.search, false);
      notifyListeners();
    }
  }
}
