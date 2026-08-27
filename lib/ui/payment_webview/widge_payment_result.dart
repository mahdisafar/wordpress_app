import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wordpress_app/ui/home/homepage.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../constants/constanst.dart';
import '../../providers/shopprovider.dart';

class WidgePaymentResult extends StatelessWidget {
  final String image;
  final bool clearList;

  final String paymentResultText;
  final String paymentRefID;
  final Shopprovider shopProvider;

  const WidgePaymentResult({
    super.key,
    required this.shopProvider,
    required this.image,
    required this.paymentResultText,
    required this.paymentRefID,
    required this.clearList,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 100),
          Image.asset(
            image,
            width: 300,
            height: 300,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60.0),
            child: Text(
              paymentResultText,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Lalezar',
                fontSize: 30.0,
              ),
            ),
          ),
          const SizedBox(height: 25.0),
          Text(
            "کد پیگیری تراکنش : $paymentRefID".farsiNumber,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              fontFamily: 'YekanBakh',
              fontSize: 18.0,
            ),
          ),
          const SizedBox(height: 50.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Constants.primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25.0,
                    vertical: 12.0,
                  ),
                ),
                onPressed: () {
                  if (clearList) {
                    shopProvider.cleancardList();
                  }
                  Navigator.push(context,
                      CupertinoPageRoute(builder: (BuildContext context) {
                    return Homepage();
                  }));
                },
                child: const Text(
                  'بازگشت به صفحه اصلی',
                  style: TextStyle(
                    color: Constants.boxColor,
                    fontFamily: 'YekanBakh',
                    fontSize: 16.0,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
