import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:wordpress_app/constants/constanst.dart';

class Customtextfield extends StatelessWidget {
  final void Function(String)? onChanged;
  final String? initialvalue;
  final bool enabled;
  final String label;
  final String? hint;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final TextDirection textDirection;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  const Customtextfield(
      {super.key,
      this.onChanged,
      this.focusNode,
      required this.label,
      required this.textDirection,
      this.validator,
      this.controller,
      required this.enabled,
      this.initialvalue,
      this.hint,
      this.floatingLabelBehavior});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 30.0),
        child: Directionality(
            textDirection: TextDirection.rtl,
            child: TextFormField(
                style: TextStyle(
                  fontFamily: "IranYekan",
                  fontSize: 20,
                ),
                initialValue: initialvalue,
                focusNode: focusNode,
                enabled: enabled,
                onChanged: onChanged,
                controller: controller,
                validator: validator,
                textDirection: textDirection,
                cursorColor: Constants.primaryColor,
                decoration: InputDecoration(
                  floatingLabelBehavior: floatingLabelBehavior,
                  hint: Text(
                    hint ?? "",
                    style: TextStyle(
                        fontFamily: "IranYekan",
                        fontSize: 18,
                        color: Constants.blackColor),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
                  label: Text(
                    label,
                    style: TextStyle(
                        color: Constants.primaryColor,
                        fontSize: 30,
                        fontFamily: 'Lalezar'),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(5.0), // حتماً شعاع یکسان بده
                    borderSide: BorderSide(color: Colors.red, width: 1.0),
                  ),

                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide: BorderSide(
                        color: Colors.red,
                        width: 2.0), // ضخامت بیشتر برای تمرکز
                  ),

                  // سایر بوردها...
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide: BorderSide(color: Constants.blackColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                    borderSide:
                        BorderSide(color: Constants.primaryColor, width: 3.0),
                  ),
                ))));
  }
}
