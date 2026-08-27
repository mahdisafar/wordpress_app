import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/session_manager.dart';
import 'package:wordpress_app/ui/card/card_page.dart';
import 'package:wordpress_app/ui/catogery/catogery_page.dart';
import 'package:wordpress_app/ui/profile/profile_page.dart';
import 'package:wordpress_app/ui/search/search_page.dart';
import 'package:wordpress_app/ui/unauthorized/unauthorized_page.dart';

class HomepageNavigatorbar extends StatefulWidget {
  const HomepageNavigatorbar({super.key});

  @override
  State<HomepageNavigatorbar> createState() => _HomepageNavigatorbarState();
}

class _HomepageNavigatorbarState extends State<HomepageNavigatorbar> {
  // ایندکس فعلی برای هندل کردن رنگ (اختیاری)
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            // ۱. با تعیین ارتفاع ثابت، سایز کل نوار رو کوچک کردیم
            height: 65,
            decoration: BoxDecoration(
              color: Constants.glasscolor.withOpacity(0.6),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: Colors.grey.withOpacity(0.3),
                width: 0.5,
              ),
            ),
            child: BottomNavigationBar(
              // ۲. حذف لیبل‌های پیش‌فرض برای حذف فضاهای خالی
              showSelectedLabels: false,
              showUnselectedLabels: false,
              selectedFontSize: 0,
              unselectedFontSize: 0,
              iconSize: 20, // ۳. کوچک کردن سایز آیکون‌ها
              backgroundColor: Colors.transparent,
              elevation: 0,
              currentIndex: currentIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Constants.primaryColor,
              unselectedItemColor: Constants.primaryColor,
              onTap: (index) {
                setState(() => currentIndex = index);
                _navigateToPage(index);
              },
              items: [
                _buildNavItem(Icons.search, "جستجو"),
                _buildNavItem(Icons.shopping_cart_checkout_rounded, "سبد خرید"),
                _buildNavItem(Icons.supervised_user_circle, "پروفایل"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // متد کمکی برای ساختن آیتم‌ها جهت خلوت شدن کد
  BottomNavigationBarItem _buildNavItem(IconData icon, String title) {
    return BottomNavigationBarItem(
      icon: Column(
        mainAxisSize: MainAxisSize.min, // ۴. جمع کردن فضای ستون
        children: [
          Icon(icon, size: 20),
          const SizedBox(height: 2), // فاصله خیلی کم بین آیکون و متن
          Text(
            title,
            style: const TextStyle(
              fontFamily: "IranYekan",
              fontSize: 12, // ۵. کوچک کردن فونت لاله زار
              fontWeight: FontWeight.w900,
              color: Constants.blackColor,
            ),
          ),
        ],
      ),
      label: "", // جلوگیری از ارور Non-null label
    );
  }

  void _navigateToPage(int index) {
    Widget page;
    switch (index) {
      case 0:
        page = const SearchPage();
        break;
      case 1:
        print(SessionManager().isLoggedIn);
        if (SessionManager().isLoggedIn) {
          page = const CardPage();
        } else {
          page = const UnauthorizedPage();
        }
        break;
      case 2:
        print(SessionManager().isLoggedIn);
        if (SessionManager().isLoggedIn) {
          page = const ProfilePage();
        } else {
          page = const UnauthorizedPage();
        }
        break;
      default:
        page = const SearchPage();
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
