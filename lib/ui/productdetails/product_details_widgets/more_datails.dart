import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../../constants/constanst.dart';

// MoreDetails رو ساده کن تا فقط محتوا باشه
class MoreDatails extends StatelessWidget {
  final String description; // متن رو داینامیک کن
  const MoreDatails({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              "توضیحات",
              style: TextStyle(fontFamily: "Lalezar", fontSize: 26),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
            child: Text(
              description,
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontFamily: "IranYekan",
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Constants.blackColor.withOpacity(0.8),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
