class ZarinpalRequest {
  final String merchantid;
  final int amount;
  final String description;
  final String callbackurl;
  ZarinpalRequest(
      {required this.amount,
      required this.merchantid,
      required this.callbackurl,
      required this.description});
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    data["merchant_id"] = merchantid;
    data["amount"] = amount;
    data["description"] = description;
    data["callback_url"] = callbackurl;
    return data;
  }
}
