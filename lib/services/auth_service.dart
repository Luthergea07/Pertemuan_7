import 'package:dio/dio.dart';
import 'package:myapp/models/user_model.dart';
import 'package:myapp/services/user_session.dart';

class AuthService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );
 
  Future<UserModel> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
          'expiresInMins': 30,
        },
      );
      final user = UserModel.fromJson(response.data);
      UserSession().saveUser(user);
      return user;
    } on DioException catch (e) {
      if (e.response?.statusCode == 400) {
        throw Exception('Username atau password salah.');
      } else if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception('Koneksi timeout. Periksa jaringan Anda.');
      } else {
        throw Exception('Terjadi kesalahan: ${e.message}');
      }
    }
  }
 
  void logout() {
    UserSession().clearSession();
  }
}
