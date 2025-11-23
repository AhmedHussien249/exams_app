// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../core/storage/app_preferences.dart' as _i59;
import '../../features/forget_password/api/api_client/api_client.dart' as _i421;
import '../../features/forget_password/api/data_sources/forget_password_remot_datasource_imple.dart'
    as _i742;
import '../../features/forget_password/data/data_sources/forget_password_remot_data_source_contract.dart'
    as _i447;
import '../../features/forget_password/data/repo/forget_password_repo_imple.dart'
    as _i880;
import '../../features/forget_password/Domain/repo/forget_password_repo_contract.dart'
    as _i880;
import '../../features/forget_password/Domain/use_cases/forget_password_use_case.dart'
    as _i334;
import '../../features/forget_password/presentation/view_model/forget_password_view_model.dart'
    as _i416;
import '../../features/login/api/api_client/login_api_service.dart' as _i427;
import '../../features/login/api/darasources/login_remote_datasource_impl.dart'
    as _i549;
import '../../features/login/data/datasources/login_remote_datasource_contract.dart'
    as _i815;
import '../../features/login/data/repo/login_repository_impl.dart' as _i201;
import '../../features/login/domain/repos/login_repo_contract.dart' as _i909;
import '../../features/login/domain/usecases/login_usecase.dart' as _i420;
import '../../features/login/presentation/view_model/login_viewmodel.dart'
    as _i421;
import '../../features/sign_up/api/api_client/sign_up_api_client.dart' as _i523;
import '../../features/sign_up/api/data_source/sign_up_remote_datasource_impl.dart'
    as _i45;
import '../../features/sign_up/data/data_source/sign_up_remote_datasource_contract.dart'
    as _i588;
import '../../features/sign_up/data/repos/sign_up_repo_impl.dart' as _i27;
import '../../features/sign_up/domain/repos/sign_up_repo_contract.dart'
    as _i208;
import '../../features/sign_up/domain/use_cases/sign_up_use_case.dart' as _i743;
import '../../features/sign_up/presentation/view_model/sign_up_view_model.dart'
    as _i553;
import '../../features/subject_tab/api/api_client/api_client.dart' as _i268;
import '../../features/subject_tab/api/datasources/exam_remote_datasource_impl.dart'
    as _i586;
import '../../features/subject_tab/data/datasources/exam_remote_datasource_contract.dart'
    as _i557;
import '../../features/subject_tab/data/repositories/exam_repository_impl.dart'
    as _i396;
import '../../features/subject_tab/domain/repositories/exam_repository.dart'
    as _i338;
import '../../features/subject_tab/domain/use_cases/add_exam_usecase.dart'
    as _i491;
import '../../features/subject_tab/domain/use_cases/get_exam_by_id_usecase.dart'
    as _i781;
import '../../features/subject_tab/domain/use_cases/get_exam_by_subjects_usecase.dart'
    as _i541;
import '../../features/subject_tab/domain/use_cases/get_exam_usecase.dart'
    as _i361;
import '../../features/subject_tab/presentation/view_model/exams_view_model.dart'
    as _i685;
import '../modules/dio_module.dart' as _i948;
import '../modules/preferences_module.dart' as _i721;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final preferencesModule = _$PreferencesModule();
    final dioModule = _$DioModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => preferencesModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio);
    gh.lazySingleton<_i59.AppPreferences>(
      () => _i59.AppPreferences(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i421.ApiClient>(() => _i421.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i268.ExamApiClient>(
      () => _i268.ExamApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i427.LoginApiClient>(
      () => _i427.LoginApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i523.SignUpApiClient>(
      () => _i523.SignUpApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i447.ForgetPasswordRemoteDataSourceContract>(
      () => _i742.ForgetPasswordRemoteDatasourceImple(gh<_i421.ApiClient>()),
    );
    
    
    gh.factory<_i396.ExamRepositoryImpl>(
      () => _i396.ExamRepositoryImpl(gh<_i557.ExamRemoteDatasourceContract>()),
    );
    gh.factory<_i338.ExamRepository>(() => gh<_i396.ExamRepositoryImpl>()); 
    
    gh.factory<_i491.AddExamUseCase>(
      () => _i491.AddExamUseCase(gh<_i338.ExamRepository>()),
    );
    gh.factory<_i781.GetExamByIdUsecase>(
      () => _i781.GetExamByIdUsecase(gh<_i338.ExamRepository>()),
    );
    gh.factory<_i541.GetExamBySubjectsUseCase>(
      () => _i541.GetExamBySubjectsUseCase(gh<_i338.ExamRepository>()),
    );
    gh.factory<_i361.GetExamUseCase>(
      () => _i361.GetExamUseCase(gh<_i338.ExamRepository>()),
    );
    gh.factory<_i880.ForgetPasswordRepoContract>(
      () => _i880.ForgetPasswordRepoImple(
        gh<_i447.ForgetPasswordRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i685.ExamsCubit>(
      () => _i685.ExamsCubit(
        gh<_i361.GetExamUseCase>(),
        gh<_i491.AddExamUseCase>(),
        gh<_i781.GetExamByIdUsecase>(),
        gh<_i541.GetExamBySubjectsUseCase>(),
      ),
    );
    gh.factory<_i557.ExamRemoteDatasourceContract>(
      () => _i586.ExamRemoteDatasourceImpl(
        gh<_i268.ExamApiClient>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i334.ForgetPasswordUseCase>(
      () => _i334.ForgetPasswordUseCase(gh<_i880.ForgetPasswordRepoContract>()),
    );
    gh.factory<_i815.LoginRemoteDatasourceContract>(
      () => _i549.LoginRemoteDatasourceImpl(gh<_i427.LoginApiClient>()),
    );
    gh.factory<_i588.SignUpRemoteDatasourceContract>(
      () => _i45.SignUpRemoteDatasourceImpl(gh<_i523.SignUpApiClient>()),
    );
    gh.factory<_i416.ForgetPasswordViewModel>(
      () => _i416.ForgetPasswordViewModel(gh<_i334.ForgetPasswordUseCase>()),
    );
    gh.factory<_i909.LoginRepoContract>(
      () => _i201.LoginRepoImpl(
        gh<_i815.LoginRemoteDatasourceContract>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i420.LoginUseCase>(
      () => _i420.LoginUseCase(gh<_i909.LoginRepoContract>()),
    );
    gh.factory<_i208.SignUpRepoContract>(
      () => _i27.SignUpRepoImpl(
        gh<_i588.SignUpRemoteDatasourceContract>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i743.SignUpUseCase>(
      () => _i743.SignUpUseCase(gh<_i208.SignUpRepoContract>()),
    );
    gh.factory<_i553.SignUpViewModel>(
      () => _i553.SignUpViewModel(gh<_i743.SignUpUseCase>()),
    );
    gh.factory<_i421.LoginViewModel>(
      () => _i421.LoginViewModel(
        gh<_i420.LoginUseCase>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    return this;
  }
}

class _$PreferencesModule extends _i721.PreferencesModule {}

class _$DioModule extends _i948.DioModule {}