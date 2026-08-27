import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';

class Homeappbar extends StatelessWidget implements PreferredSizeWidget {
  const Homeappbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 40, left: 15, right: 15), 
      child: Container(
        height: 65, 
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Icon(Icons.notifications_active,
                size: 30, color: Constants.blackColor),
            const Text("خانه",
                style: TextStyle(
                    fontFamily: "Lalezar",
                    fontSize: 24,
                    color: Constants.blackColor)),
          ],
        ),
      ),
    );
  }

  @override
  
  Size get preferredSize => const Size.fromHeight(180);
}
