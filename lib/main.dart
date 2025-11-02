import 'package:exams_app/core/app_router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'config/di/di.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
 await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
  return ScreenUtilInit(
      designSize: const Size(375, 812), // حط المقاس الأساسي لتصميمك
      minTextAdapt: true,
      builder: (context, child) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Exams App',
      theme: ThemeData(
       
      ),
      routerConfig: AppRouter.router,
    );
  });
}
}
