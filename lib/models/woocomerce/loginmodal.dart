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

    
    if (token != null) {
      id = _extractIdFromToken(token!);
    }

    
    if (id == null && json["id"] != null) {
      id = int.tryParse(json["id"].toString());
    }
  }

  
  int? _extractIdFromToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;

      
      final payload = parts[1];
      
      String normalizedPayload = base64Url.normalize(payload);
      String decoded = utf8.decode(base64Url.decode(normalizedPayload));
      Map<String, dynamic> data = json.decode(decoded);

      
      if (data.containsKey('data') && data['data'].containsKey('user')) {
        return int.tryParse(data['data']['user']['id'].toString());
      }
      return null;
    } catch (e) {
      print("Error decoding token: $e");
      return null;
    }
  }

  
  Map<String, dynamic> toJson() {
    return {
      "username": useremail, 
      "password": password,
    };
  }

  Map<String, dynamic> toFullJson() {
    return {
      "token": token,
      "user_email": useremail,
      "user_nicename": usernicename,
      "user_display_name": userdisplayname,
      "id": id, 
    };
  }
}
