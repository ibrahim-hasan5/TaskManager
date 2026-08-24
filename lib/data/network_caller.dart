import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:taskmanagement/data/auth_utility.dart';
import 'package:taskmanagement/main.dart';

class NetworkResponse {
  final bool isSuccess;
  final int statusCode;
  final dynamic body;
  final String? errorMessage;

  NetworkResponse(this.isSuccess, this.statusCode, this.body, {this.errorMessage});
}

class NetworkCaller {
  static Future<NetworkResponse> getRequest(String url) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'token': AuthUtility.token ?? '',
        },
      );
      if (response.statusCode == 200) {
        return NetworkResponse(
            true, response.statusCode, jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        gotoLogin();
        return NetworkResponse(false, response.statusCode, null);
      } else {
        return NetworkResponse(false, response.statusCode, null);
      }
    } catch (e) {
      return NetworkResponse(false, -1, null, errorMessage: e.toString());
    }
  }

  static Future<NetworkResponse> postRequest(String url, Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'token': AuthUtility.token ?? '',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        return NetworkResponse(
            true, response.statusCode, jsonDecode(response.body));
      } else if (response.statusCode == 401) {
        gotoLogin();
        return NetworkResponse(false, response.statusCode, null, errorMessage: 'Unauthorized');
      } else {
        return NetworkResponse(false, response.statusCode, null, errorMessage: 'Server Error ${response.statusCode}');
      }
    } catch (e) {
      return NetworkResponse(false, -1, null, errorMessage: e.toString());
    }
  }

  static void gotoLogin() async {
    await AuthUtility.clearUserInfo();
    navigatorKey.currentState!.pushNamedAndRemoveUntil('/login', (route) => false);
  }
}
