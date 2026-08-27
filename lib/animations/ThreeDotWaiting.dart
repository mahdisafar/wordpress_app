import 'dart:math' as math;
import 'dart:ui'; // برای استفاده از ImageFilter
import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';

class ThreeDotWaiting extends StatefulWidget {
  const ThreeDotWaiting({super.key});

  @override
  State<ThreeDotWaiting> createState() => _ThreeDotWaitingState();
}

class _ThreeDotWaitingState extends State<ThreeDotWaiting>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // استفاده از BackdropFilter برای مات کردن پس‌زمینه
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5), // میزان مات شدن
      child: Container(
        color: Colors.black
            .withOpacity(0.3), // یک لایه تیره بسیار نازک برای بهتر دیده شدن
        width: double.infinity,
        height: double.infinity,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min, // مهم: برای اینکه ستون وسط جمع بشه
            children: [
              const Text(
                "لطفا صبر کنید..",
                style: TextStyle(
                    fontFamily: "BYekan",
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      double value = (math.sin(
                                  (_controller.value * 2 * math.pi) -
                                      (index * math.pi / 2)) +
                              1) /
                          2;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Opacity(
                          opacity: .3 + (value * .7),
                          child: Transform.translate(
                            offset: Offset(0, -value * 10),
                            child: Container(
                              width: 12, // کمی بزرگتر برای دید بهتر
                              height: 12,
                              decoration: const BoxDecoration(
                                color: Colors
                                    .white, // رنگ سفید روی پس‌زمینه مات قشنگ‌تره
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildrelaod(Function()? onTap, bool loading) {
  return Scaffold(
    backgroundColor: Constants.solidGlassColor,
    body: Stack(
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: Center(
            child: InkResponse(
              onTap: onTap,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      "بارگذاری مجدد",
                      style: TextStyle(
                          color: Constants.blackColor,
                          fontFamily: "IranYekan",
                          fontSize: 15),
                    ),
                    InkResponse(
                        onTap: onTap,
                        child: Icon(
                          Icons.refresh_rounded,
                          size: 20,
                          color: Constants.blackColor,
                        ))
                  ],
                ),
              ),
            ),
          ),
        ),
        if (loading) ThreeDotWaiting()
      ],
    ),
  );
}
