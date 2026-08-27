import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:wordpress_app/api/product_services.dart';
import 'package:wordpress_app/api/payment_services.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/models/woocomerce/cart_response_modal.dart';
import 'package:wordpress_app/models/woocomerce/order_model.dart';
import 'package:wordpress_app/models/zarinpal/zarinpal_response.dart';
import '../models/woocomerce/customer_details_model.dart';
import 'shopprovider.dart';

class Paymentprovider extends ChangeNotifier {
  PaymentServices zarinpal;
  ProductServices productServices;

  Paymentprovider({required this.zarinpal, required this.productServices});

  HomeState _state = HomeState.loading;
  HomeState get state => _state;

  bool __noInternet = false;
  bool get noInternet => __noInternet;

  set _noInternet(bool value) {
    if (__noInternet == value) return;
    __noInternet = value;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _message = "";
  String get message => _message;

  int _amount = 0;

  // Getter (برای خواندن مقدار)
  int get amount => _amount;

  set amount(int? value) {
    if (value != null) {
      _amount = value;
    }
  }

  String? _refID;
  String? get refID => _refID;

  String _authority = "0";
  String get authority => _authority;
  bool ispaid = false;
  Future zarinpalClick() async {
    _isLoading = true;
    notifyListeners();

    try {
      print("Sending amount to Zarinpal: $amount"); // لاگ مبلغ
      ZarinpalResponse? zarRes = await zarinpal.getAuthority(amount.toString());

      print("Zarinpal Code: ${zarRes?.data?.code}"); // لاگ کد پاسخ
      print("Zarinpal Authority: ${zarRes?.data?.authority}"); // لاگ آتوریتی

      if (zarRes?.data?.code == 100) {
        _authority = zarRes!.data!.authority!;
      } else {
        _message = "ارور زرین‌پال با کد: ${zarRes?.data?.code}";
      }
    } catch (e) {
      print("Error getting Authority: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future zarinpalVerify(
    WebUri? url,
    List<CartItem> cartItem,
    Shipping? shipping,
    Billing? billing,
  ) async {
    if (url == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      // فقط اگر لینک مربوط به بازگشت از زرین‌پال بود عملیات رو انجام بده
      if (url.toString().contains(ZarinpalInfo.zarinpalCallback)) {
        final String authorityurl = url.queryParameters["Authority"].toString();
        final String status = url.queryParameters["Status"].toString();

        if (status == "OK") {
          ZarinpalResponse? zarRes =
              await zarinpal.getVerify(amount, authorityurl);

          if (zarRes?.data?.code == 100) {
            ispaid = true;
            _refID = zarRes!.data!.refId.toString();

            await productServices.createOrder(OrderModel(
              customerId: SessionManager().currentUserId.toString(),
              billing: billing,
              shipping: shipping,
              setPaid: true,
              paymentMethod: "زرین پال",
              paymentMethodTitle: "خرید آنلاین از زرین پال",
              status: "processing",
              transactionId: zarRes.data!.refId.toString(),
              lineItems: cartItem
                  .map((e) => LineItems(
                      productId: e.productId,
                      quantity: e.quantity,
                      variationId: e.variationId))
                  .toList(),
            ));
          } else {
            ispaid = false;
            _message = "ارور در فرآیند ثبت سفارش (کد: ${zarRes?.data?.code})";
          }
        } else {
          ispaid = false;
          _message = "پرداخت توسط کاربر لغو شد یا ناموفق بود";
        }
      }
    } on AppException catch (e) {
      _noInternet = e.isNetworkError;
      _state = HomeState.error;
      _message = e.message;
    } catch (e) {
      _state = HomeState.error;
      _message = "ارور در فرآیند ثبت سفارش: $e";
    } finally {
      // این قسمت الان حتماً و تحت هر شرایطی اجرا میشه
      _isLoading = false;
      notifyListeners();
    }
  }

  void resetState() {
    _isLoading = false;
    _message = "";
    _authority = "0";
    ispaid = false;
    notifyListeners();
  }
}
