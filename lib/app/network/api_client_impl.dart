import 'dart:convert';

import 'package:simple_state_management_app/app/models/login/LoginRequest.dart';
import 'package:simple_state_management_app/app/models/login/LoginResponse.dart';
import 'package:simple_state_management_app/app/network/api_client.dart';
import 'package:http/http.dart' as httpClient;
import 'package:simple_state_management_app/constants/constant_uri.dart';

class ApiClientImpl extends ApiClient {
  @override
  Future<LoginResponse> login(LoginRequest bodyRequest) async {
    LoginResponse loginResponse = LoginResponse();
    // Header
    Map<String, String> headers = {"Content-Type": "application/json"};
    // URL
    var url = Uri.parse(ConstantUri.loginUri);
    // Call to API
    var response = await httpClient.post(
      url,
      body: jsonEncode(bodyRequest.toJson()),
      headers: headers,
    );
    // Validate http status
    if (response.statusCode == 200) {
      // Mapping
      loginResponse = LoginResponse.fromJson(jsonDecode(response.body));
      return loginResponse;
    }
    return loginResponse;
  }
}
