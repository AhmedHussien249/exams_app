import 'package:device_preview/device_preview.dart';
import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(
    DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Exams App',
      theme: ThemeData(),
      routerConfig: AppRouter.router,
    );
  }
}
