import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:wordpress_app/animations/reloadpage.dart';
import 'package:wordpress_app/db/session_manager.dart';

import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/ui/home/homewidget/adsbox.dart';
import 'package:wordpress_app/ui/home/homewidget/homeappbar.dart';
import 'package:wordpress_app/ui/home/homewidget/homepage_chocechip.dart';
import 'package:wordpress_app/ui/home/homewidget/homepage_navigatorbar.dart';
import 'package:wordpress_app/ui/home/homewidget/homepage_productbox.dart';

import 'package:wordpress_app/ui/home/homewidget/weekwriter.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';

import '../../constants/constanst.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await SessionManager().loadUserFromStorage();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Shopprovider>().initHome();
    });
  }

  bool canExit = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<Shopprovider>(builder: (context, shop, child) {
      return (shop.noInternet)
          ? Reloadpage(
              loading: (shop.isLoading(LoadingKeys.allProducts) ||
                  shop.isLoading(LoadingKeys.categories)),
              onTap: () {
                setState(() {
                  shop.initHome();
                });
              },
            )
          : Scaffold(
              backgroundColor: Constants.solidGlassColor,
              extendBody: true,
              bottomNavigationBar: HomepageNavigatorbar(),
              appBar: Homeappbar(),
              body: PopScope(
                canPop: false, // از خروج خودکار جلوگیری می‌کند
                onPopInvokedWithResult: (didPop, result) async {
                  if (didPop) {
                    return;
                  }
                  if (canExit) {
                    SystemNavigator.pop();
                  } else {
                    canExit = true;
                    CustomSnackBar.show(context,
                        'برای خروج، دوباره دکمه بازگشت را بزنید', false);
                    Future.delayed(const Duration(seconds: 2), () {
                      canExit = false;
                    });
                  }
                },
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsetsGeometry.all(10),
                      sliver: Adsbox(),
                    ),
                    SliverToBoxAdapter(
                      child: HomepageChocechip(
                        categoryProducts: shop.productCategory,
                        isloading: shop.isLoading(LoadingKeys.categories),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: productslist(
                        isloading: shop.isLoading(LoadingKeys.productsByCat),
                        products: shop.productsbycat,
                      ),
                    ),
                    SliverToBoxAdapter(child: Adsbox2()),
                    SliverToBoxAdapter(child: Weekwriter())
                  ],
                ),
              ));
    });
  }
}
