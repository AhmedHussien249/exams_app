import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/home/presentation/views/widgets/browes_by_subject_text.dart';
import 'package:exams_app/features/home/presentation/views/widgets/custom_search.dart';
import 'package:exams_app/features/home/presentation/views/widgets/list_view_items_builder.dart';
import 'package:exams_app/features/home/presentation/views/widgets/logo_text.dart';
import 'package:exams_app/features/home/presentation/view_model/home_states.dart';
import 'package:exams_app/features/home/presentation/view_model/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    // final homeViewModel = context.read<HomeViewModel>();
    // homeViewModel.doIntent(GetAllSubjectsEvent());
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                verticalSpace(context, 8),
                const LogoText(),
                verticalSpace(context, 16),
                const CustomSearch(),
                verticalSpace(context, 40),
                const TextBrowseBySubject(),
                verticalSpace(context, 20),
                Expanded(
                  child: BlocBuilder<HomeViewModel, HomeStates>(
                    builder: (context, state) {
                      if (!(state.getAllSubjectstats?.isLoading ?? false) &&
                          state.getAllSubjectstats?.data != null &&
                          state.getAllSubjectstats!.data!.isNotEmpty) {
                        return ListViewItemsBuilder(
                          subjects: state.getAllSubjectstats!.data ?? [],
                        );
                      } else if (state.getAllSubjectstats?.errorMessage !=
                              null &&
                          state.getAllSubjectstats!.errorMessage!.isNotEmpty &&
                          !(state.getAllSubjectstats?.isLoading ?? false)) {
                        return Center(
                          child: Text(
                            state.getAllSubjectstats!.errorMessage!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      } else {
                        return Skeletonizer(
                          child: ListView.builder(
                            itemCount: 6,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Container(
                                  height: 85,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
