import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/models/woocomerce/addtocart_request_modal.dart';
import 'package:wordpress_app/models/woocomerce/cart_response_modal.dart';
import 'package:wordpress_app/models/woocomerce/order_model.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';

import '../models/woocomerce/loginmodal.dart';
import '../models/woocomerce/products_categories_modal.dart'
    show ProductCategory;

class AppException implements Exception {
  final String message;
  final bool isNetworkError;

  AppException({required this.message, this.isNetworkError = false});

  @override
  String toString() => message;
}

class ProductServices {
  String authtoken = base64.encode(utf8
      .encode("${Woocomercinfo.consumerkey}:${Woocomercinfo.consumersecret}"));

  Dio getCustomDio() {
    Dio dio = Dio();
    dio.options.baseUrl = Woocomercinfo.baseURL;
    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);

    // دور زدن خطای SSL
    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // ۱. اگر مسیر لاگین است
        if (options.path.contains('jwt-auth/v1/token')) {
          print("====== [LOGIN REQUEST] ======");
          return handler.next(options);
        }

        // ۲. اگر درخواست نیاز به توکن JWT دارد (مثل سبد خرید)
        if (options.extra['requiresAuth'] == true) {
          Loginmodal? user = SessionManager().currentUser;
          if (user != null && user.token != null) {
            options.headers["Authorization"] = "Bearer ${user.token}";
            print("====== [AUTH REQUEST] Using Bearer Token ======");
          }
        } else {
          // ۳. برای بقیه درخواست‌ها (محصولات، دسته‌بندی‌ها و سفارشات نیتیو ووکامرس)
          options.queryParameters.addAll({
            'consumer_key': Woocomercinfo.consumerkey,
            'consumer_secret': Woocomercinfo.consumersecret,
          });
          print("====== [PUBLIC REQUEST] Using Consumer Keys ======");
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        print("====== [DIO ERROR] ======");
        print("Type: ${e.type}");
        print("Message: ${e.message}");
        print("Response: ${e.response}");
        print("Error object: ${e.error}");
        print("Error type: ${e.error?.runtimeType}");
        return handler.next(e);
      },
    ));

    return dio;
  }

  bool _isNetworkError(DioException err) {
    return err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.unknown;
  }

  Never _handleDioError(DioException e) {
    bool isNetwork = _isNetworkError(e);
    print("SERVER ERROR DATA: ${e.response?.data}");
    if (e.response != null && e.response?.statusCode == 500) {
      String responseString = e.response?.data.toString() ?? "";
      if (responseString.contains("wp_die") ||
          responseString.contains("database") ||
          responseString.contains("پایگاه‌داده")) {
        isNetwork = true;
      }
    }

    if (isNetwork) {
      throw AppException(
          message: "مشکل در اتصال به سرور یا دیتابیس. لطفا دوباره تلاش کنید.",
          isNetworkError: true);
    } else {
      throw AppException(
          message: "خطای سرور: ${e.response?.statusCode ?? 'نامشخص'}",
          isNetworkError: false);
    }
  }

  Future<List<Product>> getproducts() async {
    try {
      var response =
          await getCustomDio().get(Woocomercinfo.productsURL, queryParameters: {
        'per_page': "100",
      });

      if (response.statusCode == 200) {
        return (response.data as List).map((p) => Product.fromjson(p)).toList();
      }
      throw AppException(message: "داده‌ای دریافت نشد");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<ProductCategory>> getCategories() async {
    try {
      var response = await getCustomDio().get(
        Woocomercinfo.productsCategoryURL,
        queryParameters: {
          'per_page': 100,
          'hide_empty': true,
        },
      );

      if (response.statusCode == 200) {
        return (response.data as List)
            .map((p) => ProductCategory.fromJson(p))
            .where((cat) =>
                cat.categoryName != "Uncategorized" && cat.categoryId != 15)
            .toList();
      }
      throw AppException(message: "داده‌ای دریافت نشد");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<Product>> getCategoryID(String catID) async {
    try {
      var response = await getCustomDio().get(
        Woocomercinfo.productsURL,
        queryParameters: {
          'category': catID,
          'per_page': 20,
        },
      );

      if (response.statusCode == 200) {
        return (response.data as List).map((p) => Product.fromjson(p)).toList();
      }
      throw AppException(message: "داده‌ای دریافت نشد");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<CartResponseModal?> addtocart(AddtocartRequestModal model) async {
    int userID = SessionManager().currentUserId;
    print("DEBUG: Current User ID is: $userID");
    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }

    model.userId = userID.toString();
    try {
      var response = await getCustomDio().post(
        Woocomercinfo.addcartURL,
        data: model.toJson(),
        options: Options(
            extra: {"requiresAuth": true},
            headers: {"Content-Type": "application/json"}),
      );

      if (response.statusCode == 200) {
        return CartResponseModal.fromJson(response.data);
      }
      throw AppException(message: "عملیات سبد خرید ناموفق بود");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<CartResponseModal> getcartitems() async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }
    try {
      var response = await getCustomDio().get(
        Woocomercinfo.cartURL,
        options: Options(
          extra: {"requiresAuth": true},
          headers: {"Content-Type": "application/json"},
        ),
        queryParameters: {"user_id": userID},
      );
      if (response.statusCode == 200) {
        return CartResponseModal.fromJson(response.data);
      }
      throw AppException(message: "عملیات سبد خرید ناموفق بود");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<bool> clearcartitems() async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }
    try {
      var response = await getCustomDio().post(
        Woocomercinfo.clearcart,
        data: {"user_id": userID},
        options: Options(
          extra: {"requiresAuth": true},
          headers: {"Content-Type": "application/json"},
        ),
      );

      return response.statusCode == 200;
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<Product>> getCatalog(
      {int? pageNumber,
      int? pageSize,
      String? searchKeyword,
      String? tagname,
      String? sortby,
      String? sortOrder = "desc"}) async {
    try {
      Map<String, dynamic> queryParams = {
        if (searchKeyword != null) 'search': searchKeyword,
        if (pageNumber != null) 'page': pageNumber,
        if (pageSize != null) 'per_page': pageSize,
        if (tagname != null) 'tag': tagname,
        if (sortby != null) 'orderby': sortby,
        'order': sortOrder == "desc" ? "desc" : "asc",
      };

      var response = await getCustomDio()
          .get(Woocomercinfo.productsURL, queryParameters: queryParams);

      if (response.statusCode == 200) {
        return (response.data as List).map((p) => Product.fromjson(p)).toList();
      }
      throw AppException(message: "داده‌ای دریافت نشد");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  // ✅ متد ساخت سفارش: ارسال با Consumer Keys + ست کردن customer_id
  Future<OrderModel> createOrder(OrderModel model) async {
    int userID = SessionManager().currentUserId;
    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }

    // ست کردن آیدی کاربر روی مدل سفارش
    model.customerId = userID.toString();

    try {
      var response = await getCustomDio().post(
        Woocomercinfo.order,
        data: model.toJson(),
        options: Options(
          headers: {
            "Content-Type": "application/json",
          },
        ),
      );
      print("CREATE ORDER STATUS: ${response.statusCode}");
      print("CREATE ORDER RESPONSE: ${response.data}");
      if (response.statusCode == 201 || response.statusCode == 200) {
        return OrderModel.fromJson(response.data);
      }
      throw AppException(message: "عملیات سفارش خرید به سایت ناموفق بود");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<OrderModel>> getAllOrders() async {
    int userID = SessionManager().currentUserId;
    print("Fetching orders for user: $userID");
    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }
    try {
      var response = await getCustomDio().get(
        Woocomercinfo.order,
        queryParameters: {
          "customer": userID,
        },
      );

      print("Response received with status: ${response.statusCode}");
      print("Raw Data: ${response.data}");
      if (response.statusCode == 201 || response.statusCode == 200) {
        if (response.data is List) {
          return (response.data as List)
              .map((p) => OrderModel.fromJson(p))
              .toList();
        }
      }

      return [];
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }
}
