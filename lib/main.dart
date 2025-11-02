import 'package:exams_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
    minTextAdapt: true,
      builder: (context, child) =>
       MaterialApp.router(
        title: 'Exams App',
        theme: ThemeData(
         
        ),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
