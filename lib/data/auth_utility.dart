import 'package:shared_preferences/shared_preferences.dart';

class AuthUtility {
  static AuthUtility._();
  
  static String? token;
  static String? email;

  static Future<void> saveUserInfo(String t, String e) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString('token', t);
    await sharedPrefs.setString('email', e);
    token = t;
    email = e;
  }

  static Future<void> updateUserInfo(String e) async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.setString('email', e);
    email = e;
  }

  static Future<bool> checkIfUserLoggedIn() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    token = sharedPrefs.getString('token');
    email = sharedPrefs.getString('email');
    return token != null;
  }

  static Future<void> clearUserInfo() async {
    SharedPreferences sharedPrefs = await SharedPreferences.getInstance();
    await sharedPrefs.clear();
    token = null;
    email = null;
  }
}
