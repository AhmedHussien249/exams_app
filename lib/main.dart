import 'package:exams_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // حط الـ design size بتاع الفيجما
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Exams App',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          home: child, // أو الـ home screen بتاعك
        );
      },
      child: const HomeScreen(), // حط الـ screen الأولى هنا
    );
  }
}