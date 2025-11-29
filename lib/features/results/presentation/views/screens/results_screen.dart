import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/app_strings.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/view_model/results_events.dart';
import 'package:exams_app/features/results/presentation/view_model/results_states.dart';
import 'package:exams_app/features/results/presentation/view_model/results_view_model.dart';
import 'package:exams_app/features/results/presentation/views/widgets/result_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<ResultsViewModel>()..doIntent(GetHistoryResultsEvent()),
      child: Scaffold(
        backgroundColor: ColorsManager.textWhite,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  verticalSpace(context, 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      AppStrings.results,
                      style: TextStyles.font20Black(context),
                    ),
                  ),
                  verticalSpace(context, 40),
                  Expanded(
                    child: BlocBuilder<ResultsViewModel, ResultsStates>(
                      builder: (context, state) {
                        final resultsState = state.resultsState;

                        if (resultsState?.isLoading ?? false) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (resultsState?.errorMessage != null) {
                          return Center(
                            child: Text(
                              resultsState!.errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          );
                        }

                        if (resultsState?.data == null ||
                            resultsState!.data!.isEmpty) {
                          return Center(
                            child: Text(
                              AppStrings.noExamsTakenYet,
                              style: TextStyles.font16Black(context),
                            ),
                          );
                        }

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: ListView.separated(
                            itemCount: resultsState.data!.length,
                            separatorBuilder: (context, index) =>
                                verticalSpace(context, 16),
                            itemBuilder: (context, index) {
                              final result = resultsState.data![index];
                              return ResultCardItem(result: result);
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
