import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';

class BoxDetailstemp extends StatefulWidget {
  const BoxDetailstemp({
    super.key,
  });

  @override
  State<BoxDetailstemp> createState() => _BoxDetailstempState();
}

class _BoxDetailstempState extends State<BoxDetailstemp> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            // بخش ۱: آیکون یا تصویر پیش‌فرض سمت راست
            const SizedBox(width: 20),
            SizedBox(
                height: 300,
                width: 200,
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(10), // کمی لبه‌ها را گرد کنیم
                  child: Image.asset("assets/images/تازاکی بی رنگ.webp"),
                )),
            SizedBox(
              width: 30,
            ),
            // بخش ۲: ستون اطلاعات (مدرس، پیش‌نیاز و ...)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "تازاکی بی رنگ",
                    style: TextStyle(fontSize: 17, fontFamily: "Lalezar"),
                  ),
                  const Divider(height: 20, thickness: 0.5),
                  _buildInfoRow("نویسنده", "امیرحسین معلمی", isHighlight: true),
                  const Divider(height: 20, thickness: 0.5),
                  _buildInfoRow("دسته بندی", "ندارد"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // متد کمکی برای ساخت ردیف‌های اطلاعاتی
  Widget _buildInfoRow(String title, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            color: Colors.grey,
            fontFamily: "Lalezar",
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            fontFamily: "Lalezar",
            color: isHighlight ? Constants.primaryColor : Colors.black87,
          ),
        ),
      ],
    );
  }
}
