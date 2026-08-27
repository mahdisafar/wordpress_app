import 'dart:async';

import 'package:flutter/material.dart';

// این کلاس دقیقاً منطق Cubit را پیاده‌سازی می‌کند
class MyCustomCubit {
  // ۱. یک کنترلر برای ساختن لوله ارتباطی (Stream) بین منطق و UI
  // از نوع broadcast استفاده می‌کنیم تا چند نفر بتوانند همزمان به آن گوش دهند
  final StreamController<int> _controller = StreamController<int>.broadcast();

  // ۲. نگهداری وضعیت فعلی (State)
  int _state = 0;

  // دسترسی خواندن به وضعیت فعلی
  int get state => _state;

  // دسترسی UI به لوله ارتباطی برای گوش دادن به تغییرات
  Stream<int> get stream => _controller.stream;

  // ۳. تابع کلیدی emit (دقیقاً مشابه چیزی که در پکیج اصلی وجود دارد)
  // کارش این است که دیتای جدید را می‌گیرد و داخل لوله (Stream) پرت می‌کند
  void emit(int newState) {
    _state = newState;
    _controller.sink.add(_state);
  }

  // --- حالا منطق‌های برنامه (Business Logic) را اینجا می‌نویسیم ---

  void increment() {
    emit(_state + 1); // وضعیت را یکی زیاد کن و به UI خبر بده
  }

  void decrement() {
    emit(_state - 1); // وضعیت را یکی کم کن و به UI خبر بده
  }

  // ۴. بستن لوله ارتباطی در زمان خروج از صفحه برای جلوگیری از نشت حافظه
  void dispose() {
    _controller.close();
  }
}

class CubitPracticeScreen extends StatefulWidget {
  const CubitPracticeScreen({super.key});

  @override
  State<CubitPracticeScreen> createState() => _CubitPracticeScreenState();
}

class _CubitPracticeScreenState extends State<CubitPracticeScreen> {
  // ۱. ساخت یک نمونه از Cubit دست‌ساز خودمان
  late MyCustomCubit _myCubit;

  @override
  void initState() {
    super.initState();
    _myCubit = MyCustomCubit(); // مقداردهی اولیه
  }

  @override
  void dispose() {
    _myCubit.dispose(); // حتماً در پایان باید بسته شود
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("متد build کل صفحه فقط یک بار اجرا می‌شود!");

    return Scaffold(
      appBar: AppBar(title: const Text('تمرین Cubit بدون پکیج')),
      body: Center(
        // ۲. استفاده از StreamBuilder به جای setState
        child: StreamBuilder<int>(
          stream: _myCubit.stream, // گوش دادن به لوله ارتباطی Cubit
          initialData: _myCubit.state, // مقدار اولیه
          builder: (context, snapshot) {
            // هر بار که متد emit در کلاس Cubit صدا زده شود، فقط این بخش دوباره ساخته می‌شود
            return Text(
              'مقدار: ${snapshot.data}',
              style: const TextStyle(fontSize: 50),
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              // ۳. فراخوانی منطق بدون درگیر کردن UI
              _myCubit.increment();
            },
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () {
              _myCubit.decrement();
            },
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
