import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/providers/paymentprovider.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/ui/payment_webview/result_payment.dart';
import '../../models/woocomerce/cart_response_modal.dart';

class ZarinpalPayment extends StatefulWidget {
  final String authority;
  const ZarinpalPayment({super.key, required this.authority});

  @override
  State<ZarinpalPayment> createState() => _ZarinpalPaymentState();
}

class _ZarinpalPaymentState extends State<ZarinpalPayment> {
  bool _isVerifying = false;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<Paymentprovider>().resetState();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.authority.isEmpty || widget.authority == "0") {
      return Scaffold(
        backgroundColor: Constants.solidGlassColor,
        body: Center(
          child: Text(
            widget.authority,
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final String paymentUrl = ZarinpalInfo().zarinpalStartPay(widget.authority);

    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      body: Consumer<Paymentprovider>(
        builder: (context, pay, child) {
          return Stack(
            children: [
              // وب‌ویو همیشه در درخت ویجت‌ها باقی می‌ماند
              InAppWebView(
                initialUrlRequest: URLRequest(
                  url: WebUri(paymentUrl),
                ),
                onReceivedServerTrustAuthRequest:
                    (controller, challenge) async {
                  return ServerTrustAuthResponse(
                    action: ServerTrustAuthResponseAction.PROCEED,
                  );
                },
                onLoadStart: (controller, url) async {
                  if (url != null && !_isVerifying) {
                    String currentUrl = url.toString();
                    debugPrint("WebView is loading: $currentUrl");

                    if (currentUrl.contains(ZarinpalInfo.zarinpalCallback)) {
                      setState(() {
                        _isVerifying = true;
                      });

                      await controller.stopLoading();

                      if (!mounted) return;

                      Shopprovider shop = context.read<Shopprovider>();
                      List<CartItem> cartItem = shop.cartitems;

                      final shipping = shop.defaultAddresse?.shipping;
                      final billing = shop.defaultAddresse?.billing;

                      await pay.zarinpalVerify(
                        url,
                        cartItem,
                        shipping,
                        billing,
                      );

                      if (!mounted) return;

                      Navigator.of(context).pushAndRemoveUntil(
                        CupertinoPageRoute(
                          builder: (BuildContext context) {
                            return ResultPayment(refID: pay.refID);
                          },
                        ),
                        (route) => false,
                      );
                    }
                  }
                },
              ),

              // لایه لودینگ که بدون حذف وب‌ویو روی آن قرار می‌گیرد
              if (pay.isLoading || _isVerifying)
                Container(
                  color: Constants.solidGlassColor,
                  child: const Center(
                    child: ThreeDotWaiting(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
