import 'package:exams_app/features/exam_tab/presentation/view_model/exams_view_model.dart';
import 'package:exams_app/features/exam_tab/presentation/views/widgets/exam_tap_view_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/app_router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) => BlocProvider(
        create: (context) => getIt<ExamsViewModel>(),
        child: MaterialApp.router(
          title: 'Exams App',
          theme: ThemeData(),
          routerConfig: AppRouter.router,
        ),
      ),
    );
  }
}
