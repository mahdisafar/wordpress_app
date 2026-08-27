import 'package:flutter/material.dart';

import '../constants/constanst.dart';

class BuildCustomAppBar extends StatelessWidget {
  final String appBarTitle;
  const BuildCustomAppBar({
    required this.appBarTitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            appBarTitle,
            style: const TextStyle(
              color: Constants.blackColor,
              fontFamily: 'Lalezar',
              fontSize: 24.0,
            ),
          ),
        ],
      ),
    );
  }
}
