import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Exams App',
      theme: ThemeData(),
      routerConfig: AppRouter.router,
    );
  }
}
