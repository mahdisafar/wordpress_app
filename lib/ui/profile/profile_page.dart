import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/secure_storage_db.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/card/card_page.dart';
import 'package:wordpress_app/ui/home/homepage.dart';
import 'package:wordpress_app/ui/profile/orders_page.dart';
import 'package:wordpress_app/ui/profile/profileupdateview.dart';
import 'package:wordpress_app/utils/customdialog.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../providers/shopprovider.dart';
import '../verfyaddress/addresses.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final shop = context.read<Shopprovider>();
      await shop.fetchShippingDetal();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Shopprovider>(builder: (context, provider, child) {
      CustomerDetailsModel? user = provider.customerDetailsModel;
      bool isLoading = provider.isLoading(LoadingKeys.getCustomerDetails);

      if (isLoading) {
        return Scaffold(
            backgroundColor: Constants.solidGlassColor,
            body: ThreeDotWaiting());
      }
      if (user == null) {
        return Scaffold(
          body: Center(child: "اطلاعات کاربری یافت نشد".toText()),
        );
      }
      return Scaffold(
        backgroundColor: Constants.solidGlassColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.cancel_outlined,
                            size: 40, color: Colors.grey),
                      ),
                      "پروفایل".toText(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ],
                  ),
                ),

                // ۲. بخش اطلاعات کاربری و اعتبار
                Container(
                  width: context.width * 0.9,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25)),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: const Color(0xfff0f0f0),
                        child: user.avatarURL != null &&
                                user.avatarURL!.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(40),
                                child: Image.network(
                                  user.avatarURL!,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.person,
                                          size: 40), // اگر لینک عکس خراب بود
                                ),
                              )
                            : const Icon(Icons.person,
                                size: 40), // اگر کلاً عکسی نداشت
                      ),
                      const SizedBox(height: 10),
                      (user.billing?.phone ?? "شماره وارد نشده")
                          .toText(fontSize: 14, color: Colors.grey),
                      const Divider(height: 30, thickness: 0.5),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            "۰ تومان".farsiNumber.toText(
                                fontSize: 16, fontWeight: FontWeight.bold),
                            "اعتبار:"
                                .toText(fontSize: 16, color: Colors.black54),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ۳. لیست منوها
                Container(
                  width: context.width * 0.9,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25)),
                  child: Column(
                    children: [
                      _buildMenuItem(
                        Icons.assignment_outlined,
                        "سفارش‌های من",
                        () {
                          AppRouting.goTo(context, OrdersPage());
                        },
                      ),
                      _buildMenuItem(
                        Icons.shopping_basket_outlined,
                        "سبد خرید من",
                        () {
                          AppRouting.goTo(context, CardPage());
                        },
                      ),
                      _buildMenuItem(
                        Icons.person_outline,
                        "اطلاعات حساب من",
                        () {
                          AppRouting.goTo(context, Profileupdateview());
                        },
                      ),
                      _buildMenuItem(
                          Icons.favorite_border, "علاقه‌مندی‌های من", () {}),
                      _buildMenuItem(
                        Icons.map_outlined,
                        "آدرس‌های من",
                        () {
                          AppRouting.goTo(
                              context,
                              Addresses(
                                gotopaying: false,
                              ));
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ۴. دکمه خروج
                InkWell(
                  onTap: () {
                    Customdialog.showMessage(
                        context,
                        false,
                        "برای خروج از حساب اطمینان دارید؟",
                        "",
                        "بله",
                        true, () {
                      SecureStorageDb().logOut();
                      SessionManager().currentUser = null;
                      AppRouting.clearAndGo(context, Homepage());
                    });
                  },
                  child: Container(
                    width: context.width * 0.9,
                    height: 60,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 212, 60, 49),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.logout, color: Colors.black87),
                        const SizedBox(width: 10),
                        "خروج از حساب کاربری"
                            .toText(fontSize: 16, fontWeight: FontWeight.bold),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      );
    });
  }

  // متد کمکی برای ساخت ردیف‌های منو
  Widget _buildMenuItem(
    IconData icon,
    String title,
    void Function()? onTap,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      highlightColor: Constants.primaryColor,
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          leading: const Icon(Icons.chevron_left, color: Colors.black54),
          trailing: Icon(icon, color: Colors.black87),
          title: Text(
            title,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontFamily: "Lalezar",
              color: Colors.black87,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
