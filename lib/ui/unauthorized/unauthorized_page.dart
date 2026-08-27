import 'package:flutter/material.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/auth/loginpage.dart';
import 'package:wordpress_app/utils/custombuttom.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../constants/constanst.dart';
import '../home/homepage.dart';

class UnauthorizedPage extends StatelessWidget {
  const UnauthorizedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () {
              AppRouting.clearAndGo(context, Homepage());
            },
            icon: Icon(Icons.close),
            color: Constants.primaryColor,
          )
        ],
      ),
      backgroundColor: Constants.solidGlassColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Image.asset(
              "assets/images/unsuccessful_payment.png",
            ),
            const SizedBox(height: 20),
            Text(
              "برای مشاهده وارد شوید",
              style: TextStyle(
                fontSize: 22,
                fontFamily: "Lalezar",
                color: Constants.blackColor.withOpacity(0.7),
              ),
            ),
            SizedBox(
                width: context.width * 0.5,
                child: BuildCustomButton(
                  title: "ورود",
                  onPressed: () {
                    AppRouting.goTo(context, Loginpage());
                  },
                ))
          ],
        ),
      ),
    );
  }
}
