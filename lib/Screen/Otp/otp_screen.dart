import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:musicapp/Config/Locales/app_locales.dart';
import 'package:musicapp/Screen/Main/main_screen.dart';
import 'package:musicapp/Service/API/Otp/otp_api.dart';
import 'package:musicapp/Widgets/app_button.dart';
import 'package:musicapp/Widgets/artistic_header.dart';
import 'package:musicapp/main.dart';
import 'package:pinput/pinput.dart';

class OTPScreen extends StatefulWidget {
  final String email;

  const OTPScreen({Key? key, required this.email}) : super(key: key);

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final TextEditingController _pinController = TextEditingController();
  final FocusNode _pinFocusNode = FocusNode();
  bool _isLoading = false;

  @override
  void dispose() {
    _pinController.dispose();
    _pinFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Cấu hình theme cho Pinput
    final defaultPinTheme = PinTheme(
      width: size.width * 0.13,
      height: size.width * 0.13,
      textStyle: TextStyle(
        fontSize: size.width * 0.06,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFF1744), width: 2),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: const Color(0xFFFF1744).withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFF1744)),
      ),
    );

    Future<void> _verifyOTP(String email, String otp) async {
      final otpApi = getIt<OtpApi>();
      try {
        final response = await otpApi.verifyOtp(email: email, otp: otp);

        if (response.statusCode == 200) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MainScreen()),
          );
        }
      } catch (e) {
        print(e);
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              // Back button
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  padding: EdgeInsets.zero,
                ),
              ),

              SizedBox(height: size.height * 0.01),

              // Grid of circular images
              const ArtisticHeader(),

              SizedBox(height: size.height * 0.02),

              // Title
              Text(
                'Verify your account',
                style: TextStyle(
                  fontSize: size.width * 0.07,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              SizedBox(height: size.height * 0.01),

              // Subtitle
              Text(
                'Enter the 6-digit code sent to\nyour email',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size.width * 0.038,
                  color: Colors.white70,
                ),
              ),

              SizedBox(height: size.height * 0.04),

              // Pinput OTP Input
              Pinput(
                controller: _pinController,
                focusNode: _pinFocusNode,
                length: 6,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                submittedPinTheme: submittedPinTheme,
                keyboardType: TextInputType.number,
                onCompleted: (pin) {
                  print("OTP Completed: $pin");
                  // Xử lý verify OTP ở đây
                },
                onChanged: (value) {
                  print("Current OTP: $value");
                },
              ),

              SizedBox(height: size.height * 0.03),

              Stack(
                alignment: Alignment.center,
                children: [
                  AppButton(
                    text: _isLoading ? '' : AppLocale.text_login.tr(),
                    isFilled: true,
                    onPressed: _isLoading
                        ? null
                        : () async {
                            await _verifyOTP(widget.email, _pinController.text);
                          },
                  ),
                  if (_isLoading)
                    const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                ],
              ),
              SizedBox(height: size.height * 0.02),

              // Resend code
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't receive code? ",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: size.width * 0.035,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      print("Resending OTP...");
                    },
                    child: Text(
                      'Resend',
                      style: TextStyle(
                        color: const Color(0xFFFF1744),
                        fontSize: size.width * 0.035,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: size.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
