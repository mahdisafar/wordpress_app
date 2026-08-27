import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/ui/card/cardwidgets/card_items.dart';
import 'package:wordpress_app/ui/card/cardwidgets/total_amoount.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../animations/shimmerLoading.dart';
import '../../models/woocomerce/cart_response_modal.dart';

class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final shop = context.read<Shopprovider>();
      // ✅ فقط در صورتی از سرور بگیرید که حافظه محلی سبد خرید خالی باشد
      if (shop.cartitems.isEmpty) {
        await shop.fetchCartItems();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Shopprovider>(
      builder: (context, shop, child) {
        final items = shop.cartitems;
        final isLoading = shop.isLoading(LoadingKeys.fetchcartItems);

        final double safeTotal =
            double.tryParse(shop.totalprice.toString()) ?? 0.0;
        final int total = safeTotal.toInt();

        return Scaffold(
          bottomSheet: items.isNotEmpty ? TotalAmoount(total: total) : null,
          backgroundColor: Constants.solidGlassColor,
          body: RefreshIndicator(
            color: Colors.white,
            backgroundColor: Constants.primaryColor,
            onRefresh: () => shop.fetchCartItems(),
            child: CustomScrollView(
              slivers: [
                _buildContent(shop, items, isLoading),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(
      Shopprovider shop, List<CartItem> items, bool isLoading) {
    // ۱. حالت بارگذاری (Shimmer)
    if (isLoading && items.isEmpty) {
      return SliverPadding(
        padding: const EdgeInsets.all(10),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ShimmerLoading.rect(
                height: context.height * 0.25,
                shapeBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            childCount: 3,
          ),
        ),
      );
    }

    // ۲. حالت سبد خرید خالی
    if (items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined,
                size: 100, color: Colors.grey.withOpacity(0.5)),
            const SizedBox(height: 20),
            Text(
              "سبد خرید شما خالی است!",
              style: TextStyle(
                fontSize: 22,
                fontFamily: "Lalezar",
                color: Constants.blackColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    // ۳. نمایش لیست سبد خرید
    return SliverPadding(
      padding: const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 120),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final item = items[index];
            return CartItems(
              cartItem: item,
              isLoading: item.productId != null
                  ? shop.isProductUpdating(item.productId!)
                  : false,
              remove: () {
                // shop.removeCartItem(item.productId);
              },
            );
          },
          childCount: items.length,
        ),
      ),
    );
  }
}
