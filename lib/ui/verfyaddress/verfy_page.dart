import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/animations/reloadpage.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/payment_option/payment_option.dart';
import 'package:wordpress_app/ui/verfyaddress/addresses.dart';
import 'package:wordpress_app/utils/custombuttom.dart';
import 'package:wordpress_app/utils/customtextfield.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../models/woocomerce/customer_details_model.dart';

class VerfyPage extends StatefulWidget {
  final CustomerDetailsModel? customerDetailsModel;
  final bool gotopaying;
  final bool updateaddress;

  const VerfyPage({
    super.key,
    required this.gotopaying,
    required this.customerDetailsModel,
    required this.updateaddress,
  });

  @override
  State<VerfyPage> createState() => _VerfyPageState();
}

class _VerfyPageState extends State<VerfyPage> {
  final GlobalKey<FormState> globalKey2 = GlobalKey<FormState>();

  late TextEditingController firstnameController;
  late TextEditingController lastnameController;
  late TextEditingController address1Controller;
  late TextEditingController address2Controller;
  late TextEditingController countryController;
  late TextEditingController mobileController;
  late TextEditingController cityController;
  late TextEditingController postCodeController;

  CustomerDetailsModel? model;

  @override
  void initState() {
    super.initState();
    model = widget.customerDetailsModel;

    // مقداردهی اولیه کنترلرها: مقدار از مدل گرفته شده و به کنترلر داده می‌شود
    firstnameController = TextEditingController(text: model?.firstName ?? "");
    lastnameController = TextEditingController(text: model?.lastName ?? "");
    address1Controller =
        TextEditingController(text: model?.shipping?.address1 ?? "");
    address2Controller =
        TextEditingController(text: model?.shipping?.address2 ?? "");
    countryController =
        TextEditingController(text: model?.shipping?.country ?? "");
    mobileController =
        TextEditingController(text: model?.shipping?.phone ?? "");
    cityController = TextEditingController(text: model?.shipping?.city ?? "");
    postCodeController =
        TextEditingController(text: model?.shipping?.postCode ?? "");
  }

  @override
  void dispose() {
    firstnameController.dispose();
    lastnameController.dispose();
    address1Controller.dispose();
    address2Controller.dispose();
    countryController.dispose();
    mobileController.dispose();
    cityController.dispose();
    postCodeController.dispose();
    super.dispose();
  }

  Widget _formUi(Shopprovider shop) {
    return Form(
      key: globalKey2,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          // اضافه کردن اسکرول برای جلوگیری از Overflow
          child: SizedBox(
            height: context.height, // استفاده از ارتفاع صفحه برای چیدمان Stack
            child: Stack(
              children: [
                // فیلد نام و نام خانوادگی
                Positioned(
                  right: 10,
                  left: 10,
                  top: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: lastnameController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "صفری",
                          label: "نام خانوادگی",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model != null) model!.lastName = value;
                          },
                        ),
                      ),
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: firstnameController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "مهدی",
                          label: "نام",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model != null) model!.firstName = value;
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // خیابان اصلی
                Positioned(
                  right: 10,
                  left: 10,
                  top: context.height * 0.16,
                  child: Customtextfield(
                    // initialvalue حذف شد
                    controller: address2Controller,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    hint: "بلوار مدرس و..",
                    label: "خیابان اصلی",
                    textDirection: TextDirection.rtl,
                    enabled: true,
                    validator: Validat.emptytext2,
                    onChanged: (value) {
                      if (model?.shipping != null) {
                        model!.shipping!.address2 = value;
                      }
                    },
                  ),
                ),

                // خیابان فرعی
                Positioned(
                  right: 10,
                  left: 10,
                  top: context.height * 0.3,
                  child: Customtextfield(
                    // initialvalue حذف شد
                    controller: address1Controller,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    hint: "کوچه نسترن نبش فلان..",
                    label: "خیابان فرعی ,کوچه و ..",
                    textDirection: TextDirection.rtl,
                    enabled: true,
                    validator: Validat.emptytext2,
                    onChanged: (value) {
                      if (model?.shipping != null) {
                        model!.shipping!.address1 = value;
                      }
                    },
                  ),
                ),

                // شهر و کشور
                Positioned(
                  right: 10,
                  left: 10,
                  top: context.height * 0.45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: cityController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "تهران",
                          label: "شهر",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model?.shipping != null) {
                              model!.shipping!.city = value;
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: countryController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "ایران",
                          label: "کشور",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model?.shipping != null) {
                              model!.shipping!.country = value;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // کد پستی و موبایل
                Positioned(
                  right: 10,
                  left: 10,
                  top: context.height * 0.6,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: postCodeController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "712321313",
                          label: "کد پستی",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model?.shipping != null) {
                              model!.shipping!.postCode = value;
                            }
                          },
                        ),
                      ),
                      SizedBox(
                        width: context.width * 0.44,
                        child: Customtextfield(
                          // initialvalue حذف شد
                          controller: mobileController,
                          floatingLabelBehavior: FloatingLabelBehavior.always,
                          hint: "0912000000X",
                          label: "موبایل",
                          textDirection: TextDirection.rtl,
                          enabled: true,
                          validator: Validat.emptytext2,
                          onChanged: (value) {
                            if (model?.shipping != null) {
                              model!.shipping!.phone = value;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // دکمه ثبت
                Positioned(
                  right: 10,
                  left: 10,
                  top: context.height * 0.75,
                  child: BuildCustomButton(
                    title: "ثبت",
                    onPressed: () async {
                      if (globalKey2.currentState!.validate() && mounted) {
                        try {
                          if (model == null) {
                            model = CustomerDetailsModel();
                            model!.id = DateTime.now().millisecondsSinceEpoch;
                          }

                          Shipping userShipping = Shipping(
                            firstName: firstnameController.text,
                            lastName: lastnameController.text,
                            address1: address1Controller.text,
                            address2: address2Controller.text,
                            city: cityController.text,
                            postCode: postCodeController.text,
                            country: countryController.text,
                            phone: mobileController.text,
                          );
                          Billing userBilling = Billing(
                            firstName: firstnameController.text,
                            lastName: lastnameController.text,
                            address1: address1Controller.text,
                            address2: address2Controller.text,
                            city: cityController.text,
                            postCode: postCodeController.text,
                            country: countryController.text,
                            phone: mobileController.text,
                            email: model?.email ?? "no-email@yourdomain.com",
                          );

                          model!.firstName = firstnameController.text;
                          model!.lastName = lastnameController.text;
                          model!.shipping = userShipping;
                          model!.billing = userBilling;
                          if (model != null) {
                            await shop.saveOrUpdateAddress(
                                model!, widget.updateaddress);
                          }

                          if (!mounted) return;

                          // ۳. هدایت کاربر
                          if (widget.gotopaying) {
                            AppRouting.goTo(context, const PaymentOption());
                          } else {
                            // از pop استفاده کنید یا اگر حتما باید ریپلیس شود:
                            AppRouting.back(context);
                          }
                        } catch (e) {
                          // نمایش خطا
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.backcolor,
      appBar: AppBar(
        backgroundColor: Constants.backcolor,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: Constants.glasscolor),
            child: const Padding(
              padding: EdgeInsets.all(2.0),
              child: Icon(size: 30, Icons.close, color: Constants.blackColor),
            ),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 30),
            child: Text(
              "اطلاعات پرداخت",
              style: TextStyle(
                  fontFamily: "Lalezar",
                  fontSize: 25,
                  color: Constants.blackColor),
            ),
          )
        ],
      ),
      body: Consumer<Shopprovider>(
        builder: (context, cartModel, child) {
          bool isloading =
              cartModel.isLoading(LoadingKeys.getCustomerDetails) ||
                  cartModel.isLoading(LoadingKeys.updateCustomerDetails);
          bool nointernet = cartModel.noInternet;

          return nointernet
              ? Reloadpage(loading: nointernet)
              : Stack(
                  children: [
                    _formUi(cartModel),
                    if (isloading) const ThreeDotWaiting(),
                  ],
                );
        },
      ),
    );
  }
}
