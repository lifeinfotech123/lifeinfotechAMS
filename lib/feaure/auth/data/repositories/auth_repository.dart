import '../model/admin_login_model.dart';
import '../model/user_login_model.dart';
import '../services/auth_service.dart';


class AuthRepository {
  final AuthService service;
  AuthRepository(this.service);

  /// returns parsed model for user login
  Future<UserLoginModel> loginUser(String email, String password) async {
    final json = await service.post("check-user-login", {
      "email": email,
      "password": password,
    });

    print(json);
    return UserLoginModel.fromJson(json);
  }

  /// returns parsed model for admin login
  Future<AdminLoginModel> loginAdmin(String email, String password) async {
    final json = await service.post("check-login", {
      "email": email,
      "password": password,
    });
    print(json);
    return AdminLoginModel.fromJson(json);
  }
}
