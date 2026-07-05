import 'dart:convert';
import 'package:http/http.dart' as http_client;
import '../models/login/login_request.dart';
import '../models/login/login_response.dart';
import '../models/login/register_request.dart';
import 'auth_service.dart';
import '../../constants/constant_uri.dart';

class AuthServiceImpl extends AuthService {
  @override
  Future<LoginResponse> login(LoginRequest bodyRequest) async {
    LoginResponse loginResponse = LoginResponse();
    Map<String, String> headers = {"Content-Type": "application/json"};
    var url = Uri.parse(ConstantUri.loginUri);
    try {
      var response = await http_client
          .post(
            url,
            body: jsonEncode(bodyRequest.toJson()),
            headers: headers,
          )
          .timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
        return loginResponse;
      }
    } catch (_) {
      return loginResponse;
    }
    return loginResponse;
  }

  @override
  Future<Map<String, dynamic>> register(RegisterRequest bodyRequest) async {
    Map<String, String> headers = {"Content-Type": "application/json"};
    var url = Uri.parse(ConstantUri.registerUri);
    try {
      var response = await http_client
          .post(
            url,
            body: jsonEncode(bodyRequest.toJson()),
            headers: headers,
          )
          .timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {"success": true};
      } else {
        String errorMessage = "Server error: ${response.statusCode}";
        try {
          var body = jsonDecode(response.body);
          errorMessage = body['message'] ?? body['error'] ?? errorMessage;
        } catch (_) {}
        return {"success": false, "message": errorMessage};
      }
    } catch (e) {
      return {"success": false, "message": "Connection error: $e"};
    }
  }
}
