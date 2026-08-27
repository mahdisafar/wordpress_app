import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';
import 'package:intl/intl.dart';

class Validat {
  static String? emailvalidat(String? value) {
    if (value == null || value.isEmpty) {
      return 'ایمیل نمی‌تونه خالی باشه';
    } else if (!value.isvalidEmail || !value.isclean) {
      return "ساختار ایمیل صحیح نیست";
    }
    return null;
  }

  static String? emptytext(String? value) {
    if (value == null || value.isEmpty) {
      return "این فیلد نمی تونه خالی باشد ";
    } else if (!value.isclean) {
      return "ساختار  صحیح نیست";
    }
    return null;
  }

  static String? emptytext2(String? value) {
    if (value == null || value.isEmpty) {
      return "این فیلد نمی تونه خالی باشد ";
    }
    return null;
  }

  static String? passwordvalidate(String? value) {
    if (value == null || value.isEmpty) {
      return 'رمز عبور نمی‌تواند خالی باشد';
    } else if (!value.isclean) {
      return "بین رمز فاصله وجود داره";
    } else if (!RegExp(r"(?=.*\d)").hasMatch(value)) {
      return "حداقل یک عدد وارد کنید";
    } else if (!RegExp(r"(?=.*[a-z])").hasMatch(value)) {
      return "حداقل یک حرف کوچک وارد کنید";
    } else if (!RegExp(r"(?=.*[A-Z])").hasMatch(value)) {
      return "حداقل یک حرف بزرگ وارد کنید";
    } else if (!RegExp(r".{8,}").hasMatch(value)) {
      return "حداقل باید ۸ کاراکتر باشد";
    }
    return null; 
  }
}

class Claculateliner {
  static double checkpassword(String? value) {
    double score = 0.0;
    if (value == null || value.isEmpty || !value.isclean) return 0.0;

    if (RegExp(r"(?=.*\d)").hasMatch(value)) score++;
    if (RegExp(r"(?=.*[a-z])").hasMatch(value)) score++;
    if (RegExp(r"(?=.*[A-Z])").hasMatch(value)) score++;
    if (RegExp(r".{8,}$").hasMatch(value)) score++;

    return (score / 4).clamp(0.0, 1.0);
  }

  static String message(double score) {
    if (score == 0.0) return "پسوورد معتبر نیست";
    if (score < 0.4) return "ضعیف";
    if (score < 0.8) return "تقریبا خوب";
    return "عالی";
  }

  static Color color(double score) {
    if (score == 0.0) return Colors.white;
    if (score < 0.4) return Colors.redAccent;
    if (score < 0.8) return Colors.orangeAccent;
    return Constants.primaryColor;
  }
}

extension Short on String {
  String get shortdes {
    final words = this.trim().split(RegExp(r'[\s\u200c]+'));
    if (words.length > 20) {
      return words.take(20).join(' ') + "...";
    } else {
      return this.trim();
    }
  }
}

extension Validator on String {
  bool get isvalidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  bool get isvalidpassword {
    return 
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$').hasMatch(this);
  }

  bool get isclean {
    return !RegExp(r'\s+').hasMatch(this);
  }

  String get clean {
    
    
    
    return this.trim().replaceAll(RegExp(r'\s+'), '').toLowerCase();
  }

  String get finalword {
    return this.trim().toLowerCase();
  }
}

extension MediaQueries on BuildContext {
  
  double get width => MediaQuery.of(this).size.width;

  
  double get height => MediaQuery.of(this).size.height;

  
  double widthPct(double percent) => MediaQuery.of(this).size.width * percent;

  
  double heightPct(double percent) => MediaQuery.of(this).size.height * percent;

  
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;
}


extension BoxConstraintsExtensions on BoxConstraints {
  
  double get widthRatio =>
      maxWidth; 
  
  double get heightRatio =>
      maxHeight; 

  
  double getWidthWithPercentage(double percentage) {
    return maxWidth * percentage;
  }

  double getHeightWithPercentage(double percentage) {
    return maxHeight * percentage;
  }
}


extension FarsiNumberExtension on String {
  String get farsiNumber {
    
    String cleanString = this.replaceAll(',', '');
    int? number = int.tryParse(cleanString);

    if (number == null) return this; 

    
    
    final formatter = NumberFormat("#,###", "fa_IR");
    return formatter.format(number);
  }

  String get farsiNumber2 {
    String text = this;

    
    
    if (text.endsWith('.0')) {
      text = text.substring(0, text.length - 2);
    }

    
    
    text = text.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );

    
    const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const farsi = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

    for (int i = 0; i < english.length; i++) {
      text = text.replaceAll(english[i], farsi[i]);
    }

    return text;
  }
}

extension StringLimit on String {
  
  Widget toText({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.normal,
    Color color = Colors.black,
    int maxLines = 1,
    TextAlign textAlign = TextAlign.right,
    TextOverflow? overflow,
  }) {
    return Text(
      this,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis, 
      textAlign: textAlign,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        fontFamily: "IranYekan", 
      ),
    );
  }
}
