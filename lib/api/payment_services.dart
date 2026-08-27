import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:wordpress_app/api/product_services.dart';
import 'package:wordpress_app/constants/constanst.dart';

import 'package:wordpress_app/models/zarinpal/zarinpal_response.dart';

class PaymentServices {
  Dio getCustomDio() {
    Dio dio = Dio();

    dio.options.connectTimeout = const Duration(seconds: 30);
    dio.options.receiveTimeout = const Duration(seconds: 30);

    // این بخش برای دور زدن خطای SSL و گواهی‌های نامعتبر است
    (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print("====== [DIO REQUEST] TO: ${options.uri} ======");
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
        print("Error object: ${e.error}"); // ← این مهمه
        print("Error type: ${e.error?.runtimeType}"); // ← این هم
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

  // نکته مهم: استفاده از Never به جای void
  Never _handleDioError(DioException e) {
    // ۱. بررسی خطاهای فیزیکی شبکه (تایم‌اوت، قطع اتصال)
    bool isNetwork = _isNetworkError(e);

    // ۲. بررسی خطای ۵۰۰ دیتابیس وردپرس (حتی اگر اینترنت وصل باشد)
    // اگر دیتابیس وردپرس قطع باشد، پاسخ حاوی عبارت "wp_die" یا "خطا در برقراری ارتباط" است
    if (e.response != null && e.response?.statusCode == 500) {
      String responseString = e.response?.data.toString() ?? "";
      if (responseString.contains("wp_die") ||
          responseString.contains("database") ||
          responseString.contains("پایگاه‌داده")) {
        isNetwork =
            true; // این را به عنوان خطای شبکه تلقی می‌کنیم تا UI رفرش شود
      }
    }

    if (isNetwork) {
      throw AppException(
          message: "مشکل در اتصال به سرور یا دیتابیس. لطفا دوباره تلاش کنید.",
          isNetworkError: true);
    } else {
      // سایر خطاهای معمولی سرور (مثل ۴۰۴ یا ۴۰۱)
      throw AppException(
          message: "خطای سرور: ${e.response?.statusCode ?? 'نامشخص'}",
          isNetworkError: false);
    }
  }

  Future<ZarinpalResponse?> getAuthority(String amount) async {
    Map<String, dynamic> data = {
      "merchant_id": ZarinpalInfo.zarinpalMerchId,
      "amount": amount,
      "description": "پرداخت از طریق اپلیکیشن فلاتر",
      "callback_url": ZarinpalInfo.zarinpalCallback
    };
    try {
      var response = await getCustomDio()
          .post(ZarinpalInfo.zarinpalRequestURL, data: data);
      if (response.statusCode == 200) {
        return ZarinpalResponse.fromJson(response.data);
      }
      throw AppException(message: "مشکل در request زرین پال");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  Future<ZarinpalResponse?> getVerify(int amount, String authority) async {
    Map<String, dynamic> data = {
      "merchant_id": ZarinpalInfo.zarinpalMerchId,
      "amount": amount,
      "authority": authority,
    };
    try {
      var response =
          await getCustomDio().post(ZarinpalInfo.zarinpalVerifyURL, data: data);
      if (response.statusCode == 200) {
        return ZarinpalResponse.fromJson(response.data);
      }
      throw AppException(message: "مشکل در گرفتن وریفای زرین پال");
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }
}
