import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/ui/productdetails/product_details.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../../animations/shimmerLoading.dart';
import '../../../models/woocomerce/product.dart';

class CustomProductViewBox extends StatelessWidget {
  final BorderRadiusGeometry? borderRadius;
  final Product product;
  final bool isloading;
  final double? width;
  final double? height;

  const CustomProductViewBox({
    super.key,
    this.borderRadius,
    required this.product,
    this.isloading = false,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    // RepaintBoundary: جلوگیری از رندر مجدد کل صفحه هنگام تغییرات کوچک در این باکس
    return RepaintBoundary(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        // FadeTransition: ایجاد انیمیشن محو شدن نرم بین حالت لودینگ و محتوای اصلی
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: isloading ? _buildShimmer(context) : _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    // استفاده از مقادیر ورودی height و width یا مقادیر پیش‌فرض
    final double finalWidth = width ?? context.width * 0.40;
    final double finalHeight = height ?? context.height * 0.40;

    return Container(
      key: ValueKey('content_${product.id}'), // کلید یکتا برای AnimatedSwitcher
      height: finalHeight,
      width: finalWidth,
      decoration: BoxDecoration(
        border: Border.all(width: 0.5, color: Colors.grey[300]!),
        borderRadius: borderRadius ?? BorderRadius.circular(15),
        color: Constants.boxColor,
      ),
      child: InkWell(
        borderRadius:
            (borderRadius as BorderRadius?) ?? BorderRadius.circular(15),
        onTap: isloading
            ? null
            : () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                      builder: (context) => ProductDetails(product: product)),
                );
              },
        child: Stack(
          children: [
            // بخش تصویر محصول
            Positioned(
              top: 10,
              bottom: 120,
              left: 10,
              right: 10,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: product.images?.firstOrNull?.src ?? "",
                  fit: BoxFit.cover,
                  memCacheWidth: 250, // بهینه‌سازی مصرف رم
                  placeholder: (context, url) => ShimmerLoading.rect(
                    height: finalHeight,
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.broken_image),
                ),
              ),
            ),
            // بخش نام محصول
            Positioned(
              bottom: 85,
              left: 12,
              right: 12,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: product.name!.toText(
                    fontSize: 15, fontWeight: FontWeight.w900, maxLines: 1),
              ),
            ),
            // بخش قیمت
            Positioned(
              bottom: 20,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  Image.asset('assets/images/PriceUnit-green.png',
                      width: 20, height: 20),
                  const SizedBox(width: 4),
                  Text(
                    product.price?.farsiNumber ?? "۰",
                    style: const TextStyle(
                        fontFamily: "IranYekan",
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmer(BuildContext context) {
    return ShimmerLoading.rect(
      key: const ValueKey('loading'),
      height: height ?? context.height * 0.40,
      width: width ?? context.width * 0.40,
      shapeBorder: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(15),
      ),
    );
  }
}
