import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/models/woocomerce/products_categories_modal.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../../animations/shimmerLoading.dart' show ShimmerLoading;

class HomepageChocechip extends StatefulWidget {
  final List<ProductCategory> categoryProducts;

  bool isloading = true;
  HomepageChocechip(
      {super.key, this.isloading = true, required this.categoryProducts});

  @override
  State<HomepageChocechip> createState() => _HomepageChocechipState();
}

class _HomepageChocechipState extends State<HomepageChocechip> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Container(
                decoration: BoxDecoration(
                  color: Constants.boxColor,
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius:
                      BorderRadius.circular(20), // از ۱۵ به ۱۲ تغییر کرد
                ),
                // پدینگ داخلی رو از ۸ به ۶ کم کردم
                padding: const EdgeInsets.all(6),
                width: context.width,
                // ۱. ارتفاع رو از ۶۰ به ۵۴ رسوندم (۱۰٪ کاهش)
                height: 54,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount:
                      widget.isloading ? 6 : widget.categoryProducts.length,
                  itemBuilder: (context, index) {
                    bool isSelected = index == selectedIndex;
                    if (widget.isloading) {
                      return ShimmerLoading.rect(
                        width: 80, // یه عرض ثابت برای چیپس‌ها
                        height: 35, // ارتفاع متناسب با طراحی
                        shapeBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    }

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                        context.read<Shopprovider>().catID = widget
                            .categoryProducts[index].categoryId
                            .toString();
                        context.read<Shopprovider>().getproductsbycat();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isSelected
                              ? Constants.primaryColor
                              : Colors.transparent,
                        ),
                        child:
                            widget.categoryProducts[index].categoryName!.toText(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                    );
                  },
                  // فاصله بین آیتم‌ها رو هم کمی کمتر کردم
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 6),
                ),
              ),
            )));
  }
}
