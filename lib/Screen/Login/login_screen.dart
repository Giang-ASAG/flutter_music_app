import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:musicapp/Config/Locales/app_locales.dart';
import 'package:musicapp/Screen/Otp/otp_screen.dart';
import 'package:musicapp/Service/API/Otp/otp_api.dart';
import 'package:musicapp/Widgets/app_button.dart';
import 'package:musicapp/Widgets/artistic_header.dart';
import 'package:musicapp/Widgets/notify_helper.dart';
import 'package:musicapp/main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false; // 👈 thêm dòng này
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendOTP(String email) async {
    final otpApi = getIt<OtpApi>();
    try {
      final response = await otpApi.sendOtp(email: email);
      if (response.statusCode == 200) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => OTPScreen(email: email)),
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

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Lấy theme hiện tại để sử dụng màu sắc động
    final theme = Theme.of(context);

    return Scaffold(
      // backgroundColor sẽ tự lấy từ scaffoldBackgroundColor của theme
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              SizedBox(height: size.height * 0.02),
              const IgnorePointer(ignoring: true, child: ArtisticHeader()),
              SizedBox(height: size.height * 0.02),

              // Title - Sử dụng style từ theme
              Text(
                'Millions of songs.',
                style: theme.textTheme.displayLarge?.copyWith(
                  fontSize: size.width * 0.07,
                ),
              ),

              SizedBox(height: size.height * 0.03),

              // Email Input Field
              Form(
                key: _formKey,
                child: TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  // Màu chữ tự động thay đổi theo Theme
                  style: TextStyle(color: theme.textTheme.bodyLarge?.color),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email không được để trống';
                    }
                    return null;
                  },
                  // decoration sẽ tự lấy từ inputDecorationTheme bạn đã định nghĩa ở ThemeData
                  decoration: InputDecoration(
                    hintText: AppLocale.text_email.tr(),
                    // Nếu muốn ghi đè màu cụ thể từ theme thì dùng theme.hintColor
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.03),

              // Sign up / Login button
              Stack(
                alignment: Alignment.center,
                children: [
                  AppButton(
                    text: _isLoading ? '' : AppLocale.text_login.tr(),
                    isFilled: true,
                    onPressed: _isLoading
                        ? null
                        : () async {
                            if (_formKey.currentState!.validate()) {
                              setState(() => _isLoading = true);
                              await _sendOTP(_emailController.text);
                            }
                          },
                  ),
                  if (_isLoading)
                    CircularProgressIndicator(
                      strokeWidth: 2,
                      // Màu loading quay theo màu chữ của button trong theme
                      valueColor: AlwaysStoppedAnimation<Color>(
                        theme.elevatedButtonTheme.style?.foregroundColor
                                ?.resolve({}) ??
                            Colors.white,
                      ),
                    ),
                ],
              ),

              Center(
                child: TextButton(
                  onPressed: () {
                    // NotificationOverlay.show(
                    //   context,
                    //   message: "Chuyển sang đăng ký",
                    //   onCancel: () {},
                    //   onConfirm: () {},
                    // );
                  },
                  child: Text(
                    'Bạn chưa có tài khoản? Đăng ký ngay',
                    style: TextStyle(
                      // Lấy màu từ bodyMedium hoặc primaryColor để nổi bật
                      color: theme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
