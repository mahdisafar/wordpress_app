import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/providers/paymentprovider.dart';

import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/verfyaddress/addresses.dart';

import 'package:wordpress_app/utils/extensions.dart';
import '../../../constants/constanst.dart';

class TotalAmoount extends StatelessWidget {
  int? total;

  TotalAmoount({
    super.key,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.12,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 0.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Divider(
                    thickness: 0.5,
                  ),
                  const Text(
                    'جمع کل',
                    style: TextStyle(
                      fontFamily: 'YekanBakh',
                      fontSize: 15.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 15.0,
                            child: Image.asset(
                              'assets/images/PriceUnit-green.png',
                            ),
                          ),
                          const SizedBox(width: 5.0),
                          Text(
                            total!.toString().farsiNumber2,
                            style: const TextStyle(
                              fontFamily: 'Lalezar',
                              color: Constants.primaryColor,
                              fontSize: 20.0,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              InkResponse(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
                  decoration: BoxDecoration(
                    color: Constants.primaryColor,
                    borderRadius: BorderRadius.circular(5.0),
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0.0, 1.1),
                        blurRadius: 5.0,
                        color: Constants.primaryColor.withOpacity(0.3),
                      )
                    ],
                  ),
                  child: InkResponse(
                    onTap: () {
                      context.read<Paymentprovider>().amount = total;
                      AppRouting.goTo(
                          context,
                          Addresses(
                            gotopaying: true,
                          ));
                    },
                    child: const Text(
                      'مرحله بعد',
                      style: TextStyle(
                        fontFamily: 'Lalezar',
                        color: Colors.white,
                        fontSize: 20.0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
