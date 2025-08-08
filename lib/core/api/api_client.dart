import 'dart:async';

class ApiClient {
  // Mocks a successful login API call
  Future<Map<String, dynamic>> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'test@test.com' && password == 'password') {
      return {'success': true, 'token': 'fake_auth_token', 'userId': '123'};
    } else {
      return {'success': false, 'error': 'Invalid credentials'};
    }
  }

  // Mocks fetching dashboard data
  Future<Map<String, dynamic>> getDashboardData(String token) async {
    await Future.delayed(const Duration(seconds: 1));
    if (token == 'fake_auth_token') {
      return {'success': true, 'data': 'Welcome to your dashboard!'};
    } else {
      return {'success': false, 'error': 'Unauthorized'};
    }
  }
}