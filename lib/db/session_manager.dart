import 'package:wordpress_app/db/secure_storage_db.dart';

import '../models/woocomerce/loginmodal.dart';

class SessionManager {
  static final SessionManager _instance = SessionManager._internal();
  factory SessionManager() => _instance;
  SessionManager._internal();
  Loginmodal? currentUser;
  Future<void> loadUserFromStorage() async {
    currentUser = await SecureStorageDb().getLoginDetails();
  }

  void updateUserInfo(Loginmodal user) {
    currentUser = user;
    print("DEBUG: SessionManager updated. Current ID: ${currentUser?.id}");
  }

  int get currentUserId {
    print(
        "DEBUG: Checking SessionManager.currentUser: ${currentUser?.useremail}");
    print("DEBUG: ID inside currentUser is: ${currentUser?.id}");
    return currentUser?.id ?? 0;
  }

  bool get isLoggedIn => currentUserId != 0;
}
