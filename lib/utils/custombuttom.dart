import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';

class BuildCustomButton extends StatelessWidget {
  final Function()? onPressed;
  final String title;
  const BuildCustomButton({
    super.key,
    this.onPressed,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // NABEGHEHA.COM
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
              4.0), // اگه صفر بدی کاملاً نوک‌تیز می‌شه، ۴ کمی نرمه
        ),
        elevation: 8.0,
        backgroundColor: Constants.primaryColor,
        padding: const EdgeInsets.symmetric(
          horizontal: 30.0,
          vertical: 10.0,
        ),
      ),
      onPressed: onPressed,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontFamily: 'BYekan',
          fontSize: 15.0,
        ),
      ),
    );
  }
}
