import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:wordpress_app/models/woocomerce/product.dart';

import '../../../animations/shimmerLoading.dart';
import '../../../constants/constanst.dart' show Constants;

class BoxDetails extends StatefulWidget {
  final Product product;
  const BoxDetails({super.key, required this.product});

  @override
  State<BoxDetails> createState() => _BoxDetailsState();
}

class _BoxDetailsState extends State<BoxDetails> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Row(
          children: [
            
            const SizedBox(width: 20),
            SizedBox(
              height: 300,
              width: 200,
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(10), 
                child: widget.product.images != null &&
                        widget.product.images!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: widget.product.images![0].src!,
                        fit: BoxFit.cover,

                        memCacheWidth: 300,

                        placeholder: (context, url) => ShimmerLoading.rect(
                          height: double.infinity,
                          width: double.infinity,
                        ),

                        
                        errorWidget: (context, url, error) =>
                            const Icon(Icons.broken_image),
                      )
                    : const Icon(
                        Icons.image_not_supported), 
              ),
            ),
            SizedBox(
              width: 30,
            ),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${widget.product.name}",
                    style: TextStyle(fontSize: 17, fontFamily: "Lalezar"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  
  Widget _buildInfoRow(String title, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            color: Colors.grey,
            fontFamily: "Lalezar",
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            fontFamily: "Lalezar",
            color: isHighlight ? Constants.primaryColor : Colors.black87,
          ),
        ),
      ],
    );
  }
}
