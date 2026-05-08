import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/api_response.dart';

class ApiClient {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 30);

  // Generic GET request
  static Future<ApiResponse<T>> get<T>(
    String endpoint, {
    Map<String, String>? headers,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      final response = await http.get(url, headers: headers).timeout(_timeout);

      return _handleResponse<T>(response, fromJson);
    } on SocketException catch (e) {
      _logError('SocketException: $e');
      return ApiResponse.error('Tidak ada koneksi internet.');
    } on TimeoutException catch (e) {
      _logError('TimeoutException: $e');
      return ApiResponse.error('Server tidak merespons.');
    } on http.ClientException catch (e) {
      _logError('ClientException: $e');
      return ApiResponse.error('Tidak dapat terhubung ke server. Periksa URL.');
    } on FormatException catch (e) {
      _logError('FormatException: $e');
      return ApiResponse.error('Response server tidak valid.');
    } catch (e) {
      _logError('Unexpected error: $e');
      return ApiResponse.error('Terjadi kesalahan tidak terduga.');
    }
  }

  // Generic POST request
  static Future<ApiResponse<T>> post<T>(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      final response = await http
          .post(
            url,
            headers: headers,
            body: body != null ? json.encode(body) : null,
          )
          .timeout(_timeout);

      return _handleResponse<T>(response, fromJson);
    } on SocketException catch (e) {
      _logError('SocketException: $e');
      return ApiResponse.error('Tidak ada koneksi internet.');
    } on TimeoutException catch (e) {
      _logError('TimeoutException: $e');
      return ApiResponse.error('Server tidak merespons.');
    } on http.ClientException catch (e) {
      _logError('ClientException: $e');
      return ApiResponse.error('Tidak dapat terhubung ke server. Periksa URL.');
    } on FormatException catch (e) {
      _logError('FormatException: $e');
      return ApiResponse.error('Response server tidak valid.');
    } catch (e) {
      _logError('Unexpected error: $e');
      return ApiResponse.error('Terjadi kesalahan tidak terduga.');
    }
  }

  // Generic PUT request
  static Future<ApiResponse<T>> put<T>(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    T Function(Map<String, dynamic>)? fromJson,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl$endpoint');
      final response = await http
          .put(
            url,
            headers: headers,
            body: body != null ? json.encode(body) : null,
          )
          .timeout(_timeout);

      return _handleResponse<T>(response, fromJson);
    } on SocketException catch (e) {
      _logError('SocketException: $e');
      return ApiResponse.error('Tidak ada koneksi internet.');
    } on TimeoutException catch (e) {
      _logError('TimeoutException: $e');
      return ApiResponse.error('Server tidak merespons.');
    } on http.ClientException catch (e) {
      _logError('ClientException: $e');
      return ApiResponse.error('Tidak dapat terhubung ke server. Periksa URL.');
    } on FormatException catch (e) {
      _logError('FormatException: $e');
      return ApiResponse.error('Response server tidak valid.');
    } catch (e) {
      _logError('Unexpected error: $e');
      return ApiResponse.error('Terjadi kesalahan tidak terduga.');
    }
  }

  // Handle HTTP response
  static ApiResponse<T> _handleResponse<T>(
    http.Response response,
    T Function(Map<String, dynamic>)? fromJson,
  ) {
    try {
      final statusCode = response.statusCode;
      final responseBody = response.body;

      _logResponse(statusCode, responseBody);

      if (statusCode >= 200 && statusCode < 300) {
        // Success
        if (responseBody.isEmpty) {
          return ApiResponse.success(null as T, 'Success');
        }

        final Map<String, dynamic> data = json.decode(responseBody);

        if (fromJson != null) {
          final parsedData = fromJson(data);
          return ApiResponse.success(parsedData, 'Success');
        }

        return ApiResponse.success(data as T, 'Success');
      } else {
        // Error based on status code
        String errorMessage = _getErrorMessageFromStatusCode(statusCode);

        if (responseBody.isNotEmpty) {
          try {
            final Map<String, dynamic> errorData = json.decode(responseBody);
            if (errorData.containsKey('message')) {
              errorMessage = errorData['message'];
            }
          } catch (e) {
            // Ignore JSON parsing error for error response
          }
        }

        return ApiResponse.error(errorMessage);
      }
    } catch (e) {
      _logError('Response parsing error: $e');
      return ApiResponse.error('Gagal memproses respons dari server.');
    }
  }

  // Get user-friendly error message from status code
  static String _getErrorMessageFromStatusCode(int statusCode) {
    switch (statusCode) {
      case 400:
        return 'Data tidak valid. Periksa kembali input Anda.';
      case 401:
        return 'Akses ditolak.';
      case 403:
        return 'Anda tidak memiliki izin untuk melakukan tindakan ini.';
      case 404:
        return 'Data tidak ditemukan.';
      case 409:
        return 'Konflik data. Data mungkin sudah ada.';
      case 422:
        return 'Data tidak valid. Periksa kembali input Anda.';
      case 429:
        return 'Terlalu banyak permintaan. Coba lagi nanti.';
      case 500:
        return 'Terjadi kesalahan di server.';
      case 502:
        return 'Gateway error. Coba lagi nanti.';
      case 503:
        return 'Layanan tidak tersedia. Coba lagi nanti.';
      case 504:
        return 'Gateway timeout. Coba lagi nanti.';
      default:
        return 'Terjadi kesalahan server (${statusCode}). Coba lagi nanti.';
    }
  }

  // Logging helpers
  static void _logError(String message) {
    print('🚨 API ERROR: $message');
  }

  static void _logResponse(int statusCode, String body) {
    print(
        '📡 API RESPONSE: Status $statusCode, Body: ${body.length > 200 ? '${body.substring(0, 200)}...' : body}');
  }

  // Convenience methods for auth
  static Future<ApiResponse<Map<String, dynamic>>> loginUser(
    String email,
    String password,
  ) async {
    return post<Map<String, dynamic>>(
      '/posts',
      headers: {'Content-Type': 'application/json'},
      body: {
        'email': email,
        'password': password,
      },
    );
  }

  static Future<ApiResponse<Map<String, dynamic>>> registerUser(
    Map<String, dynamic> userData,
  ) async {
    return post<Map<String, dynamic>>(
      '/posts',
      headers: {'Content-Type': 'application/json'},
      body: userData,
    );
  }
}
