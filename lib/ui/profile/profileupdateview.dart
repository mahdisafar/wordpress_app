import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../providers/shopprovider.dart';

class Profileupdateview extends StatefulWidget {
  const Profileupdateview({super.key});

  @override
  State<Profileupdateview> createState() => _ProfileupdateviewState();
}

class _ProfileupdateviewState extends State<Profileupdateview> {
  // کنترلرهای متنی برای مدیریت ورودی‌های کاربر
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isSaving = false; // برای مدیریت حالت لودینگ دکمه ذخیره
  CustomerDetailsModel? user;
  bool isloading = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<Shopprovider>();
      isloading = provider.isLoading(LoadingKeys.updateCustomerDetails) ||
          provider.isLoading(LoadingKeys.getCustomerDetails);
      user = provider.customerDetailsModel;

      if (user != null) {
        _firstNameController.text = user!.firstName ?? '';
        _lastNameController.text = user!.lastName ?? '';
        _emailController.text = user!.email ?? '';
        _phoneController.text = user!.billing?.phone ?? '';
      }
    });
  }

  @override
  void dispose() {
    // آزاد کردن حافظه کنترلرها
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor, // همان رنگ پس‌زمینه پروفایل
      body: isloading
          ? ThreeDotWaiting()
          : SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // ۱. بخش هدر (دکمه برگشت و عنوان)
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                                color: Colors.grey),
                          ),
                          "ویرایش اطلاعات".toText(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ۲. باکس اصلی فرم اطلاعات
                    Container(
                      width: context.width * 0.9,
                      padding: const EdgeInsets.symmetric(
                          vertical: 30, horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Column(
                        children: [
                          _buildCustomTextField(
                            controller: _firstNameController,
                            label: "نام",
                            icon: Icons.person_outline,
                            keyboardType: TextInputType.name,
                          ),
                          const SizedBox(height: 20),
                          _buildCustomTextField(
                            controller: _lastNameController,
                            label: "نام خانوادگی",
                            icon: Icons.badge_outlined,
                            keyboardType: TextInputType.name,
                          ),
                          const SizedBox(height: 20),
                          _buildCustomTextField(
                            controller: _phoneController,
                            label: "شماره موبایل",
                            icon: Icons.phone_android_outlined,
                            keyboardType: TextInputType.phone,
                            isLTR: true, // شماره موبایل چپ‌چین بهتر است
                          ),
                          const SizedBox(height: 20),
                          _buildCustomTextField(
                            controller: _emailController,
                            label: "پست الکترونیک (ایمیل)",
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            isLTR: true, // ایمیل حتماً باید چپ‌چین باشد
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ۳. دکمه ذخیره اطلاعات
                    InkWell(
                      onTap: _isSaving
                          ? null
                          : () {
                              _handleSaveProfile(user);
                            },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: context.width * 0.9,
                        height: 60,
                        decoration: BoxDecoration(
                          color:
                              Colors.green.shade600, // رنگ سبز برای اکشن مثبت
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: Center(
                          child: _isSaving
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.save_outlined,
                                        color: Colors.white),
                                    const SizedBox(width: 10),
                                    "ذخیره تغییرات".toText(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
    );
  }

  // متد کمکی برای ساخت فیلدهای متنی با استایل یکپارچه و زیبا
  Widget _buildCustomTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isLTR = false,
  }) {
    return Directionality(
      textDirection: isLTR ? TextDirection.ltr : TextDirection.rtl,
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(
            fontFamily: "Lalezar", // فونت را بر اساس نیاز تغییر دهید
            fontSize: 16,
            color: Colors.black87),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            fontFamily: "Lalezar",
            color: Colors.grey.shade600,
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: Colors.grey.shade500),
          filled: true,
          fillColor: const Color(0xfff8f9fa), // پس‌زمینه ملایم برای فیلد
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Colors.red.shade300, width: 1.5),
          ),
        ),
      ),
    );
  }

  void _handleSaveProfile(CustomerDetailsModel? customerDetailsModel) async {
    setState(() {
      _isSaving = true;
    });

    if (customerDetailsModel == null) {
      customerDetailsModel = CustomerDetailsModel();
      customerDetailsModel.id = DateTime.now().millisecondsSinceEpoch;
    }

    // ۱. بروزرسانی اطلاعات اصلی
    customerDetailsModel.firstName = _firstNameController.text;
    customerDetailsModel.lastName = _lastNameController.text;
    customerDetailsModel.email = _emailController.text;

    // ۲. بروزرسانی ایمن بخش Shipping (بدون حذف شدن آدرس‌های موجود)
    customerDetailsModel.shipping ??= Shipping();
    customerDetailsModel.shipping!.firstName = _firstNameController.text;
    customerDetailsModel.shipping!.lastName = _lastNameController.text;
    customerDetailsModel.shipping!.phone = _phoneController.text;

    // ۳. بروزرسانی ایمن بخش Billing (بدون حذف شدن آدرس‌های موجود)
    customerDetailsModel.billing ??= Billing();
    customerDetailsModel.billing!.firstName = _firstNameController.text;
    customerDetailsModel.billing!.lastName = _lastNameController.text;
    customerDetailsModel.billing!.phone = _phoneController.text;
    customerDetailsModel.billing!.email = _emailController.text.isNotEmpty
        ? _emailController.text
        : "no-email@yourdomain.com";

    try {
      final provider = context.read<Shopprovider>();
      await provider.updatecustomerDetailsModel(customerDetailsModel);

      if (mounted) {
        CustomSnackBar.show(context, 'اطلاعات با موفقیت بروزرسانی شد', false);
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, 'خطا در ذخیره اطلاعات', false,
            isError: true);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }
}
