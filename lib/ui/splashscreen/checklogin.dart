import 'package:flutter/material.dart';
import 'package:wordpress_app/api/auth_services.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/db/secure_storage_db.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/auth/loginpage.dart';
import 'package:wordpress_app/ui/home/homepage.dart';
import 'package:wordpress_app/utils/extensions.dart';

import '../../db/session_manager.dart';

class Checklogin extends StatefulWidget {
  const Checklogin({super.key});

  @override
  State<Checklogin> createState() => _CheckloginState();
}

class _CheckloginState extends State<Checklogin> {
  final SessionManager session = SessionManager();

  @override
  void initState() {
    super.initState();

    _checkStatus();
  }

  Future<void> _checkStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    await session.loadUserFromStorage();

    if (!mounted) return;

    if (session.isLoggedIn) {
      AppRouting.clearAndGo(context, Homepage());
    } else {
      AppRouting.clearAndGo(context, Loginpage());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/login_page.png",
              width: 300,
              height: 300,
            ),
            SizedBox(),
            SizedBox(
              width: context.width * 0.4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: Constants.primaryColor,
                  ),
                  Text(
                    "درحال ورود",
                    style: TextStyle(
                        fontFamily: "Lalezar",
                        fontSize: 25,
                        color: Constants.primaryColor),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
