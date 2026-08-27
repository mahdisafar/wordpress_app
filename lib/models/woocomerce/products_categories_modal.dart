import 'package:wordpress_app/models/woocomerce/product.dart';

class ProductCategory {
  int? categoryId;
  String? categoryName;

  ProductCategory({
    this.categoryId,
    this.categoryName,
  });
// NABEGHEHA.COM
  ProductCategory.fromJson(Map<String, dynamic> json) {
    categoryId = json['id'];
    categoryName = json['name'];
  }
}
