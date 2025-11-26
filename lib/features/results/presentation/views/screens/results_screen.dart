import 'package:exams_app/config/di/di.dart';
import 'package:exams_app/core/helpers/spacing.dart';
import 'package:exams_app/core/theming/colors_manger.dart';
import 'package:exams_app/core/theming/styles.dart';
import 'package:exams_app/features/results/presentation/view_model/results_cubit.dart';
import 'package:exams_app/features/results/presentation/views/widgets/result_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ResultsCubit>()..getResults(),
      child: Scaffold(
        backgroundColor: ColorsManager.textWhite,
        appBar: AppBar(
          title: Text('Results', style: TextStyles.font20Black),
          backgroundColor: ColorsManager.textWhite,
          elevation: 0,
          centerTitle: true,
        ),
        body: BlocBuilder<ResultsCubit, ResultsState>(
          builder: (context, state) {
            if (state is ResultsEmpty) {
              return const Center(child: Text("No exams taken yet."));
            } else if (state is ResultsLoaded) {
              return Padding(
                padding: EdgeInsets.all(16.w),
                child: ListView.separated(
                  itemCount: state.results.length,
                  separatorBuilder: (context, index) => verticalSpace(16),
                  itemBuilder: (context, index) {
                    final result = state.results[index];
                    // بنبعت الموديل كامل عشان نعرض تفاصيله
                    return ResultCardItem(result: result);
                  },
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
