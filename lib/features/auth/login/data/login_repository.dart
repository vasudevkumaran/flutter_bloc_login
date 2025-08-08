import '../../../../core/api/api_client.dart';

class LoginRepository {
  final ApiClient apiClient = ApiClient();

  Future<Map<String, dynamic>> attemptLogin(String email, String password) {
    return apiClient.login(email, password);
  }
}