import 'dart:async';

import 'package:flutter/material.dart';


class MyCustomCubit {
  
  
  final StreamController<int> _controller = StreamController<int>.broadcast();

  
  int _state = 0;

  
  int get state => _state;

  
  Stream<int> get stream => _controller.stream;

  
  
  void emit(int newState) {
    _state = newState;
    _controller.sink.add(_state);
  }

  

  void increment() {
    emit(_state + 1); 
  }

  void decrement() {
    emit(_state - 1); 
  }

  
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
  
  late MyCustomCubit _myCubit;

  @override
  void initState() {
    super.initState();
    _myCubit = MyCustomCubit(); 
  }

  @override
  void dispose() {
    _myCubit.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("متد build کل صفحه فقط یک بار اجرا می‌شود!");

    return Scaffold(
      appBar: AppBar(title: const Text('تمرین Cubit بدون پکیج')),
      body: Center(
        
        child: StreamBuilder<int>(
          stream: _myCubit.stream, 
          initialData: _myCubit.state, 
          builder: (context, snapshot) {
            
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
