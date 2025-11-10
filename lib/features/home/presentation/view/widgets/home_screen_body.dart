import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/features/home/presentation/view/widgets/browes_by_subject_text.dart';
import 'package:exams_app/features/home/presentation/view/widgets/custom_search.dart';
import 'package:exams_app/features/home/presentation/view/widgets/list_view_items_builder.dart';
import 'package:exams_app/features/home/presentation/view/widgets/logo_text.dart';
import 'package:exams_app/features/home/presentation/view_model/home_events.dart';
import 'package:exams_app/features/home/presentation/view_model/home_states.dart';
import 'package:exams_app/features/home/presentation/view_model/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    final homeViewModel = context.read<HomeViewModel>();
    homeViewModel.doIntent(GetAllSubjectsEvent());
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(8),
            const LogoText(),
            verticalSpace(16),
            CustomSearch(),
            verticalSpace(40),
            const TextBrowseBySubject(),
            verticalSpace(20),
            Expanded(
              child: BlocBuilder<HomeViewModel, HomeStates>(
                builder: (context, state) {
                  if (!(state.getAllSubjectstats?.isLoading ?? false) &&
                      state.getAllSubjectstats?.data != null &&
                      state.getAllSubjectstats!.data!.isNotEmpty) {
                    return ListViewItemsBuilder(
                      subjects: state.getAllSubjectstats!.data ?? [],
                    );
                  } else if (state.getAllSubjectstats?.errorMessage != null &&
                      state.getAllSubjectstats!.errorMessage!.isNotEmpty &&
                      !(state.getAllSubjectstats?.isLoading ?? false)) {
                    return Center(
                      child: Text(
                        state.getAllSubjectstats!.errorMessage!,
                        style: TextStyle(color: Colors.red),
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
    );
  }
}
