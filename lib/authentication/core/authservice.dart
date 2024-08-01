import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../utils/config.dart';

class AuthService {
  Future<String> sendOtp(String phone) async {
    try {
      final dio = Dio();
      dio.options.headers['content-Type'] = 'application/json';
      final response =
          await dio.post('${Config.baseUrl}login/', data: {"phone": phone});
      return response.data['msg'];
    } catch (e) {
      debugPrint('Error $e');
      throw Exception(e.toString());
    }
  }

  Future<String> verifyOtp(String otp) async {
    try {
      final dio = Dio();
      dio.options.headers['content-Type'] = 'application/json';
      final response =
          await dio.post('${Config.baseUrl}verify-otp/', data: {"otp": otp});
      return response.data['access'];
    } catch (e) {
      debugPrint('Error $e');
      throw Exception(e.toString());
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
