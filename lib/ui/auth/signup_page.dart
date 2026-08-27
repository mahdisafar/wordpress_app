import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/animations/passwrodprogress.dart';
import 'package:wordpress_app/api/auth_services.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/models/woocomerce/registe_user_modal.dart';
import 'package:wordpress_app/routs/approuting.dart';

import 'package:wordpress_app/ui/auth/loginpage.dart';
import 'package:wordpress_app/ui/home/homepage.dart';
import 'package:wordpress_app/utils/custombuttom.dart';
import 'package:wordpress_app/utils/customdialog.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';
import 'package:wordpress_app/utils/customtextfield.dart';
import 'package:wordpress_app/utils/extensions.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late Auhtservices apiservices;
  late CustomerModal customerModal;
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  final ScrollController _scrollController = ScrollController();
  final FocusNode _passwordFocusNode = FocusNode();

  late TextEditingController firstname =
      TextEditingController(text: customerModal.firstname?.clean);
  late TextEditingController lastname =
      TextEditingController(text: customerModal.lastname?.clean);
  late TextEditingController email =
      TextEditingController(text: customerModal.email?.clean);
  late TextEditingController password =
      TextEditingController(text: customerModal.password?.clean);

  bool isApicalled = false;

  @override
  void initState() {
    apiservices = Auhtservices();
    customerModal = CustomerModal();
    super.initState();

    _passwordFocusNode.addListener(() {
      if (_passwordFocusNode.hasFocus) {
        _scrollToBottom();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _passwordFocusNode.dispose();
    firstname.dispose();
    lastname.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  // تغییر اصلی ۱: اسکرول مستقیم به انتهای صفحه با تاخیر مناسب برای باز شدن کامل کیبورد
  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 350), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    void navigatetoLogin() {
      Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (context) {
            return Loginpage();
          },
        ),
      );
    }

    void checksignUp() {
      if (globalKey.currentState!.validate()) {
        setState(() {
          isApicalled = true;
        });

        apiservices.createCustomer(customerModal).then((retres) {
          if (!mounted) return;

          setState(() => isApicalled = false);
          if (retres["success"] == true) {
            AppRouting.clearAndGo(
                context,
                Loginpage(
                  customerModal: customerModal,
                ));
          } else {
            Customdialog.showMessage(
                context, false, "${retres["message"]}", "", "بازگشت", false,
                () {
              Navigator.pop(context);
            });
          }
        });
      }
    }

    return PopScope(
      canPop: !isApicalled,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        CustomSnackBar.show(
            context, "لطفاً تا پایان فرآیند ثبت‌نام صبور باشید ⏳", false);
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
                          AppRouting.clearAndGo(context, Homepage());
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
              top: 110,
              bottom: 0,
              right: 20,
              left: 20,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.only(
                      bottom: 20.0, left: 10, right: 10, top: 10),
                  child: Form(
                    key: globalKey,
                    child: Column(
                      children: [
                        Customtextfield(
                          enabled: !isApicalled,
                          label: "نام",
                          textDirection: TextDirection.rtl,
                          controller: firstname,
                          validator: Validat.emptytext,
                          onChanged: (value) {
                            setState(() {
                              customerModal.firstname = value;
                            });
                          },
                        ),
                        Customtextfield(
                          enabled: !isApicalled,
                          label: "نام خانوادگی",
                          textDirection: TextDirection.rtl,
                          controller: lastname,
                          validator: Validat.emptytext,
                          onChanged: (value) {
                            setState(() {
                              customerModal.lastname = value;
                            });
                          },
                        ),
                        Customtextfield(
                          enabled: !isApicalled,
                          label: "ایمیل",
                          textDirection: TextDirection.ltr,
                          controller: email,
                          validator: Validat.emailvalidat,
                          onChanged: (value) {
                            setState(() {
                              customerModal.email = value;
                            });
                          },
                        ),
                        Customtextfield(
                          enabled: !isApicalled,
                          focusNode: _passwordFocusNode,
                          label: "پسوورد",
                          textDirection: TextDirection.ltr,
                          validator: Validat.passwordvalidate,
                          controller: password,
                          onChanged: (value) {
                            _scrollToBottom();
                            setState(() {
                              if (globalKey.currentState!.validate()) {
                                customerModal.password = value;
                              }
                            });
                          },
                        ),

                        PasswrodProgress(value: password.text),

                        const SizedBox(
                          height: 30.0,
                        ),
                        Row(
                          children: [
                            BuildCustomButton(
                              title: "ثبت نام",
                              onPressed: () {
                                checksignUp();
                              },
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            BuildCustomButton(
                              title: "قبلا اکانت داشتی؟",
                              onPressed: () {
                                navigatetoLogin();
                              },
                            )
                          ],
                        ),

                        // تغییر اصلی ۲: افزایش ارتفاع فضای خالی پایانی (مثلاً به ۱۵۰)
                        // این کار اجازه می‌ده که کل انیمیشن و دکمه‌ها کاملاً بالاتر از کیبورد قرار بگیرن
                        const SizedBox(height: 180),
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
