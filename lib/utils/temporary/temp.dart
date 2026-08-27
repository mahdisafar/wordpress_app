import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/models/woocomerce/addtocart_request_modal.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';

import 'package:wordpress_app/ui/productdetails/product_details_widgets/ProductActionsSheet.dart';
import 'package:wordpress_app/utils/cartSteppe.dart';
import 'package:wordpress_app/utils/extensions.dart';
import 'package:wordpress_app/utils/temporary/boxdeataltemo.dart';
import 'package:wordpress_app/utils/temporary/productsActionSheettemp.dart';

import '../../constants/constanst.dart' show Constants;
import '../../providers/shopprovider.dart';

class ProductDetailsdemo extends StatefulWidget {
  const ProductDetailsdemo({
    super.key,
  });

  @override
  State<ProductDetailsdemo> createState() => _ProductDetailsdemoState();
}

class _ProductDetailsdemoState extends State<ProductDetailsdemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Productsactionsheettemp(),
      backgroundColor: Constants.glasscolor.withOpacity(0.9),
      body: Padding(
        padding: const EdgeInsets.only(right: 10, left: 10, top: 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: BoxDetailstemp()),
          ],
        ),
      ),
    );
  }
}
