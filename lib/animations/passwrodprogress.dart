import 'package:flutter/material.dart';
import 'package:wordpress_app/utils/extensions.dart';

class PasswrodProgress extends StatefulWidget {
  final String value;

  const PasswrodProgress({super.key, required this.value});

  @override
  State<PasswrodProgress> createState() => _PasswrodProgressState();
}

class _PasswrodProgressState extends State<PasswrodProgress>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  double lastScore = 0.0;

  @override
  void initState() {
    super.initState();
    lastScore = Claculateliner.checkpassword(widget.value);

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _animation = Tween<double>(begin: 0.0, end: lastScore).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant PasswrodProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newScore = Claculateliner.checkpassword(widget.value);
    if (newScore != lastScore) {
      lastScore = newScore;

      _animation = Tween<double>(
        begin: _animation.value,
        end: newScore,
      ).animate(_controller)
        ..addListener(() {
          setState(() {});
        });

      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double score = _animation.value.clamp(0.0, 1.0);
    final Color color = Claculateliner.color(score);
    final String message = Claculateliner.message(score);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedDefaultTextStyle(
          style: TextStyle(
            color: color,
          ),
          duration: const Duration(milliseconds: 400),
          child: Text(
            message,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Lalezar',
                fontSize: 20),
          ),
        ),
        const SizedBox(height: 20),
        ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Container(
              // این کانتینر نقش قاب رو بازی می‌کنه
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(30), // دقیقاً هم‌اندازه با کلیپ
                border: Border.all(
                  color: color.withValues(
                      alpha:
                          0.5), // رنگ خط دور (می‌تونی از همان رنگ پسورد استفاده کنی)
                  width: 2.0, // ضخامت خط
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: LinearProgressIndicator(
                  value: score,
                  minHeight: 30,
                  backgroundColor: Theme.of(context)
                      .colorScheme
                      .surface
                      .withValues(alpha: 0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
              ),
            )),
      ],
    );
  }
}
