import 'package:flutter/material.dart';

class AppRouting {
  // ۱. رفتن به صفحه جدید (حالت عادی - کاربر می‌تواند با دکمه بک برگردد)
  static void goTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // ۲. جایگزین کردن صفحه (برای صفحاتی مثل لاگین که نباید با دکمه بک به آن برگشت)
  static void replaceWith(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // ۳. پاک کردن کل تاریخچه صفحات و رفتن به صفحه جدید (برای خروج از حساب یا بعد از پرداخت موفق)
  static void clearAndGo(BuildContext context, Widget page) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => page),
      (Route<dynamic> route) => false, // false یعنی تمام صفحات قبلی بسته شوند
    );
  }

  // ۴. برگشتن به صفحه قبل (Back)
  static void back(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
}
