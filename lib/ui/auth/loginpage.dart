import 'package:flutter/material.dart';
import 'package:wordpress_app/models/woocomerce/loginmodal.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/auth/signup_page.dart';
import 'package:wordpress_app/ui/home/homepage.dart';

import '../../animations/ThreeDotWaiting.dart';
import '../../animations/passwrodprogress.dart';
import '../../api/auth_services.dart';
import '../../constants/constanst.dart';
import '../../models/woocomerce/registe_user_modal.dart';
import '../../utils/custombuttom.dart' show BuildCustomButton;
import '../../utils/customdialog.dart';
import '../../utils/customsnackbar.dart';
import '../../utils/customtextfield.dart' show Customtextfield;
import '../../utils/extensions.dart';

class Loginpage extends StatefulWidget {
  CustomerModal? customerModal;
  Loginpage({super.key, this.customerModal});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  late Auhtservices apiservices;
  late Loginmodal loginmodal;

  late TextEditingController emailController;
  late TextEditingController passwordController;

  bool isApicalled = false;
  late String massage;
  void login() {
    setState(() {
      isApicalled = true;
    });

    apiservices.login(loginmodal).then((retres) {
      if (!mounted) return;
      if (retres["success"]) {
        setState(() {
          isApicalled = false;
        });
        AppRouting.clearAndGo(context, Homepage());
      } else {
        setState(() {
          isApicalled = false;
        });
        Customdialog.showMessage(
            context, false, "${retres["message"]}", "", "بازگشت", false, () {
          Navigator.pop(context);
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    apiservices = Auhtservices();
    emailController =
        TextEditingController(text: widget.customerModal?.email ?? "");
    passwordController =
        TextEditingController(text: widget.customerModal?.password ?? "");
    loginmodal = Loginmodal(
      useremail: widget.customerModal?.email,
      password: widget.customerModal?.password,
    );

    if (widget.customerModal != null && widget.customerModal?.email != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        login();
      });
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !isApicalled,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        CustomSnackBar.show(context, "لطفاً تا پایان ورود صبور باشید ⏳", false);
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          body: Stack(children: [
            Positioned(
              top: 50.0,
              left: 20.0,
              right: 20.0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.0),
                          color: Constants.primaryColor.withValues(alpha: 0.5)),
                      child: IconButton(
                        onPressed: () {
                          AppRouting.back(context);
                        },
                        icon: Icon(Icons.close),
                        color: Constants.primaryColor,
                      )),
                  Container(
                      height: 40.0,
                      width: 40.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.0),
                        color: Constants.primaryColor.withOpacity(0.15),
                      ),
                      child: Icon(
                        Icons.share,
                        color: Constants.primaryColor,
                      ))
                ],
              ),
            ),
            Positioned(
              top: 150,
              right: 20,
              left: 20,
              child: SizedBox(
                height: context.height * 0.8,
                width: context.width * 0.8,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Customtextfield(
                          enabled: !isApicalled,
                          label: "ایمیل",
                          textDirection: TextDirection.ltr,
                          controller: emailController,
                          onChanged: (value) {
                            setState(() {
                              loginmodal.useremail = value;
                            });
                          },
                        ),
                        Customtextfield(
                          enabled: !isApicalled,
                          label: "پسوورد",
                          textDirection: TextDirection.ltr,
                          controller: passwordController,
                          onChanged: (value) {
                            setState(() {
                              loginmodal.password = value;
                            });
                          },
                        ),
                        Row(
                          children: [
                            BuildCustomButton(
                              title: "ورود",
                              onPressed: () {
                                setState(() {
                                  login();
                                });
                              },
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            BuildCustomButton(
                              title: "اکانت نداری؟",
                              onPressed: () {
                                AppRouting.goTo(context, SignupPage());
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (isApicalled) const ThreeDotWaiting(),
          ])),
    );
  }
}
