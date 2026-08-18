import '../model/auth_models.dart';
import '../services/auth_service.dart';

class AuthRepository {
  final AuthService service;
  
  AuthRepository(this.service);

  Future<LoginResponse> login(String email, String password) async {
    final Map<String, dynamic> response = await service.postUnauth("auth/login", {
      "email": email,
      "password": password,
    });
    return LoginResponse.fromJson(response);
  }

  Future<ProfileResponse> getProfile(String token) async {
    final Map<String, dynamic> response = await service.getWithToken("auth/profile", token);
    return ProfileResponse.fromJson(response);
  }

  Future<void> logout(String token) async {
    await service.postWithToken("auth/logout", {}, token);
  }
}
