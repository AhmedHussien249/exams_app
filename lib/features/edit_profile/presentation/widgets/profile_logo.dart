import 'dart:io';

import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/features/edit_profile/presentation/view_model/profie_image/profile_image_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class ProfileLogo extends StatelessWidget {
  final String userId;

  const ProfileLogo({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<ProfileImageViewModel>()
            ..doIntent(LoadSavedImageEvent(userId: userId)),
      child: BlocBuilder<ProfileImageViewModel, ProfileImageStates>(
        builder: (context, state) {
          final imageState = state.profileImageState;

          ImageProvider? imageProvider;
          if (imageState?.data != null) {
            imageProvider = FileImage(File(imageState!.data!));
          }

          return GestureDetector(
            onTap: () => _showImagePickerBottomSheet(context, userId),
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: imageProvider,
                  child: imageProvider == null
                      ? const Icon(Icons.person, size: 50, color: Colors.grey)
                      : null,
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.blue,
                    size: 20,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showImagePickerBottomSheet(BuildContext context, String userId) {
    // We need to capture the cubit from the context BEFORE showing the bottom sheet
    // because the bottom sheet is in a different context tree.
    final cubit = context.read<ProfileImageViewModel>();

    showModalBottomSheet(
      context: context,
      builder: (bottomSheetContext) {
        // We wrap the bottom sheet content in BlocProvider.value to make the cubit available
        return BlocProvider.value(
          value: cubit,
          child: Container(
            padding: const EdgeInsets.all(16),
            height: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Change Profile Picture",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildOption(
                      bottomSheetContext,
                      icon: Icons.camera_alt,
                      label: "Camera",
                      onTap: () {
                        cubit.doIntent(
                          PickImageEvent(
                            source: ImageSource.camera,
                            userId: userId,
                          ),
                        );
                        Navigator.pop(bottomSheetContext);
                      },
                    ),
                    _buildOption(
                      bottomSheetContext,
                      icon: Icons.photo_library,
                      label: "Gallery",
                      onTap: () {
                        cubit.doIntent(
                          PickImageEvent(
                            source: ImageSource.gallery,
                            userId: userId,
                          ),
                        );
                        Navigator.pop(bottomSheetContext);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.blue),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}
