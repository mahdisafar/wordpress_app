import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/intl.dart';

class Woocomercinfo {
  static String domainName = dotenv.env['WOO_DOMAIN_NAME'] ?? '';

  // URL پایه ووکامرس
  static String baseURL = dotenv.env['WOO_BASE_URL'] ?? '';

  // کلیدهای API
  static String consumerkey = dotenv.env['WOO_CONSUMER_KEY'] ?? '';
  static String consumersecret = dotenv.env['WOO_CONSUMER_SECRET'] ?? '';

  static String tokenURL = dotenv.env['WOO_TOKEN_URL'] ?? '';

  static String addressesURL = dotenv.env['WOO_ADDRESSES_URL'] ?? '';

  // API Endpoints
  static String customerURL = 'customers';
  static String productsURL = 'products';
  static String addcartURL = 'addtocart';
  static String cartURL = "cart";
  static String clearcart = "clearcart";
  static String productsCategoryURL = 'products/categories';
  static String order = "orders";
}

class Constants {
  static final NumberFormat numberFormat = NumberFormat.decimalPattern('fa');

  static const Color primaryColor = Color(0xFF296E48);
  static const Color boxColor = Color(0xFFE9F1ED);
  static const Color blackColor = Colors.black54;
  static const Color purpleColor = Color(0xFF301984);
  static final Color backcolor = Colors.grey[200]!;
  static final Color glasscolor = Colors.white.withOpacity(0.15);
  static const Color solidGlassColor = Color(0xFFE0E0E0);
}

class ZarinpalInfo {
  static String zarinpalMerchId = dotenv.env['ZARINPAL_MERCHANT_ID'] ?? '';

  static String zarinpalRequestURL = dotenv.env['ZARINPAL_REQUEST_URL'] ?? '';

  static String zarinpalCallback = dotenv.env['ZARINPAL_CALLBACK_URL'] ?? '';

  String zarinpalStartPay(String authority) {
    String baseUrl = dotenv.env['ZARINPAL_START_PAY_URL'] ?? '';
    return "$baseUrl$authority";
  }

  static String zarinpalVerifyURL = dotenv.env['ZARINPAL_VERIFY_URL'] ?? '';
}
