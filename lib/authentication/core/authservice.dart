import 'package:flutter/material.dart';

import '../../core/network/api_client.dart';

class AuthService {
  AuthService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  final ApiClient _apiClient;

  Future<String> sendOtp(String phone) async {
    try {
      final response = await _apiClient.post(
        'login/',
        data: <String, dynamic>{'phone': phone},
        authRequired: false,
        retryCount: 1,
      );
      return (response['msg'] as String?) ?? 'OTP sent';
    } on ApiException catch (e) {
      debugPrint('Auth sendOtp failed: ${e.message}');
      rethrow;
    } catch (_) {
      throw const ApiException(message: 'Unable to send OTP right now.');
    }
  }

  Future<String> verifyOtp(String otp) async {
    try {
      final response = await _apiClient.post(
        'verify-otp/',
        data: <String, dynamic>{'otp': otp},
        authRequired: false,
        retryCount: 1,
      );
      final token = response['access'] as String?;
      if (token == null || token.isEmpty) {
        throw const ApiException(message: 'Invalid verification response.');
      }
      return token;
    } on ApiException catch (e) {
      debugPrint('Auth verifyOtp failed: ${e.message}');
      rethrow;
    } catch (_) {
      throw const ApiException(message: 'Unable to verify OTP.');
    }
  }
  // Future<String> getlogininfo(String userid) async {
  //   try {
  //     final dio = Dio();
  //     final response = await dio.get('https://ts-card-app-server.onrender.com/dev/api/user/signin/$userid');
  //     return response.data['token'];
  //   } catch (e) {
  //     debugPrint('Error $e');
  //     throw Exception(e.toString());
  //   }
  // }
  // Future<String> signup(String userid, String username, String phone) async {
  //   try {
  //     final dio = Dio();

  //     final response = await dio.post(
  //       data: {
  //       'userId': userid,
  //       "username": username,
  //       "phoneNumber": phone,
  //       "dpUrl": "",
  //       "followers": 0,
  //       "savedCards": [],
  //       "email": "",
  //       "userInterests": ["sports", "technology", "travel"],
  //       "deleted": false,
  //       "firebaseDeviceTokens": ["firebase_token"],
  //     },
  //     'https://ts-card-app-server.onrender.com/dev/api/user/signUp');
  //     return response.data['token'];
  //   } catch (e) {
  //     debugPrint('Error $e');
  //     return e.toString();
  //   }
  // }
}
