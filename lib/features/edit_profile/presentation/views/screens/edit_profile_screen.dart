import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_events.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/get_user_info/get_user_info_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/logout/logout_view_model.dart'; // ✅ تأكد من وجود الـ Import ده
import 'package:exams_app/features/edit_profile/presentation/view_model/update_profile/update_profile_view_model.dart';
import 'package:exams_app/features/edit_profile/presentation/widgets/edit_profile_screen_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              getIt<GetUserInfoViewModel>()..doIntent(GetUserInfoEvent()),
        ),
        BlocProvider(create: (context) => getIt<UpdateProfileViewModel>()),

        BlocProvider(create: (context) => getIt<LogoutViewModel>()),
      ],
      child: Scaffold(
        backgroundColor: ColorsManager.textWhite,
        body: const EditProfileScreenBody(),
      ),
    );
  }
}
