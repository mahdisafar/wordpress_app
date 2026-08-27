import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/reloadpage.dart';
import 'package:wordpress_app/providers/catalogprovider.dart';
import 'package:wordpress_app/ui/home/homewidget/homeappbar.dart';
import 'package:wordpress_app/ui/home/homewidget/homepagesearch.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../animations/shimmerLoading.dart' show ShimmerLoading;
import '../../constants/constanst.dart';
import '../../providers/shopprovider.dart';
import '../../utils/customproduct_viewbox.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Catalogprovider>().getCatalog(pageSize: 100);
    });
  }

  bool selectorder = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      body: Consumer<Catalogprovider>(
        builder: (context, shop, child) {
          final products = shop.products;
          print(shop.products.length);
          final isLoading = shop.isLoading(LoadingKeys.search);

          return (shop.noInternet)
              ? Reloadpage(loading: isLoading)
              : Column(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 70, right: 10, left: 10),
                      child: Homepagesearch(),
                    ),
                    Expanded(
                      child: RefreshIndicator(
                        color: Colors.white,
                        backgroundColor: Constants.primaryColor,
                        onRefresh: () async {
                          shop.getCatalog(pageSize: 100);
                        },
                        child: CustomScrollView(
                          slivers: [
                            SliverToBoxAdapter(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 2),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    // color: Constants.glasscolor.withValues(alpha: 0.7)),
                                  ),
                                  height: context.height * 0.08,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(width: 15),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 10),
                                        child: GestureDetector(
                                          onTap: () {},
                                          child: Row(
                                            children: [
                                              Icon(Icons.filter),
                                              SizedBox(width: 10),
                                              "فیلتر".toText(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w700),
                                            ],
                                          ),
                                        ),
                                      ),
                                      InkResponse(
                                        onTap: () {
                                          if (selectorder) {
                                            selectorder = false;
                                            shop.getCatalog(pageSize: 100);
                                          } else {
                                            selectorder = true;
                                            shop.getCatalog(
                                                sortOrder: "asc",
                                                pageSize: 100);
                                          }
                                        },
                                        child: selectorder
                                            ? _build(
                                                Icons.vertical_align_bottom,
                                                "قدیمی ترین")
                                            : _build(Icons.vertical_align_top,
                                                "جدید ترین "),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 10),
                                            child: Row(
                                              children: [
                                                "کالا".toText(
                                                    fontSize: 20,
                                                    fontWeight:
                                                        FontWeight.w700),
                                                SizedBox(width: 10),
                                                Text(
                                                  "${products.length}"
                                                      .farsiNumber,
                                                  style: TextStyle(
                                                      fontSize: 20,
                                                      fontFamily: "IranYekan"),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 30),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SliverPadding(
                              padding: const EdgeInsets.all(10),
                              sliver: SliverGrid(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 7,
                                  crossAxisSpacing: 7,
                                  childAspectRatio: 0.50,
                                ),
                                delegate: SliverChildBuilderDelegate(
                                  (context, index) {
                                    if (isLoading) {
                                      return ShimmerLoading.rect(
                                        height: context.height * 0.40,
                                        width: context.width * 0.40,
                                        // تبدیل BorderRadius به ShapeBorder
                                        shapeBorder: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                      );
                                    }
                                    return CustomProductViewBox(
                                      height: context.height * 0.6,
                                      width: context.width * 0.6,
                                      borderRadius: BorderRadius.circular(10),
                                      product: products[index],
                                      isloading: isLoading,
                                    );
                                  },
                                  childCount: isLoading
                                      ? 2
                                      : products.length, // تعداد محصولات
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
        },
      ),
    );
  }
}

// این ویجت را در سطح فایل قرار داده بودید که فرمت آن نیز اصلاح شد
Widget _build(IconData? icon, String sort) {
  return Row(
    children: [
      Icon(icon),
      SizedBox(width: 10),
      sort.toText(
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    ],
  );
}
