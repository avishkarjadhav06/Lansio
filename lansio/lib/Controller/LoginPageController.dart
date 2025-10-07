import 'package:shared_preferences/shared_preferences.dart';

class Logincontroller {
  String email = "";
  String password = "";
  bool isLoggedIn = false;

  void setSharedPrefData(Map<String, dynamic> obj) async {
    SharedPreferences sharedPreferencesobj =
        await SharedPreferences.getInstance();
    await sharedPreferencesobj.setString('email', obj['email']);
    await sharedPreferencesobj.setString('password', obj['password']);
    await sharedPreferencesobj.setBool('isLoggedIn', obj['loginflag']);
  }

  Future<void> getSharedPrefData() async {
    SharedPreferences sharedPreferencesobj =
        await SharedPreferences.getInstance();

    email = sharedPreferencesobj.getString("email") ?? "";
    password = sharedPreferencesobj.getString("password") ?? "";
    isLoggedIn = sharedPreferencesobj.getBool("isLoggedIn") ?? false;
  }
}
