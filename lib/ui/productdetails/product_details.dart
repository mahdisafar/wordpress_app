import 'package:flutter/material.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';
import 'package:wordpress_app/ui/home/homewidget/homeappbar.dart';
import 'package:wordpress_app/ui/productdetails/product_details_widgets/box_details.dart';
import 'package:wordpress_app/ui/productdetails/product_details_widgets/ProductActionsSheet.dart';
import 'package:wordpress_app/ui/productdetails/product_details_widgets/more_datails.dart';

import '../../constants/constanst.dart' show Constants;

class ProductDetails extends StatefulWidget {
  final Product product;
  const ProductDetails({super.key, required this.product});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: ProductActionsSheet(product: widget.product),
      backgroundColor: Constants.glasscolor.withOpacity(0.9),
      body: Padding(
        padding: const EdgeInsets.only(right: 10, left: 10, top: 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(child: BoxDetails(product: widget.product)),
          ],
        ),
      ),
    );
  }
}
