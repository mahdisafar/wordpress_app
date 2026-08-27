import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/animations/shodow_text.dart';

import 'package:wordpress_app/utils/cartSteppe.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../../constants/constanst.dart';
import '../../models/woocomerce/addtocart_request_modal.dart';
import '../../providers/shopprovider.dart';

class Productsactionsheettemp extends StatefulWidget {
  const Productsactionsheettemp({super.key});

  @override
  State<Productsactionsheettemp> createState() =>
      _ProductsactionsheettempState();
}

class _ProductsactionsheettempState extends State<Productsactionsheettemp> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.47,
      decoration: BoxDecoration(
        color: Constants.primaryColor
            .withValues(alpha: 0.5), 
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 20, right: 10, left: 10),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: SizedBox(
                  height: context.height * 0.5,
                  width: context.width * 0.95,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "تازاکی بی رنگ",
                        style: TextStyle(
                          fontFamily: "Lalezar",
                          fontSize: 24,
                          color: Constants.blackColor,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                "500000".farsiNumber,
                                style: const TextStyle(
                                    color: Constants.blackColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    fontFamily: "IranYekan"),
                              ),
                              const SizedBox(width: 4),
                              Image.asset(
                                'assets/images/PriceUnit-green.png',
                                width: 22,
                                height: 22,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "4.5".farsiNumber,
                                style: TextStyle(
                                    color: Constants.blackColor,
                                    fontSize: 23,
                                    fontFamily: "Lalezar"),
                              ),
                              Icon(
                                Icons.star,
                                color: Constants.blackColor,
                              ),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                          height: context.height * 0.2,
                          child: SingleChildScrollView(child: ShadowText()))
                    ],
                  ),
                ),
              ),
            ),
          ),

          
          SizedBox(
            height: 80,
            width: context.width * 0.9,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  
                  Consumer<Shopprovider>(builder: (context, shop, child) {
                    final currentQty = shop.getProductQuantity(1);
                    final bool loading = shop.isLoading(LoadingKeys.addcart);

                    return Expanded(
                      child: _buildbody(
                        context,
                        (newVal) => shop.addTocart(CartProducts(
                          productId: 1,
                          quantity: newVal,
                        )),
                        () => shop.addTocart(CartProducts(
                          productId: 1,
                          quantity: 1,
                        )),
                        loading,
                        currentQty,
                      ),
                    );
                  }),
                  const SizedBox(width: 40),
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildbody(BuildContext context, Function(int) onchanged,
    GestureTapCallback ontap, bool isloading, int currentQty) {
  
  if (currentQty == 0) {
    
    return isloading ? _buildload(context) : _buildboxadd(context, ontap);
  }

  
  return Center(
    child: CartStepper(
      isLoading: isloading, 
      quantity: currentQty,
      onValueChange: onchanged,
    ),
  );
}


Widget _buildboxadd(BuildContext context, GestureTapCallback ontap) {
  return InkWell(
    onTap: ontap,
    child: Container(
      height: 55,
      decoration: BoxDecoration(
        color: Constants.primaryColor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Constants.primaryColor.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: const Center(
        child: Text(
          "اضافه به سبد خرید",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Lalezar',
            fontSize: 20,
          ),
        ),
      ),
    ),
  );
}

Widget _buildload(BuildContext context) {
  return Container(
    height: 55,
    
    width: double.infinity,
    decoration: BoxDecoration(
      
      color: Constants.primaryColor.withOpacity(0.7),
      borderRadius: BorderRadius.circular(15),
      
    ),
    child: Center(
      child: LoadingAnimationWidget.staggeredDotsWave(
        
        color: Colors.white.withOpacity(0.9), 
        size: 40, 
      ),
    ),
  );
}
