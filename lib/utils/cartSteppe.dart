import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:wordpress_app/constants/constanst.dart';

class CartStepper extends StatelessWidget {
  final int quantity;
  final Function(int) onValueChange;
  final bool isLoading;

  const CartStepper({
    super.key,
    required this.quantity,
    required this.onValueChange,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    const double widgetHeight = 36.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ۱. باکس اصلی استپر
        Container(
          height: widgetHeight, // قفل کردن ارتفاع برای جلوگیری از دفورمه شدن
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(20), // لبه‌های کاملاً گرد (کپسولی)
            border: Border.all(
              color: isLoading
                  ? Colors.grey.withOpacity(0.2)
                  : Colors.grey.shade300,
              width: 1.0,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // دکمه منفی
              _buildBtn(
                Icons.remove_rounded,
                () => quantity > 1 ? onValueChange(quantity - 1) : null,
                enabled: quantity > 1,
                height: widgetHeight,
              ),

              // بخش وسط: عدد یا لودینگ
              Container(
                width: 32.0,
                alignment: Alignment.center,
                child: isLoading
                    ? LoadingAnimationWidget.staggeredDotsWave(
                        color: Constants.blackColor,
                        size: 16.0,
                      )
                    : Text(
                        "$quantity",
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: "IranYekan",
                        ),
                      ),
              ),

              // دکمه مثبت
              _buildBtn(
                Icons.add_rounded,
                () => onValueChange(quantity + 1),
                height: widgetHeight,
              ),
            ],
          ),
        ),

        const SizedBox(width: 12.0),

        // ۲. دکمه سطل آشغال
        _buildTrashBtn(() => onValueChange(0), height: widgetHeight),
      ],
    );
  }

  // ویجت سطل آشغال با ابعاد ثابت
  Widget _buildTrashBtn(VoidCallback onTap, {required double height}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          height: height,
          width: height, // عرض و طول برابر برای مربع شدن کامل
          alignment: Alignment.center,
          decoration: BoxDecoration(
            // رنگ پس زمینه دکمه حذف
            color: Colors.redAccent.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.delete_outline_rounded,
            color: isLoading ? Colors.grey.shade400 : Colors.redAccent.shade400,
            size: 20.0, // سایز ظریف آیکون
          ),
        ),
      ),
    );
  }

  // دکمه‌های استپر با سایز ثابت کلیک‌پذیر
  Widget _buildBtn(IconData icon, VoidCallback? onTap,
      {bool enabled = true, required double height}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: (isLoading || !enabled) ? null : onTap,
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          height: height,
          width: 32.0, // فضای کلیک (Touch Target) استاندارد
          child: Center(
            child: Icon(
              icon,
              size: 20.0,
              color: (isLoading || !enabled)
                  ? Colors.grey.shade400
                  : Constants.blackColor,
            ),
          ),
        ),
      ),
    );
  }
}
