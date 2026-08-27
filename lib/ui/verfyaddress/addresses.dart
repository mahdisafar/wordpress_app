import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/reloadpage.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/payment_option/payment_option.dart';
import 'package:wordpress_app/ui/verfyaddress/verfy_page.dart';
import 'package:wordpress_app/utils/custom_appbar.dart';
import 'package:wordpress_app/utils/customboxaddress.dart';
import 'package:wordpress_app/utils/custombuttom.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../providers/shopprovider.dart';

class Addresses extends StatefulWidget {
  final bool gotopaying;
  const Addresses({super.key, required this.gotopaying});

  @override
  State<Addresses> createState() => _AddressesState();
}

class _AddressesState extends State<Addresses> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Shopprovider>().getaddresse();
    });
  }

  void _handleRemove(CustomerDetailsModel item) {
    context.read<Shopprovider>().removeAddresses(item);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("آدرس با موفقیت حذف شد",
            style: TextStyle(fontFamily: "IranYekan")),
        duration: Duration(seconds: 2),
      ),
    );
  }

  bool isAddressSelected = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: BuildCustomAppBar(
            appBarTitle: (widget.gotopaying)
                ? "یکی از آدرس ها را انتخاب کنید"
                : "آدرس‌ها"),
        backgroundColor: Constants.solidGlassColor,
        elevation: 0.0,
      ),
      backgroundColor: Constants.solidGlassColor,
      floatingActionButton: _buildFab(),
      body: Consumer<Shopprovider>(
        builder: (context, shop, child) {
          final state = shop.state;
          bool isLoading = shop.isLoading(LoadingKeys.updateCustomerDetails);
          isAddressSelected = shop.defaultAddresse?.shipping?.address1 != null;
          return state == HomeState.error
              ? Reloadpage(
                  loading: isLoading,
                  onTap: () {
                    shop.getaddresse();
                  },
                )
              : RefreshIndicator(
                  onRefresh: () => shop.getaddresse(),
                  child: CustomScrollView(
                    slivers: [
                      _buildContent(shop),
                      if (widget.gotopaying)
                        SliverPadding(
                          sliver: SliverToBoxAdapter(
                            child: BuildCustomButton(
                                title: "به سمت پرداخت",
                                onPressed: () {
                                  if (isAddressSelected) {
                                    AppRouting.goTo(context, PaymentOption());
                                  } else {
                                    CustomSnackBar.show(context,
                                        "باید یک آدرس انتخاب کنی!", false,
                                        isError: true);
                                  }
                                }),
                          ),
                          padding: EdgeInsetsGeometry.only(
                              right: context.width * 0.4,
                              left: context.width * 0.2),
                        )
                    ],
                  ),
                );
        },
      ),
    );
  }

  Widget _buildContent(Shopprovider shop) {
    final addresses = shop.addresse;
    final state = shop.state;
    final isLoading = shop.isLoading(LoadingKeys.updateCustomerDetails);

    // ۱. حالت بارگذاری
    if (isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // ۲. حالت لیست خالی
    if (addresses.isEmpty && state != HomeState.error) {
      return SliverFillRemaining(
        child: Center(
          child: Text(
            "شما آدرسی ثبت نکردید!",
            style: TextStyle(
                fontSize: 24,
                fontFamily: "Lalezar",
                color: Constants.blackColor),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 100, left: 10, right: 10, top: 10),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final item = addresses[index];

            bool isSelected =
                shop.defaultAddresse?.shipping?.address1 != null &&
                    shop.defaultAddresse?.shipping?.address1 ==
                        item.shipping?.address1;

            return Customboxaddress(
              addresseDetals: item,
              isdefault: isSelected,
              remove: () => _handleRemove(item),
            );
          },
          childCount: addresses.length,
        ),
      ),
    );
  }

  Widget _buildFab() {
    return SizedBox(
      height: 70,
      width: 70,
      child: FloatingActionButton(
        backgroundColor: Constants.primaryColor.withOpacity(0.9),
        onPressed: () {
          AppRouting.goTo(
            context,
            const VerfyPage(
              updateaddress: false,
              gotopaying: false,
              customerDetailsModel: null,
            ),
          );
        },
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
