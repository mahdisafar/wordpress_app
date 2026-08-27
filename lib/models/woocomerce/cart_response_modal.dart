// --- توابع کمکی تبدیل داده بدون ارور ---
double _toDouble(dynamic val) {
  if (val == null) return 0.0;
  if (val is num) return val.toDouble();
  if (val is String) return double.tryParse(val) ?? 0.0;
  return 0.0;
}

int? _toInt(dynamic val) {
  if (val == null) return null;
  if (val is int) return val;
  if (val is num) return val.toInt();
  if (val is String) return int.tryParse(val);
  return null;
}

class CartResponseModal {
  bool? status;
  List<CartItem>? data;

  CartResponseModal({
    this.status,
    this.data,
  });

  CartResponseModal.fromJson(Map<String, dynamic> json) {
    status = json['status'] is bool ? json['status'] : true;

    // پشتیبانی همزمان از data و items
    var listData = json['data'] ?? json['items'];
    if (listData != null && listData is List) {
      data = <CartItem>[];
      for (var v in listData) {
        if (v is Map<String, dynamic>) {
          data!.add(CartItem.fromJson(v));
        }
      }
    }
  }
}

class CartItem {
  int? productId;
  String? productName;
  String? productRegularPrice;
  String? thumbnail;
  int? quantity;
  double? lineSubtotal;
  double? lineTotal;
  int? variationId;

  CartItem({
    this.productId,
    this.productName,
    this.productRegularPrice,
    this.thumbnail,
    this.quantity,
    this.lineSubtotal,
    this.lineTotal,
    this.variationId,
  });

  CartItem.fromJson(Map<String, dynamic> json) {
    productId = _toInt(json['product_id'] ?? json['productId'] ?? json['id']);
    productName = (json['product_name'] ?? json['name'] ?? '').toString();

    double rawPrice = _toDouble(json['price'] ?? json['product_regular_price']);
    productRegularPrice = json['product_regular_price']?.toString() ??
        json['price']?.toString() ??
        rawPrice.toString();

    thumbnail = (json['thumbnail'] ?? json['image'] ?? '').toString();
    quantity = _toInt(json['qty'] ?? json['quantity']) ?? 1;

    double sub = _toDouble(json['line_subtotal']);
    double tot = _toDouble(json['line_total']);

    // اگر سرور line_subtotal یا line_total نفرستاده بود، بر اساس قیمت محاسبه می‌شود
    if (sub == 0.0 && rawPrice > 0) {
      sub = rawPrice * (quantity ?? 1);
    }
    if (tot == 0.0) {
      tot = sub;
    }

    lineSubtotal = sub;
    lineTotal = tot;
    variationId = _toInt(json['variation_id']);
  }
}
