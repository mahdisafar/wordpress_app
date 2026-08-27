import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/productdetails/product_details.dart';
import 'package:wordpress_app/utils/cartSteppe.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../../animations/shimmerLoading.dart';
import '../../../constants/constanst.dart';
import '../../../models/woocomerce/addtocart_request_modal.dart';
import '../../../models/woocomerce/cart_response_modal.dart'; // اضافه شد
import '../../../providers/shopprovider.dart';

class CartItems extends StatefulWidget {
  // 👈 مهم: ورودی صفحه تغییر کرد به CartItem کامل
  final CartItem cartItem;
  final void Function() remove;
  final bool isLoading;
  const CartItems({
    super.key,
    required this.cartItem,
    required this.isLoading,
    required this.remove,
  });

  @override
  State<CartItems> createState() => _CartItemsState();
}

class _CartItemsState extends State<CartItems> {
  @override
  Widget build(BuildContext context) {
    final double finalHeight = context.height * 0.40;

    return InkResponse(
      onTap: () {
        List<Product> product = context.read<Shopprovider>().products;
        Product productitem =
            product.firstWhere((p) => p.id == widget.cartItem.productId);
        AppRouting.goTo(context, ProductDetails(product: productitem));
      },
      child: Container(
        height: context.height * 0.32,
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: Constants.boxColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200, width: 0.5)),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 160,
                    width: 110,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        // 👈 استفاده مستقیم از عکس داخل مدل CartItem
                        imageUrl: widget.cartItem.thumbnail ?? "",
                        fit: BoxFit.cover,
                        memCacheWidth: 250,
                        placeholder: (context, url) => ShimmerLoading.rect(
                          height: finalHeight,
                        ),
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.broken_image),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: CartStepper(
                      // 👈 استفاده مستقیم از تعداد
                      quantity: widget.cartItem.quantity ?? 1,
                      isLoading: widget.isLoading,
                      onValueChange: (newVal) {
                        if (newVal == 0) {
                          widget
                              .remove(); // به پدر خبر می‌دهد که انیمیشن حذف را شروع کند
                        }
                        context.read<Shopprovider>().addTocart(CartProducts(
                              productId: widget.cartItem.productId,
                              quantity: newVal,
                            ));
                      },
                    ),
                  )
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    // 👈 استفاده مستقیم از نام محصول داخل مدل CartItem
                    "${widget.cartItem.productName}".toText(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          // 👈 استفاده از قیمت داخل سبد خرید
                          "${widget.cartItem.productRegularPrice}".farsiNumber,
                          style: const TextStyle(
                              fontFamily: "IranYekan",
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(width: 5),
                        Image.asset('assets/images/PriceUnit-green.png',
                            width: 18, height: 18),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
