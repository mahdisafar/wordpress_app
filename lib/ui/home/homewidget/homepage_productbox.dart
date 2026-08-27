import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:wordpress_app/utils/extensions.dart';

import '../../../animations/shimmerLoading.dart';
import '../../../models/woocomerce/product.dart';
import '../../../utils/customproduct_viewbox.dart';

class productslist extends StatefulWidget {
  final BorderRadiusGeometry? borderRadius;
  final List<Product> products;

  bool isloading;
  productslist({
    super.key,
    this.borderRadius,
    this.isloading = true,
    required this.products,
  });

  @override
  State<productslist> createState() => _productslistState();
}

class _productslistState extends State<productslist> {
  @override
  Widget build(BuildContext context) {
    return // ۱. استفاده از SliverToBoxAdapter چون کل لیست افقی یک قطعه در اسکرول عمودی صفحه است
        Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 10),
      child: SizedBox(
        // ۲. حتماً ارتفاع ثابت بده تا فلاتر گیج نشه
        height: context.height * 0.40,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          scrollDirection: Axis.horizontal, // ۳. اسکرول افقی
          physics: const BouncingScrollPhysics(), // حس نرمی آیفونی

          // ۴. این پارامتر اسکرول رو به شدت روون می‌کنه
          cacheExtent: 1000,

          itemCount: widget.isloading && widget.products.isEmpty
              ? 4
              : widget.products.length,

          separatorBuilder: (context, index) => const SizedBox(width: 12),

          itemBuilder: (context, index) {
            if (widget.isloading && widget.products.isEmpty) {
              return ShimmerLoading.rect(
                height: context.height * 0.40,
                width: context.width * 0.45, // عرض باکس شیمر
                shapeBorder: RoundedRectangleBorder(
                  borderRadius:
                      widget.borderRadius ?? BorderRadius.circular(15),
                ),
              );
            }

            return CustomProductViewBox(
              // ۵. کلید برای جلوگیری از چشمک زدن
              key: ValueKey(widget.products[index].id),
              borderRadius: BorderRadius.circular(15),
              product: widget.products[index],
              isloading: widget.isloading,
            );
          },
        ),
      ),
    );
  }
}
