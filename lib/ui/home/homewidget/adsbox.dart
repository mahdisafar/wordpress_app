import 'package:flutter/material.dart';
import 'package:wordpress_app/utils/extensions.dart';

class Adsbox extends StatefulWidget {
  const Adsbox({super.key});

  @override
  State<Adsbox> createState() => _AdsboxState();
}

class _AdsboxState extends State<Adsbox> {
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Center(
        child: SizedBox(
          // عرض باکس رو همان ۸۸ درصد عرض صفحه گذاشتم
          width: context.width * 0.88,
          // ارتفاع رو طبق کد خودت روی ۸ درصد قد صفحه تنظیم کردم
          height: context.height * 0.14,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
                15), // لبه‌ها رو کمی نرم‌تر کردم (۱۵) که متن‌های گوشه رو قطع نکنه
            child: Image.asset(
              "assets/images/electronic.png",
              // 👈 کلید حل مشکل اینجاست: fill باعث می‌شه تمام محتوای عکس بیاد داخل کادر
              fit: BoxFit.fill,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),
    );
  }
}

class Adsbox2 extends StatefulWidget {
  const Adsbox2({super.key});

  @override
  State<Adsbox2> createState() => _Adsbox2State();
}

class _Adsbox2State extends State<Adsbox2> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // باکس اول (۸ درصد بزرگ‌تر از سایز قبلی)
          SizedBox(
            width: context.width * 0.40,
            height: context.height * 0.237,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/images/zaban.png",
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),

          const SizedBox(
              width: 8), // فاصله رو کمی کمتر کردم تا باکس‌ها در عرض جا بشن

          // باکس دوم (۸ درصد بزرگ‌تر از سایز قبلی)
          SizedBox(
            width: context.width * 0.47,
            height: context.height * 0.237,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/images/fekry.png",
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
