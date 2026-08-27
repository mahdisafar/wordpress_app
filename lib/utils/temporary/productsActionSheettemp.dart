import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/shodow_text.dart';

import 'package:wordpress_app/utils/cartSteppe.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../constants/constanst.dart';
import '../../models/woocomerce/addtocart_request_modal.dart';
import '../../providers/shopprovider.dart';

class Productsactionsheettemp extends StatefulWidget {
  const Productsactionsheettemp({super.key});

  @override
  State<Productsactionsheettemp> createState() =>
      _ProductsactionsheettempState();
}

class _ProductsactionsheettempState extends State<Productsactionsheettemp> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.47,
      decoration: BoxDecoration(
        color: Constants.primaryColor
            .withValues(alpha: 0.5), // بک‌گراند شیشه‌ای که گفتی
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          // بخش ۱: توضیحات (اسکرول شونده)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, right: 10, left: 10),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: SizedBox(
                  height: context.height * 0.5,
                  width: context.width * 0.95,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "تازاکی بی رنگ",
                        style: TextStyle(
                          fontFamily: "Lalezar",
                          fontSize: 24,
                          color: Constants.blackColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                "500000".farsiNumber,
                                style: const TextStyle(
                                    color: Constants.blackColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    fontFamily: "IranYekan"),
                              ),
                              const SizedBox(width: 4),
                              Image.asset(
                                'assets/images/PriceUnit-green.png',
                                width: 22,
                                height: 22,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "4.5".farsiNumber,
                                style: TextStyle(
                                    color: Constants.blackColor,
                                    fontSize: 23,
                                    fontFamily: "Lalezar"),
                              ),
                              Icon(
                                Icons.star,
                                color: Constants.blackColor,
                              ),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                          height: context.height * 0.2,
                          child: SingleChildScrollView(child: ShadowText()))
                    ],
                  ),
                ),
              ),
            ),
          ),

          // بخش ۲: نوار خرید (ثابت در پایین)
          SizedBox(
            height: 80,
            width: context.width * 0.9,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  // دکمه سبز خرید
                  Consumer<Shopprovider>(builder: (context, shop, child) {
                    final currentQty = shop.getProductQuantity(1);
                    final bool loading = shop.isLoading(LoadingKeys.addcart);

                    return Expanded(
                      child: _buildbody(
                        context,
                        (newVal) => shop.addTocart(CartProducts(
                          productId: 1,
                          quantity: newVal,
                        )),
                        () => shop.addTocart(CartProducts(
                          productId: 1,
                          quantity: 1,
                        )),
                        loading,
                        currentQty,
                      ),
                    );
                  }),
                  const SizedBox(width: 40),
                  // نمایش قیمت
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildbody(BuildContext context, Function(int) onchanged,
    GestureTapCallback ontap, bool isloading, int currentQty) {
  // اگه اصلاً توی سبد نیست، دکمه خرید رو نشون بده
  if (currentQty == 0) {
    // اگر در حال لودینگ برای اولین بار بود، لودینگ دکمه رو نشون بده
    return isloading ? _buildload(context) : _buildboxadd(context, ontap);
  }

  // اگه توی سبد هست، فقط استپر رو نشون بده (خود استپر لودینگ داخلی داره)
  return Center(
    child: CartStepper(
      isLoading: isloading, // لودینگ رو دادیم به داخل استپر
      quantity: currentQty,
      onValueChange: onchanged,
    ),
  );
}
// اگه نبود، دکمه اضافه کردن رو نشون بده

Widget _buildboxadd(BuildContext context, GestureTapCallback ontap) {
  return InkWell(
    onTap: ontap,
    child: Container(
      height: 55,
      decoration: BoxDecoration(
        color: Constants.primaryColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Constants.primaryColor.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: const Center(
        child: Text(
          "اضافه به سبد خرید",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Lalezar',
            fontSize: 20,
          ),
        ),
      ),
    ),
  );
}

Widget _buildload(BuildContext context) {
  return Container(
    height: 55,
    // استفاده از width: double.infinity برای اینکه کل فضای اختصاص داده شده رو پر کنه
    width: double.infinity,
    decoration: BoxDecoration(
      // رنگ رو با opacity کم می‌کنیم تا حالت غیرفعال و شیک بگیره (رنگ دکمه می‌پره)
      color: Constants.primaryColor.withOpacity(0.7),
      borderRadius: BorderRadius.circular(15),
      // سایه رو حذف یا خیلی کم‌رنگ می‌کنیم که حالت تخت و فرو رفته القا بشه
    ),
    child: Center(
      child: LoadingAnimationWidget.staggeredDotsWave(
        // این مدل خیلی جمع‌وجورتره
        color: Colors.white.withOpacity(0.9), // نقطه‌ها هم یکم شیشه‌ای باشن
        size: 40, // سایز کلی رو کنترل کن
      ),
    ),
  );
}
