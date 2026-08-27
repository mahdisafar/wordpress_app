import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shamsi_date/shamsi_date.dart';
import 'package:wordpress_app/animations/reloadpage.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/models/woocomerce/order_model.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/utils/custom_appbar.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../animations/shimmerLoading.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      context.read<Shopprovider>().getAllorder();
    });
  }

  String toStringFormatter(Jalali? d) {
    final f = d!.formatter;
    return '${d.minute} : ${d.hour}   - -   ${f.y}/${f.m}/${f.d}'.farsiNumber;
  }

  Widget buildTextIcon(
    Icon iconWidget,
    Text textWidget,
  ) {
    return Row(
      children: [
        iconWidget,
        const SizedBox(width: 5.0),
        textWidget,
      ],
    );
  }

  Widget orderStatus(
    String status,
  ) {
    Icon icon;
    Color color;

    if (status == 'pending' || status == 'processing' || status == 'on-hold') {
      icon = const Icon(Icons.timer, color: Color.fromARGB(255, 222, 156, 57));
      color = const Color.fromARGB(255, 196, 121, 8);
    } else if (status == 'completed') {
      icon = const Icon(Icons.check, color: Color.fromARGB(255, 73, 164, 74));
      color = const Color.fromARGB(255, 70, 121, 71);
    } else if (status == 'cancelled' ||
        status == 'refunded' ||
        status == 'failed') {
      icon = const Icon(Icons.clear, color: Color.fromARGB(255, 163, 63, 63));
      color = const Color.fromARGB(255, 141, 26, 26);
    } else {
      icon = const Icon(Icons.clear, color: Color.fromARGB(255, 163, 63, 63));
      color = const Color.fromARGB(255, 141, 26, 26);
    }

    return buildTextIcon(
      icon,
      status == 'pending'
          ? Text(
              'سفارش در انتظار بررسی',
              style: TextStyle(
                color: color,
                fontFamily: 'YekanBakh',
                fontSize: 16,
              ),
            )
          : status == 'processing'
              ? Text(
                  'سفارش در حال انجام',
                  style: TextStyle(
                    color: color,
                    fontFamily: 'YekanBakh',
                    fontSize: 16,
                  ),
                )
              : status == 'on-hold'
                  ? Text(
                      'سفارش در انتظار پرداخت',
                      style: TextStyle(
                        color: color,
                        fontFamily: 'YekanBakh',
                        fontSize: 16,
                      ),
                    )
                  : status == 'completed'
                      ? Text(
                          'سفارش تکمیل شده',
                          style: TextStyle(
                            color: color,
                            fontFamily: 'YekanBakh',
                            fontSize: 16,
                          ),
                        )
                      : status == 'cancelled'
                          ? Text(
                              'سفارش لغو شده',
                              style: TextStyle(
                                color: color,
                                fontFamily: 'YekanBakh',
                              ),
                            )
                          : Text(
                              'کنسل',
                              style: TextStyle(
                                color: color,
                                fontFamily: 'YekanBakh',
                                fontSize: 16,
                              ),
                            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: BuildCustomAppBar(appBarTitle: "سفارشات"),
        ),
      ),
      backgroundColor: Constants.solidGlassColor,
      body: Consumer<Shopprovider>(builder: (context, shop, child) {
        bool isLoading = shop.isLoading(LoadingKeys.getOrders);
        return RefreshIndicator(
            onRefresh: () async {
              shop.getAllorder();
            },
            child: (shop.state == HomeState.error)
                ? Reloadpage(
                    loading: isLoading,
                    onTap: () async {
                      shop.getAllorder();
                    },
                  )
                : _buildcontent(shop));
      }),
    );
  }

  Widget _buildcontent(Shopprovider shop) {
    List<OrderModel> orders = shop.allOrders;
    bool isLoading = shop.isLoading(LoadingKeys.getOrders);
    if (isLoading && shop.allOrders.isEmpty) {
      return CustomScrollView(
        slivers: [
          SliverPadding(
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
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
            padding: EdgeInsetsGeometry.all(5),
          )
        ],
      );
    }
    if (shop.state == HomeState.empty ||
        (shop.state == HomeState.success && shop.allOrders.isEmpty)) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt_long_outlined,
              size: 100, color: Colors.grey.withOpacity(0.5)),
          const SizedBox(height: 20),
          Center(
            child: Text(
              "سفارشات شما خالیست!",
              style: TextStyle(
                fontSize: 22,
                fontFamily: "Lalezar",
                color: Constants.blackColor.withOpacity(0.7),
              ),
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      slivers: [
        SliverPadding(
          sliver: SliverList.builder(
            itemBuilder: (context, i) {
              return _buildCustomOrder(orders[i]);
            },
            itemCount: orders.length,
          ),
          padding: EdgeInsetsGeometry.all(5),
        )
      ],
    );
  }

  Widget _buildCustomOrder(OrderModel order) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 15.0),
        elevation: 5,
        shadowColor: Colors.black.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 5.0),
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                const SizedBox(height: 10.0),

                // نمایش وضعیت سفارش
                orderStatus(order.status.toString()),

                const Divider(color: Colors.black12, thickness: 1),
                const SizedBox(height: 15.0),

                // ردیف شماره سفارش
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildTextIcon(
                      const Icon(Icons.info_outline_rounded, size: 20),
                      const Text(
                        'شماره سفارش : ',
                        style: TextStyle(
                          fontFamily: 'YekanBakh',
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                    Text(
                      order.orderId.toString(),
                      style: const TextStyle(
                        fontFamily: 'Lalezar',
                        fontSize: 18.0,
                        color: Constants.primaryColor,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 12.0),

                // ردیف تاریخ سفارش
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    buildTextIcon(
                      const Icon(Icons.timelapse, size: 20),
                      const Text(
                        'تاریـخ سفـارش : ',
                        style: TextStyle(
                          fontFamily: 'YekanBakh',
                          fontSize: 16.0,
                        ),
                      ),
                    ),
                    Text(
                      toStringFormatter(order.orderDate),
                      style: const TextStyle(
                        fontFamily: 'Lalezar',
                        fontSize: 16.0,
                        color: Constants.primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
