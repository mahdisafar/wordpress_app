import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wordpress_app/models/woocomerce/customer_details_model.dart';
import 'package:wordpress_app/providers/shopprovider.dart';
import 'package:wordpress_app/routs/approuting.dart';
import 'package:wordpress_app/ui/verfyaddress/verfy_page.dart';
import 'package:wordpress_app/utils/customsnackbar.dart';
import 'package:wordpress_app/utils/extensions.dart';
import '../constants/constanst.dart';

class Customboxaddress extends StatefulWidget {
  final CustomerDetailsModel addresseDetals;
  final bool isdefault;
  final void Function() remove;

  const Customboxaddress({
    super.key,
    required this.addresseDetals,
    required this.remove,
    required this.isdefault,
  });

  @override
  State<Customboxaddress> createState() => _CustomboxaddressState();
}

class _CustomboxaddressState extends State<Customboxaddress> {
  @override
  Widget build(BuildContext context) {
    final shipping = widget.addresseDetals.shipping;

    return InkResponse(
      onTap: () {
        context.read<Shopprovider>().defaultAddresse = widget.addresseDetals;

        CustomSnackBar.show(context, "آدرس پیش‌فرض انتخاب شد", false);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: Constants.boxColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.isdefault
                ? Constants.purpleColor
                : Constants.primaryColor.withOpacity(0.5),
            width: widget.isdefault ? 2 : 0.1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.location_on_rounded,
                  color: widget.isdefault
                      ? Constants.purpleColor
                      : Constants.primaryColor,
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${shipping?.city ?? 'شهر نامشخص'}، ${shipping?.address1 ?? 'آدرس ثبت نشده'} ${shipping?.address2 ?? ''}",
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          fontFamily: "IranYekan",
                          color: Constants.blackColor,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "کد پستی: ${shipping?.postCode ?? '----'}".farsiNumber,
                        style: TextStyle(
                          fontSize: 13,
                          fontFamily: "IranYekan",
                          color: Constants.blackColor.withOpacity(0.7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "گیرنده: ${shipping?.firstName ?? 'بدون'} ${shipping?.lastName ?? 'نام'} | ${shipping?.phone ?? 'بدون شماره'}"
                            .farsiNumber,
                        style: TextStyle(
                          fontSize: 13,
                          fontFamily: "IranYekan",
                          color: Constants.blackColor.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  alignment: Alignment.topLeft,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => _showOptions(context),
                  icon: Icon(
                    Icons.more_vert,
                    size: 24,
                    color: widget.isdefault
                        ? Constants.purpleColor
                        : Constants.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.edit, color: Colors.blue),
                  title: const Text("ویرایش آدرس",
                      style: TextStyle(fontFamily: "IranYekan")),
                  onTap: () {
                    Navigator.pop(context);
                    AppRouting.goTo(
                      context,
                      VerfyPage(
                        updateaddress: true,
                        gotopaying: false,
                        customerDetailsModel: widget.addresseDetals,
                      ),
                    );
                  },
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: const Text(
                    "حذف آدرس",
                    style:
                        TextStyle(fontFamily: "IranYekan", color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    widget.remove();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
