import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:musicapp/Service/API/Otp/otp_api.dart';

class OtpApiImpl implements OtpApi {
  Dio dio = Dio();
  OtpApiImpl(Dio dio);

  @override
  Future<Response<dynamic>> sendOtp({required String email}) async {
    var body = {"email": email};
    String url = "https://s1v081lr-8080.asse.devtunnels.ms/api/auth/send-otp";
    try {
      final response = await dio.post(
        url,
        data: jsonEncode(body), // Use the correct variable `body`
        options: Options(
          headers: {
            'Content-Type': 'application/json', // Set header if needed
          },
        ),
      );
      return response; // Return the response
    } catch (e) {
      // Handle exception
      throw Exception('Failed to send OTP: $e');
    }
  }

  @override
  Future<Response<dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    var body = {"email": email, "otp": otp};
    String url =
        "https://s1v081lr-8080.asse.devtunnels.ms/api/auth/verify-otp";
    try {
      final response = await dio.post(
        url,
        data: jsonEncode(body), // Use the correct variable `body`
        options: Options(
          headers: {
            'Content-Type': 'application/json', // Set header if needed
          },
        ),
      );
      return response; // Return the response
    } catch (e) {
      // Handle exception
      throw Exception('Failed to send OTP: $e');
    }
  }
}
