import 'package:flutter/material.dart';
import 'package:wordpress_app/animations/animatedboxpage.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/ui/catogery/categorywidgets/boxcat.dart';

class CatogeryPage extends StatefulWidget {
  const CatogeryPage({super.key});

  @override
  State<CatogeryPage> createState() => _CatogeryPageState();
}

class _CatogeryPageState extends State<CatogeryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Constants.backcolor,
        body: Padding(
          padding: const EdgeInsetsGeometry.only(top: 20, left: 10, right: 10),
          child: Expanded(
            child: CustomScrollView(slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(10),
                sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      return Boxcat();
                    }, childCount: 6),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 3,
                      crossAxisSpacing: 5,
                      childAspectRatio: 0.9,
                    )),
              )
            ]),
          ),
        ));
  }
}
