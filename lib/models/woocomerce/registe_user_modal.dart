class CustomerModal {
  String? firstname;
  String? lastname;
  String? email;
  String? password;
  CustomerModal({this.firstname, this.lastname, this.email, this.password});

  Map<String, dynamic> tojson() {
    Map<String, dynamic> json = {};
    json.addAll({
      "email": email, // حتماً باید با حروف کوچک باشد
      "first_name": firstname,
      "last_name": lastname,
      "password": password,
    });
    return json;
  }
}
