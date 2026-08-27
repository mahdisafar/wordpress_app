import 'dart:convert';

class Loginmodal {
  String? useremail;
  String? password;
  String? token;
  String? usernicename;
  String? userdisplayname;
  int? id;

  Loginmodal({
    this.usernicename,
    this.password,
    this.token,
    this.userdisplayname,
    this.useremail,
    this.id,
  });

  Loginmodal.fromJson(Map<String, dynamic> json) {
    token = json["token"];
    useremail = json["user_email"];
    usernicename = json["user_nicename"];
    userdisplayname = json["user_display_name"];

    // اگر توکن وجود داشت، آی‌دی را از داخلش بیرون می‌کشیم
    if (token != null) {
      id = _extractIdFromToken(token!);
    }

    // اگر در خود جیسون هم بود (برای اطمینان)
    if (id == null && json["id"] != null) {
      id = int.tryParse(json["id"].toString());
    }
  }

  // متد جادویی برای باز کردن توکن JWT و خواندن ID
  int? _extractIdFromToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      // بخش دوم توکن حاوی دیتا است (Payload)
      final payload = parts[1];
      // دیکود کردن Base64
      String normalizedPayload = base64Url.normalize(payload);
      String decoded = utf8.decode(base64Url.decode(normalizedPayload));
      Map<String, dynamic> data = json.decode(decoded);

      // با توجه به پرینت شما: data -> user -> id
      if (data.containsKey('data') && data['data'].containsKey('user')) {
        return int.tryParse(data['data']['user']['id'].toString());
      }
      return null;
    } catch (e) {
      print("Error decoding token: $e");
      return null;
    }
  }

  // در فایل loginmodal.dart
  Map<String, dynamic> toJson() {
    return {
      "username": useremail, // پلاگین JWT به کلمه username نیاز دارد
      "password": password,
    };
  }

  Map<String, dynamic> toFullJson() {
    return {
      "token": token,
      "user_email": useremail,
      "user_nicename": usernicename,
      "user_display_name": userdisplayname,
      "id": id, // این همان فیلدی است که گم می‌شود!
    };
  }
}
