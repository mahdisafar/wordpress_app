import 'package:flutter/material.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/constants/constanst.dart';

class Reloadpage extends StatefulWidget {
  final void Function()? onTap;
  final bool loading;
  const Reloadpage({super.key, this.onTap, required this.loading});

  @override
  State<Reloadpage> createState() => _ReloadpageState();
}

class _ReloadpageState extends State<Reloadpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      body: Stack(
        children: [
          // بخش اصلی محتوا
          Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "خطا در بارگذاری اطلاعات", // متن گویاتر
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black54,
                        fontFamily: "IranYekan",
                        fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  // استفاده از IconButton برای داشتن Hit Test Area بزرگتر
                  IconButton(
                    iconSize: 40, // بزرگتر برای راحتی کاربر
                    onPressed: widget.loading
                        ? null
                        : widget.onTap, // در حالت لودینگ دکمه غیرفعال می‌شود
                    icon: Icon(
                      Icons.refresh_rounded,
                      color:
                          widget.loading ? Colors.grey : Constants.blackColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // نمایش لودینگ به صورت هوشمند
          if (widget.loading)
            Positioned.fill(
              child: Container(
                color: Colors
                    .black12, // یک هاله بسیار کمرنگ برای اینکه کاربر بفهمد صفحه قفل است
                child: Center(child: ThreeDotWaiting()),
              ),
            ),
        ],
      ),
    );
  }
}
