import 'package:flutter/material.dart';
import 'package:wordpress_app/animations/ThreeDotWaiting.dart';
import 'package:wordpress_app/constants/constanst.dart';

class Reloadpage extends StatefulWidget {
  final void Function()? onTap;
  final bool loading;
  const Reloadpage({super.key, this.onTap, required this.loading});

  @override
  State<Reloadpage> createState() => _ReloadpageState();
}

class _ReloadpageState extends State<Reloadpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constants.solidGlassColor,
      body: Stack(
        children: [
          
          Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "خطا در بارگذاری اطلاعات", 
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black54,
                        fontFamily: "IranYekan",
                        fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  
                  IconButton(
                    iconSize: 40, 
                    onPressed: widget.loading
                        ? null
                        : widget.onTap, 
                    icon: Icon(
                      Icons.refresh_rounded,
                      color:
                          widget.loading ? Colors.grey : Constants.blackColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          
          if (widget.loading)
            Positioned.fill(
              child: Container(
                color: Colors
                    .black12, 
                child: Center(child: ThreeDotWaiting()),
              ),
            ),
        ],
      ),
    );
  }
}
