import 'package:dio/dio.dart';
import '../models/task.dart';
import 'api_config.dart';
import 'token_store.dart';

class TodoApi {
  TodoApi._() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConfig.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await TokenStore.getAccessToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
  }

  static final TodoApi instance = TodoApi._();
  late final Dio _dio;

  Future<String?> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        'login',
        data: FormData.fromMap({
          'username': username,
          'password': password,
        }),
      );
      final token = _extractToken(response.data);
      if (token != null) {
        await TokenStore.saveTokens(accessToken: token);
      }
      return token;
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<String?> register({
    required String username,
    required String password,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'username': username,
        'password': password,
      });
      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(imagePath),
          ),
        );
      }
      final response = await _dio.post('register', data: formData);
      final token = _extractToken(response.data);
      if (token != null) {
        await TokenStore.saveTokens(accessToken: token);
      }
      return token;
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<List<Task>> fetchMyTasks() async {
    try {
      final response = await _dio.get('my_tasks');
      final list = _extractList(response.data);
      return list
          .whereType<Map>()
          .map((item) => Task.fromJson(Map<String, dynamic>.from(item)))
          .toList();
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> createTask({
    required String title,
    required String description,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'title': title,
        'description': description,
      });
      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(imagePath),
          ),
        );
      }
      await _dio.post('new_task', data: formData);
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'title': title,
        'description': description,
      });
      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(imagePath),
          ),
        );
      }
      await _dio.put('tasks/$id', data: formData);
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> deleteTask(int id) async {
    try {
      await _dio.delete('tasks/$id');
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      await _dio.post(
        'change_password',
        data: FormData.fromMap({
          'current_password': currentPassword,
          'new_password': newPassword,
          'new_password_confirm': confirmPassword,
        }),
      );
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> refreshToken() async {
    try {
      final response = await _dio.post('refresh_token');
      final token = _extractToken(response.data);
      if (token != null) {
        await TokenStore.saveTokens(accessToken: token);
      }
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<Map<String, dynamic>> getUserData() async {
    try {
      final response = await _dio.get('get_user_data');
      final data = _extractMap(response.data);
      return data ?? {};
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> updateProfile({
    String? username,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({});
      if (username != null && username.isNotEmpty) {
        formData.fields.add(MapEntry('username', username));
      }
      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'image',
            await MultipartFile.fromFile(imagePath),
          ),
        );
      }
      await _dio.put('update_profile', data: formData);
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  Future<void> deleteUser() async {
    try {
      await _dio.delete('delete_user');
    } catch (error) {
      throw Exception(_readableError(error));
    }
  }

  static String? _extractToken(dynamic data) {
    if (data is Map<String, dynamic>) {
      final directKeys = [
        'access_token',
        'token',
        'access',
        'accessToken',
      ];
      for (final key in directKeys) {
        final value = data[key];
        if (value is String && value.isNotEmpty) return value;
      }
      final nested = data['data'];
      if (nested is Map<String, dynamic>) {
        for (final key in directKeys) {
          final value = nested[key];
          if (value is String && value.isNotEmpty) return value;
        }
      }
    }
    return null;
  }

  static List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map<String, dynamic>) {
      final keys = ['data', 'tasks', 'result', 'items'];
      for (final key in keys) {
        final value = data[key];
        if (value is List) return value;
      }
    }
    return [];
  }

  static Map<String, dynamic>? _extractMap(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['data'] is Map<String, dynamic>) {
        return data['data'] as Map<String, dynamic>;
      }
      return data;
    }
    return null;
  }

  static String _readableError(Object error) {
    if (error is DioException) {
      final data = error.response?.data;
      if (data is Map<String, dynamic>) {
        final message = data['message'] ?? data['error'];
        if (message is String && message.isNotEmpty) return message;
      }
      return error.message ?? 'Request failed';
    }
    return 'Request failed';
  }
}
