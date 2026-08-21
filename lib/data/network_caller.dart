import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:taskmanagement/data/auth_utility.dart';

class NetworkResponse {
  final bool isSuccess;
  final int statusCode;
  final dynamic body;

  NetworkResponse(this.isSuccess, this.statusCode, this.body);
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
      return NetworkResponse(false, -1, null);
    }
  }

  static Future<NetworkResponse> postRequest(String url, Map<String, dynamic> body) async {
    try {
      print('=== API POST REQUEST ===');
      print('URL: $url');
      print('BODY: $body');
      
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'token': AuthUtility.token ?? '',
        },
        body: jsonEncode(body),
      );
      
      print('STATUS CODE: ${response.statusCode}');
      print('RESPONSE BODY: ${response.body}');
      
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
      print('API ERROR: $e');
      return NetworkResponse(false, -1, null);
    }
  }

  static void gotoLogin() async {
    await AuthUtility.clearUserInfo();
    Get.offAllNamed('/login');
  }
}
