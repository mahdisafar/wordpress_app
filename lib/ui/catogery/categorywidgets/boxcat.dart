import 'package:flutter/material.dart';

import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/utils/extensions.dart';

class Boxcat extends StatefulWidget {
  const Boxcat({super.key});

  @override
  State<Boxcat> createState() => _BoxcatState();
}

class _BoxcatState extends State<Boxcat> {
  bool isbigger = false;
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          isbigger = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AnimatedScale(
        curve: Curves.elasticOut,
        scale: isbigger ? 1.0 : 0.0,
        duration: Duration(seconds: 2),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Constants.solidGlassColor,
          ),
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 30, // موقعیت محاسبه شده از پایین (افزایش یافته)
                  left: 5, // فاصله از چپ
                  right: 5,
                  child: Icon(
                    Icons.verified_user_rounded, // آیکون مورد نظر شما
                    size: 120, // اندازه آیکون محاسبه شده (افزایش یافته)
                    color: Constants.primaryColor,
                  ),
                ),
                // متن "رمان"
                Positioned(
                  bottom: 30, // موقعیت محاسبه شده از پایین (افزایش یافته)
                  left: 5, // فاصله از چپ
                  right: 5, // فاصله از راست
                  child: Text(
                    "رمان",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "Lalezar", // فونت مورد نظر شما
                      fontSize: 20, // اندازه فونت محاسبه شده (افزایش یافته)
                      color: Constants.blackColor,
                    ),
                    // overflow: TextOverflow.ellipsis, // اگر متن بلند بود، نمایش ...
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
