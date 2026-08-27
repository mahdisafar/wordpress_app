import 'package:flutter/material.dart';
import 'package:wordpress_app/utils/extensions.dart';

class Adsbox extends StatefulWidget {
  const Adsbox({super.key});

  @override
  State<Adsbox> createState() => _AdsboxState();
}

class _AdsboxState extends State<Adsbox> {
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Center(
        child: SizedBox(
          
          width: context.width * 0.88,
          
          height: context.height * 0.14,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(
                15), 
            child: Image.asset(
              "assets/images/electronic.png",
              
              fit: BoxFit.fill,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        ),
      ),
    );
  }
}

class Adsbox2 extends StatefulWidget {
  const Adsbox2({super.key});

  @override
  State<Adsbox2> createState() => _Adsbox2State();
}

class _Adsbox2State extends State<Adsbox2> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          SizedBox(
            width: context.width * 0.40,
            height: context.height * 0.237,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/images/zaban.png",
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),

          const SizedBox(
              width: 8), 

          
          SizedBox(
            width: context.width * 0.47,
            height: context.height * 0.237,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                "assets/images/fekry.png",
                fit: BoxFit.fill,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
