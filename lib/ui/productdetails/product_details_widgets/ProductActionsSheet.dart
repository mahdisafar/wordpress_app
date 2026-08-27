import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/models/woocomerce/addtocart_request_modal.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';
import 'package:wordpress_app/utils/cartSteppe.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../../constants/constanst.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../../../providers/shopprovider.dart';

class ProductActionsSheet extends StatefulWidget {
  final Product product;
  const ProductActionsSheet({super.key, required this.product});

  @override
  State<ProductActionsSheet> createState() => _ProductActionsSheetState();
}

class _ProductActionsSheetState extends State<ProductActionsSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.40,
      decoration: BoxDecoration(
        color: Constants.primaryColor.withValues(alpha: 0.5),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              physics: const BouncingScrollPhysics(),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "توضیحات محصول",
                      style: TextStyle(
                        fontFamily: "Lalezar",
                        fontSize: 24,
                        color: Constants.blackColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.",
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontFamily: "IranYekan",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Constants.blackColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 80,
            width: context.width * 0.9,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Consumer<Shopprovider>(builder: (context, shop, child) {
                    final currentQty =
                        shop.getProductQuantity(widget.product.id!);
                    final bool loading = shop.isLoading(LoadingKeys.addcart);
                    final bool hasNoInternet = shop.noInternet;

                    return Expanded(
                      child: _buildbody(
                        context: context,
                        currentQty: currentQty,
                        isLoading: loading, // متغیر لودینگ به درستی پاس داده شد
                        hasNoInternet:
                            hasNoInternet, // متغیر قطعی نت به درستی پاس داده شد
                        onTapAdd: () {
                          if (SessionManager().isLoggedIn) {
                            shop.addTocart(CartProducts(
                              productId: widget.product.id,
                              quantity: 1,
                            ));
                          } else {
                            CustomSnackBar.show(
                                context, "ابتدا وارد شوید", true,
                                isError: true);
                          }
                        },
                        onChangedQty: (newVal) => shop.addTocart(CartProducts(
                          productId: widget.product.id,
                          quantity: newVal,
                        )),
                        onTapReload: () => shop.addTocart(CartProducts(
                          // رفع باگ سینتکس تابع تو در تو
                          productId: widget.product.id,
                          quantity: 1,
                        )),
                      ),
                    );
                  }),
                  const SizedBox(width: 40),
                  Row(
                    children: [
                      Text(
                        widget.product.price!.farsiNumber,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            fontFamily: "IranYekan"),
                      ),
                      const SizedBox(width: 4),
                      Image.asset(
                        'assets/images/PriceUnit-green.png',
                        width: 18,
                        height: 18,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// توابع کمکی با پارامترهای نام‌گذاری شده (برای جلوگیری از جابجا شدن متغیرها)
Widget _buildbody({
  required BuildContext context,
  required int currentQty,
  required bool isLoading,
  required bool hasNoInternet,
  required VoidCallback onTapAdd,
  required Function(int) onChangedQty,
  required VoidCallback onTapReload,
}) {
  if (currentQty == 0) {
    if (isLoading) {
      return _buildload(context);
    } else {
      return _buildboxadd(
        context: context,
        onTap: onTapAdd,
        hasNoInternet: hasNoInternet,
        onTapReload: onTapReload,
      );
    }
  }

  return Center(
    child: CartStepper(
      isLoading: isLoading,
      quantity: currentQty,
      onValueChange: onChangedQty,
    ),
  );
}

Widget _buildboxadd({
  required BuildContext context,
  required VoidCallback onTap,
  required bool hasNoInternet,
  required VoidCallback onTapReload,
}) {
  return InkWell(
    onTap: hasNoInternet ? onTapReload : onTap,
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
      child: hasNoInternet
          ? Directionality(
              textDirection: TextDirection.rtl,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "بارگذاری مجدد",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Constants.blackColor,
                          fontFamily: "IranYekan",
                          fontSize: 15),
                    ),
                    const Icon(
                      Icons.refresh_rounded,
                      size: 20,
                      color: Constants.blackColor,
                    )
                  ],
                ),
              ),
            )
          : const Center(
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
    width: double.infinity,
    decoration: BoxDecoration(
      color: Constants.primaryColor.withOpacity(0.7),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Center(
      child: LoadingAnimationWidget.staggeredDotsWave(
        color: Colors.white.withOpacity(0.9),
        size: 40,
      ),
    ),
  );
}
