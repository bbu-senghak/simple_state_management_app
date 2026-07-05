import '../models/login/login_request.dart';
import '../models/login/login_response.dart';
import '../models/login/register_request.dart';

abstract class AuthService {
  Future<LoginResponse> login(LoginRequest bodyRequest);
  Future<Map<String, dynamic>> register(RegisterRequest bodyRequest);
}
