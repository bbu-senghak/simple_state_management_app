import 'package:simple_state_management_app/app/models/login/LoginRequest.dart';
import 'package:simple_state_management_app/app/models/login/LoginResponse.dart';

abstract class ApiClient{
  Future<LoginResponse> login(LoginRequest bodyRequest);
}