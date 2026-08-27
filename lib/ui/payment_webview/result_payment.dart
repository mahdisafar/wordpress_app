import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/ui/payment_webview/widge_payment_result.dart';

import '../../utils/custom_appbar.dart';

class ResultPayment extends StatefulWidget {
  final String? refID;
  const ResultPayment({super.key, required this.refID});

  @override
  State<ResultPayment> createState() => _ResultPaymentState();
}

class _ResultPaymentState extends State<ResultPayment> {
  late Shopprovider shopProvider;
  @override
  void initState() {
    super.initState();
    shopProvider = context.read<Shopprovider>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const BuildCustomAppBar(appBarTitle: 'نتیجه پرداخت'),
        backgroundColor: Constants.solidGlassColor,
        elevation: 0.0,
      ),
      body: widget.refID != null
          ? WidgePaymentResult(
              clearList: true,
              image: 'assets/images/successful_payment.png',
              paymentResultText: 'تراکنش موفقیت آمیز بود',
              paymentRefID: widget.refID.toString(),
              shopProvider: shopProvider,
            )
          : WidgePaymentResult(
              clearList: false,
              image: 'assets/images/unsuccessful_payment.png',
              paymentResultText: 'تراکنش موفقیت آمیز نبود',
              paymentRefID: 'با پشتیبانی تماس بگیرید',
              shopProvider: shopProvider,
            ),
    );
    ;
  }
}
