import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/providers/catalogprovider.dart';
import 'package:wordpress_app/utils/extensions.dart';

class Homepagesearch extends StatefulWidget {
  const Homepagesearch({super.key});

  @override
  State<Homepagesearch> createState() => _HomepagesearchState();
}

class _HomepagesearchState extends State<Homepagesearch> {
  String? searchKey;
  late TextEditingController controller =
      TextEditingController(text: searchKey);
  @override
  void dispose() {
    super.dispose();
    if (!mounted) {
      controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsetsGeometry.only(right: 10, left: 10, bottom: 10, top: 10),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Container(
          decoration: BoxDecoration(
            color: Constants.glasscolor
                .withOpacity(0.7), // رنگ پس‌زمینه رو اینجا بده
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: controller,
            onSubmitted: (value) {
              if (value.clean.isNotEmpty) {
                context
                    .read<Catalogprovider>()
                    .getCatalog(searchKeyword: value.clean);
              }
            },
            decoration: InputDecoration(
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              suffixIcon: Icon(Icons.mic),
              iconColor: Constants.blackColor,
              hint: Row(
                children: [
                  IconButton(
                      onPressed: () {
                        String currentText = controller.text;
                        if (currentText.isNotEmpty) {
                          // صدا زدن متد پروایدر با متن داخل فیلد
                          context
                              .read<Catalogprovider>()
                              .getCatalog(searchKeyword: currentText);
                        }
                      },
                      icon: Icon(
                        Icons.search,
                        color: Constants.blackColor,
                      )),
                  SizedBox(
                    width: 4,
                  ),
                  Text(
                    "جستجو...",
                    style: TextStyle(
                        fontFamily: "BYekan",
                        fontSize: 14,
                        color: Constants.blackColor),
                  ),
                ],
              ),
              contentPadding: EdgeInsets.only(
                right: 20, // متن و کرسر را ۲۰ پیکسل از سمت راست فاصله می‌دهد
                left: 15, // فاصله از سمت چپ
                top: 15, // برای وسط‌چین شدن عمودی
                bottom: 15, // برای وسط‌چین شدن عمودی
              ),
            ),
          ),
        ),
      ),
    );
  }
}
