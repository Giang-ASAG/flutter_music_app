import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:musicapp/Config/Locales/locales_value.dart';
import 'package:musicapp/Config/Theme/theme_provider.dart';
import 'package:musicapp/Config/Utils/device_info.dart';
import 'package:musicapp/Screen/myapp.dart';
import 'package:musicapp/Service/API/Otp/otp_api.dart';
import 'package:musicapp/Service/API/Otp/otp_api_iml.dart';
import 'package:musicapp/Service/Background/audio_handler.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

void main() async {
  setup();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  fetchAllData();

  runApp(
    EasyLocalization(
      supportedLocales: LocaleValue.supportedLocales,
      path: LocaleValue.pathLocale,
      fallbackLocale: LocaleValue.fallbackLocale,
      child: ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: const MyApp(),
      ),
    ),
  );
}

final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton<OtpApi>(() => OtpApiImpl(getIt<Dio>()));
}

void fetchAllData() async {
  // Chạy song song tất cả các hàm
  final results = await Future.wait([
    DeviceInfo.getDeviceId(),
    DeviceInfo.getDeviceName(),
    DeviceInfo.getDeviceType(),
    DeviceInfo.getOrCreateUUID(),
  ]);

  print("Device ID: ${results[0]}");
  print("getDeviceName: ${results[1]}");
  print("getDeviceType: ${results[2]}");
  print("getOrCreateUUID: ${results[3]}");
}
