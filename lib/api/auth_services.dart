import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:wordpress_app/api/product_services.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/secure_storage_db.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/models/woocomerce/loginmodal.dart';
import 'package:wordpress_app/models/woocomerce/registe_user_modal.dart';
import '../db/session_manager.dart';

class Auhtservices {
  Dio getCustomDio(String? url) {
    Dio dio = Dio();
    dio.options.baseUrl = (url != null) ? url : Woocomercinfo.baseURL;
    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);

    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        if (options.path.contains('jwt-auth/v1/token')) {
          debugPrint("====== [LOGIN REQUEST] - NO KEYS ADDED ======");
          return handler.next(options);
        }
        options.queryParameters.addAll({
          'consumer_key': Woocomercinfo.consumerkey,
          'consumer_secret': Woocomercinfo.consumersecret,
        });
        if (options.extra['requiresAuth'] == true) {
          Loginmodal? user = SessionManager().currentUser;
          if (user != null && user.token != null) {
            options.headers["Authorization"] = "Bearer ${user.token}";
          }
        } else {
          options.queryParameters.addAll({
            'consumer_key': Woocomercinfo.consumerkey,
            'consumer_secret': Woocomercinfo.consumersecret,
          });
        }
        debugPrint("====== [AUTH REQUEST] TO: ${options.uri} ======");
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        debugPrint("====== [AUTH DIO ERROR] ======");
        debugPrint("Type: ${e.type}");
        debugPrint("Message: ${e.message}");
        debugPrint("Response data: ${e.response?.data}");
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

  Future<Map<String, dynamic>> createCustomer(CustomerModal model) async {
    try {
      var response = await getCustomDio(null).post(
        Woocomercinfo.customerURL,
        data: model.tojson(),
        options: Options(headers: {
          "Content-Type": "application/json",
          "User-Agent": "PostmanRuntime/7.29.2",
          "Accept": "*/*",
        }),
      );

      if (response.statusCode == 201) {
        return {"success": true, "message": "خوش آمدید! ثبت نام موفق بود."};
      }
      return {"success": false, "message": "خطای ناشناخته در ثبت نام"};
    } on DioException catch (e) {
      if (_isNetworkError(e)) {
        return {
          "success": false,
          "message": "عدم اتصال به اینترنت. لطفا اتصال خود را بررسی کنید."
        };
      }

      if (e.response != null) {
        // ۱. بررسی می‌کنیم که آیا پاسخ سرور JSON (Map) است یا خیر
        if (e.response?.data is Map) {
          Map<String, dynamic> data = e.response!.data;
          String errorCode = data['code']?.toString() ?? "";

          if (errorCode == "registration-error-email-exists") {
            return {"success": false, "message": "این ایمیل قبلاً ثبت شده!"};
          } else if (errorCode == "registration-error-username-exists") {
            return {"success": false, "message": "نام کاربری تکراری است!"};
          } else {
            return {
              "success": false,
              "message": data['message']?.toString() ?? "خطای سرور رخ داد."
            };
          }
        } else {
          return {
            "success": false,
            "message":
                "پاسخ نامعتبر از سرور (کد خطا: ${e.response?.statusCode})"
          };
        }
      }

      return {"success": false, "message": "خطای نامشخص در ارتباط با سرور"};
    } catch (e) {
      return {"success": false, "message": "خطای غیرمنتظره رخ داد."};
    }
  }

  // ==========================================
  // متد ورود کاربر (لاگین)
  // ==========================================
  Future<Map<String, dynamic>> login(Loginmodal model) async {
    try {
      debugPrint("LOGIN DATA: ${model.useremail} / ${model.password}");
      var response = await getCustomDio(null).post(
        Woocomercinfo.tokenURL,
        data: model.toJson(),
        options:
            Options(contentType: "application/x-www-form-urlencoded", headers: {
          "Content-Type": "application/json",
          "User-Agent": "PostmanRuntime/7.29.2",
          "Accept": "*/*",
        }),
      );

      // کد 200 یعنی درخواست موفق
      if (response.statusCode == 200) {
        debugPrint("RAW LOGIN RESPONSE: ${response.data}");
        var loginResponse = Loginmodal.fromJson(response.data);
        await SecureStorageDb().saveLoginDetail(loginResponse);
        SessionManager().updateUserInfo(loginResponse);
        debugPrint("${SessionManager().currentUserId}");
        return {"success": true, "data": loginResponse};
      }

      return {"success": false, "message": "خطای ناشناخته در ورود"};
    } on DioException catch (e) {
      // بررسی قطعی اینترنت
      if (_isNetworkError(e)) {
        return {
          "success": false,
          "message": "عدم اتصال به اینترنت. لطفا اتصال خود را بررسی کنید."
        };
      }

      return {
        "success": false,
        "message":
            e.response?.data['message'] ?? "خطا در ورود: اطلاعات صحیح نیست."
      };
    }
  }

  Future<CustomerDetailsModel> getCustomerDetails() async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }

    try {
      var response = await getCustomDio(null).get(
        "${Woocomercinfo.customerURL}/$userID",
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (response.statusCode == 200) {
        return CustomerDetailsModel.fromJson(response.data);
      }
      throw AppException(message: "عملیات خرید ناموفق");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<CustomerDetailsModel> updateCustomerDetails(
      CustomerDetailsModel model) async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }

    try {
      var response = await getCustomDio(null).post(
        "${Woocomercinfo.customerURL}/$userID",
        data: model.toJson(),
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (response.statusCode == 200) {
        return CustomerDetailsModel.fromJson(response.data);
      }
      throw AppException(message: "عملیات خرید ناموفق");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<CustomerDetailsModel>> getCustomerAddresses() async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }
    try {
      var response = await getCustomDio(null).get(
        "${Woocomercinfo.addressesURL}/$userID", // اضافه شدن اسلش مهم است!
        options: Options(extra: {
          "requiresAuth": true
        }, headers: {
          "Content-Type": "application/json",
        }),
      );
      if (response.statusCode == 200) {
        // پلاگین در حالت GET مستقیماً یک آرایه برمی‌گرداند
        return (response.data as List)
            .map((p) => CustomerDetailsModel.fromJson(p))
            .toList();
      }

      throw AppException(message: "عملیات گرفتن آدرس ها ناموفق");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<List<CustomerDetailsModel>> updateCustomerAddresses(
      List<CustomerDetailsModel> addresses) async {
    int userID = SessionManager().currentUserId;

    if (userID == 0) {
      throw AppException(message: "ابتدا وارد حساب کاربری خود شوید");
    }
    List<Map<String, dynamic>> jsonList =
        addresses.map((address) => address.toJson()).toList();
    try {
      var response = await getCustomDio(null).post(
        "${Woocomercinfo.addressesURL}/$userID",
        data: jsonList,
        options: Options(headers: {
          "Content-Type": "application/json",
        }),
      );

      if (response.statusCode == 200) {
        if (response.data['success'] == true) {
          return (response.data['data'] as List)
              .map((p) => CustomerDetailsModel.fromJson(p))
              .toList();
        } else {
          throw AppException(
              message: "خطا از سمت سرور: ${response.data['message']}");
        }
      }

      throw AppException(message: "عملیات ذخیره آدرس ها ناموفق");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }
}
