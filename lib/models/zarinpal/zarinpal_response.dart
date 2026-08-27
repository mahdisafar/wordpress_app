class ZarinpalResponse {
  final ZarinpalData? data;
  final List<dynamic>? errors;

  ZarinpalResponse({this.data, this.errors});

  factory ZarinpalResponse.fromJson(Map<String, dynamic> json) {
    // حل باگ معروف زرین‌پال: اگر دیتا لیست خالی بود، آن را null در نظر بگیر
    ZarinpalData? parsedData;
    if (json["data"] != null && json["data"] is Map<String, dynamic>) {
      parsedData = ZarinpalData.fromJson(json["data"]);
    }

    return ZarinpalResponse(
      data: parsedData,
      // اطمینان از اینکه errors حتما یک لیست است
      errors: json["errors"] is List ? json["errors"] : [],
    );
  }
}

class ZarinpalData {
  final int? code;
  final String? message;

  final String? authority;

  // فیلدهای مخصوص مرحله دوم (اعتبارسنجی یا Verify)
  final int? refId; // شماره پیگیری (بسیار مهم)
  final String? cardPan; // شماره کارت ماسک شده مثل 502229******5995
  final String? cardHash;
  final String? feeType;
  final int? fee;

  ZarinpalData({
    this.code,
    this.message,
    this.authority,
    this.refId,
    this.cardPan,
    this.cardHash,
    this.feeType,
    this.fee,
  });

  factory ZarinpalData.fromJson(Map<String, dynamic> json) {
    return ZarinpalData(
      code: json["code"],
      message: json["message"],
      authority: json["authority"],
      refId: json["ref_id"],
      cardPan: json["card_pan"],
      cardHash: json["card_hash"],
      feeType: json["fee_type"],
      fee: json["fee"],
    );
  }
}
