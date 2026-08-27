import 'package:flutter/material.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../../constants/constanst.dart';

class Weekwriter extends StatelessWidget {
  const Weekwriter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(width: 0.5, color: Colors.grey[400]!),
          borderRadius:
              BorderRadius.circular(15), 
          color: Constants.backcolor,
        ),
        width: context.width * 0.9,
        height: context.height * 0.6,
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Constants.primaryColor
                                    .withOpacity(0.4), 
                                blurRadius:
                                    10, 
                                spreadRadius: 2, 
                                offset: const Offset(
                                    0, 5), 
                              ),
                            ],
                            borderRadius: BorderRadius.circular(25),
                          ),
                          
                          width: context.width * 0.36,
                          height: context.height * 0.18,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.asset(
                              "assets/images/murakami.webp",
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 6,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text("هاروکی موراکامی",
                              style: TextStyle(
                                fontFamily: "Lalezar",
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                color: Constants.primaryColor,
                              )),
                          SizedBox(
                            height: context.height * 0.1,
                          )
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 17, bottom: 5, right: 20, left: 20),
                    child: Text(
                      "هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.",
                      
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontFamily: "IranYekan",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Constants.blackColor,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: context.height * 0.15,
                          width: context.width * 0.20,
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 0.5, color: Colors.grey[400]!),
                            borderRadius: BorderRadius.circular(
                                15), 
                            color: Constants.backcolor,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/تازاکی بی رنگ.webp',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: context.height * 0.15,
                          width: context.width * 0.20,
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 0.5, color: Colors.grey[400]!),
                            borderRadius: BorderRadius.circular(
                                15), 
                            color: Constants.backcolor,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/کتاب کافکا در کرانه.webp',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: context.height * 0.15,
                          width: context.width * 0.20,
                          decoration: BoxDecoration(
                            border: Border.all(
                                width: 0.5, color: Colors.grey[400]!),
                            borderRadius: BorderRadius.circular(
                                15), 
                            color: Constants.backcolor,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/بعد از تاریکی.webp',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ])),
      ),
    );
  }
}
