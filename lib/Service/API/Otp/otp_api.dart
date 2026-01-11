import 'package:dio/dio.dart';

abstract class OtpApi {
  Future<Response> sendOtp({
    required String email,
  });

  Future<Response> verifyOtp({
    required String email,
    required String otp,
  });
}
