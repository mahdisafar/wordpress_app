import 'package:flutter/material.dart';
import 'package:wordpress_app/constants/constanst.dart';

class ShadowText extends StatefulWidget {
  final String? text;

  const ShadowText({
    super.key,
    this.text,
  });

  @override
  State<ShadowText> createState() => _ShadowTextState();
}

class _ShadowTextState extends State<ShadowText> with TickerProviderStateMixin {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final base = Constants.primaryColor.withValues(alpha: 0.0);
    String details =
        " هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.-هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.";

    return Container(
      decoration: BoxDecoration(
          color: base,
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10))),
      //??
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ویجت متن با افکت محو أو بازشده
          AnimatedSize(
            //??
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _expanded ? _FullText(details) : _FadedText(details, base),
          ),

          const SizedBox(height: 8),

          // دکمه بیشتر در وسط
          Align(
            alignment: Alignment.center,
            child: TextButton(
              style: TextButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                textStyle:
                    const TextStyle(fontFamily: "IranYekan", fontSize: 14),
              ),
              onPressed: () => setState(() => _expanded = !_expanded),
              child: Icon(
                _expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// متن کوتاه با محو شدن پایین
class _FadedText extends StatelessWidget {
  final String text;
  final Color background;

  const _FadedText(this.text, this.background);

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      //??
      shaderCallback: (bounds) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white,
          Colors.white70,
          Colors.transparent,
        ],
        stops: [0.0, 0.8, 1.0],
      ).createShader(bounds),
      blendMode: BlendMode.dstIn,
      child: SizedBox(
        height: 70, // تقریباً ۲ خط
        child: Text(
          text,
          softWrap: true,
          overflow: TextOverflow.fade,
          textAlign: TextAlign.justify,
          style: const TextStyle(
            fontSize: 16,
            height: 1.5,
            color: Constants.blackColor,
            fontFamily: "IranYekan",
          ),
        ),
      ),
    );
  }
}

// حالت باز‌شده بدون سایه
class _FullText extends StatelessWidget {
  final String text;

  const _FullText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      softWrap: true,
      style: const TextStyle(
          fontSize: 16,
          height: 1.5,
          color: Constants.blackColor,
          fontFamily: "IranYekan"),
    );
  }
}

String details =
    " هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.-هاروکی موراکامی نویسنده بزرگ ژاپنی و استاد پیوند واقعیت با دنیای رویاست. آثار او با زبانی ساده، به جستجوی هویت و تنهایی انسان مدرن می‌پردازند و تجربه‌ای منحصربه‌فرد از سفر به اعماق خیال را خلق می‌کنند.";
