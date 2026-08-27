import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/api/payment_services.dart';
import 'package:wordpress_app/models/zarinpal/zarinpal_request.dart';
import 'package:wordpress_app/models/zarinpal/zarinpal_response.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/ui/payment_option/build_payment_options.dart'
    show BuildPaymentOptions, BuildClickPaymentMethod;
import 'package:wordpress_app/ui/payment_webview/zarinpal_payment.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../constants/constanst.dart';
import '../../providers/paymentprovider.dart';

class PaymentOption extends StatefulWidget {
  const PaymentOption({super.key});

  @override
  State<PaymentOption> createState() => _PaymentOptionState();
}

class _PaymentOptionState extends State<PaymentOption> {
  ZarinpalResponse? zarRes;
  int amount = 0;
  String? authority;
  bool isloading = false;
  @override
  void initState() {
    super.initState();
    amount = context.read<Paymentprovider>().amount;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      zarRes = ZarinpalResponse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Container(
              decoration: BoxDecoration(
                  shape: BoxShape.circle, color: Constants.glasscolor),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Icon(
                  size: 30,
                  Icons.close,
                  color: Constants.blackColor,
                ),
              ),
            )),
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 30),
            child: Text(
              "روش پرداخت",
              style: TextStyle(
                  fontFamily: "Lalezar",
                  fontSize: 25,
                  color: Constants.blackColor),
            ),
          )
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          height: 80,
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: Constants.primaryColor.withOpacity(0.3),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Row(
                children: [
                  SizedBox(
                    height: 20.0,
                    child: Image.asset('assets/images/PriceUnit-green.png'),
                  ),
                  const SizedBox(width: 5.0),
                  Text(
                    amount.toString().farsiNumber2,
                    style: const TextStyle(
                      fontFamily: 'Lalezar',
                      color: Constants.primaryColor,
                      fontSize: 30.0,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
              Text(
                textDirection: TextDirection.rtl,
                'مبلغ نهایی  ',
                style: TextStyle(
                  fontFamily: 'Lalezar',
                  fontSize: 25.0,
                ),
              ),
            ],
          ),
        ),
      ),
      body: _formUI(),
    );
  }

  Widget _formUI() {
    return Consumer<Paymentprovider>(builder: (context, payment, child) {
      bool isloading = payment.isLoading;
      return Stack(
        children: [
          SingleChildScrollView(
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    // ONLINE PAYMENTS
                    const BuildPaymentOptions(
                      icon: Icons.payment,
                      paymentTitle: 'پرداخت آنلاین',
                      paymentDescription: 'از روش‌های زیر یکی را انتخاب کنید',
                    ),
                    // PAYMENTS METHODS
                    const SizedBox(height: 10.0),
                    // ZARINPAL
                    BuildClickPaymentMethod(
                      assetImageUrl: 'assets/images/zarin.png',
                      // در ویجت BuildClickPaymentMethod مربوط به زرین پال

                      onPressed: () async {
                        // ۱. کلمه await اینجا معجزه می‌کند.
                        // برنامه دقیقاً در همین خط متوقف می‌شود تا زمانی که کار zarinpalClick تمام شود
                        // (در طول این مدت، پرووایدر شما isLoading را true کرده و ThreeDotWaiting نشان داده می‌شود)
                        await context.read<Paymentprovider>().zarinpalClick();

                        // ۲. بعد از اینکه جواب زرین‌پال آمد، چک می‌کنیم که کاربر هنوز تو این صفحه هست یا نه
                        if (!mounted) return;

                        // ۳. حالا اتوریتی جدید را از پرووایدر می‌گیریم
                        final currentAuthority =
                            context.read<Paymentprovider>().authority;
                        print("currentAuthority : $currentAuthority");
                        // ۴. چک می‌کنیم که اتوریتی با موفقیت دریافت شده باشد (خالی نباشد)
                        if (currentAuthority.isNotEmpty) {
                          // ۵. حالا که مطمئنیم دستمان پر است، صفحه WebView را باز می‌کنیم
                          Navigator.push(context, MaterialPageRoute(
                              builder: (BuildContext context) {
                            return ZarinpalPayment(
                              authority:
                                  currentAuthority, // ارسال اتوریتی واقعی و پر شده
                            );
                          }));
                        } else {
                          // ۶. اگر اتوریتی خالی بود (مثلا اینترنت قطع بود یا زرین پال ارور داد)
                          // اینجا به کاربر پیام می‌دهیم
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'خطا در ارتباط با زرین‌پال. لطفاً دوباره تلاش کنید.'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },

                      paymentTitle: 'زرین پال',
                      paymentDescription: 'پرداخت آنلاین با درگــاه زرین پال',
                    ),
                    const SizedBox(height: 15.0),
                    // NEXTPAY
                    BuildClickPaymentMethod(
                      assetImageUrl: 'assets/images/nexpay.png',
                      onPressed: () {},
                      paymentTitle: 'نکست پی',
                      paymentDescription: 'پرداخت آنلاین با درگاه نکست پی',
                    ),
                    const SizedBox(height: 40.0),
                    // OFFLINE PAYMENTS
                    const BuildPaymentOptions(
                      icon: Icons.payments,
                      paymentTitle: 'پرداخت آفلاین',
                      paymentDescription: 'از روش‌های زیر یکی را انتخاب کنید',
                    ),
                    const SizedBox(height: 10.0),
                    // CASH ON DELEVERY
                    BuildClickPaymentMethod(
                      assetImageUrl: 'assets/images/cod.png',
                      onPressed: () {
                        // Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(CupertinoPageRoute(
                        //   builder: (context) {
                        //     return const ZarinpalSuccess(
                        //       refID: 555555555,
                        //     );
                        //   },
                        // ), (route) => false);
                      },
                      paymentTitle: 'پرداخت در محل',
                      paymentDescription: 'پرداخت درب منزل با دستگاه کارت خوان',
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isloading == true) ThreeDotWaiting()
        ],
      );
    });
  }
}
