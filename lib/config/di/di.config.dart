// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/material.dart' as _i409;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../core/interceptors/auth_interceptors.dart' as _i41;
import '../../core/storage/app_preferences.dart' as _i59;
import '../../features/edit_profile/api/api_client/api_client.dart' as _i531;
import '../../features/edit_profile/api/data_source/change_password_remote_data_source_imple.dart'
    as _i102;
import '../../features/edit_profile/api/data_source/logout_remote_data_source.dart'
    as _i644;
import '../../features/edit_profile/api/data_source/profile_image_local_data_source_impl.dart'
    as _i856;
import '../../features/edit_profile/api/data_source/update_profile_remote_data_source_imple.dart'
    as _i169;
import '../../features/edit_profile/api/data_source/user_info_remote_data_source_imple.dart'
    as _i497;
import '../../features/edit_profile/data/data_source/change_password_remote_data_source_contract.dart'
    as _i749;
import '../../features/edit_profile/data/data_source/profile_image_local_data_source_contract.dart'
    as _i91;
import '../../features/edit_profile/data/data_source/update_profile_remote_data_source_contract.dart'
    as _i523;
import '../../features/edit_profile/data/data_source/user_info_remote_data_source_contract.dart'
    as _i106;
import '../../features/edit_profile/data/repo/change_password_repo_imple.dart'
    as _i1006;
import '../../features/edit_profile/data/repo/get_user_info_repo_imple.dart'
    as _i495;
import '../../features/edit_profile/data/repo/logout_repo_impl.dart' as _i21;
import '../../features/edit_profile/data/repo/profile_image_repo_impl.dart'
    as _i333;
import '../../features/edit_profile/data/repo/update_profile_repo_imple.dart'
    as _i935;
import '../../features/edit_profile/domain/repo/change_password_repo_contract.dart'
    as _i338;
import '../../features/edit_profile/domain/repo/get_user_info_repo_contract.dart'
    as _i45;
import '../../features/edit_profile/domain/repo/logout_repo_contract.dart'
    as _i186;
import '../../features/edit_profile/domain/repo/profile_image_repo_contract.dart'
    as _i1044;
import '../../features/edit_profile/domain/repo/update_profile_repo_contract.dart'
    as _i254;
import '../../features/edit_profile/domain/use_cases/change_password_use_case.dart'
    as _i722;
import '../../features/edit_profile/domain/use_cases/get_saved_profile_image_use_case.dart'
    as _i1022;
import '../../features/edit_profile/domain/use_cases/get_user_info_use_case.dart'
    as _i684;
import '../../features/edit_profile/domain/use_cases/logout_use_case.dart'
    as _i1021;
import '../../features/edit_profile/domain/use_cases/pick_profile_image_use_case.dart'
    as _i106;
import '../../features/edit_profile/domain/use_cases/update_profile_use_case.dart'
    as _i134;
import '../../features/edit_profile/presentation/view_model/change_password/change_password_view_model.dart'
    as _i1057;
import '../../features/edit_profile/presentation/view_model/get_user_info/get_user_info_view_model.dart'
    as _i49;
import '../../features/edit_profile/presentation/view_model/logout/logout_view_model.dart'
    as _i1033;
import '../../features/edit_profile/presentation/view_model/profie_image/profile_image_view_model.dart'
    as _i241;
import '../../features/edit_profile/presentation/view_model/update_profile/update_profile_view_model.dart'
    as _i1062;
import '../../features/exam_tab/api/api_client/api_client.dart' as _i776;
import '../../features/exam_tab/api/data_sources/get_all_exams_remote_datasource_imple.dart'
    as _i343;
import '../../features/exam_tab/data/data_sources/get_all_exams_remote_datasource_contract.dart'
    as _i155;
import '../../features/exam_tab/data/repo/get_all_exams_repo_imple.dart'
    as _i178;
import '../../features/exam_tab/domain/repo/get_all_exams_repo_contract.dart'
    as _i109;
import '../../features/exam_tab/domain/use_cases/get_all_exams_use_case.dart'
    as _i798;
import '../../features/exam_tab/presentation/view_model/exams_view_model.dart'
    as _i875;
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
import '../../features/home/api/api_client/api_client.dart' as _i970;
import '../../features/home/api/data_sources/home_remot_datasource_impe.dart'
    as _i746;
import '../../features/home/data/data_sources/home_remote_datasource_contract.dart'
    as _i480;
import '../../features/home/data/repo/home_repo_imple.dart' as _i14;
import '../../features/home/domain/repo/home_repo_contract.dart' as _i396;
import '../../features/home/domain/use_case/home_use_case.dart' as _i353;
import '../../features/home/presentation/view_model/home_view_model.dart'
    as _i77;
import '../../features/login/api/api_client/login_api_service.dart' as _i427;
import '../../features/login/api/datasources/login_remote_datasource_impl.dart'
    as _i927;
import '../../features/login/data/datasources/login_remote_datasource_contract.dart'
    as _i815;
import '../../features/login/data/repo/login_repository_impl.dart' as _i201;
import '../../features/login/domain/repos/login_repo_contract.dart' as _i909;
import '../../features/login/domain/usecases/login_usecase.dart' as _i420;
import '../../features/login/presentation/view_model/login_viewmodel.dart'
    as _i421;
import '../../features/questions/api/api_client/questions_api_client.dart'
    as _i849;
import '../../features/questions/api/data_source/questions_remote_datasource_impl.dart'
    as _i709;
import '../../features/questions/data/data_source/questions_remote_datasource_contract.dart'
    as _i970;
import '../../features/questions/data/repo/questions_repo_impl.dart' as _i92;
import '../../features/questions/domain/repo/questions_repo_contract.dart'
    as _i46;
import '../../features/questions/domain/use_case/get_questions_use_case.dart'
    as _i1061;
import '../../features/questions/presentation/view_model/questions_view_model.dart'
    as _i912;
import '../../features/results/data/data_source/results_local_data_source_contract.dart'
    as _i1037;
import '../../features/results/data/repo/results_repo_impl.dart' as _i47;
import '../../features/results/domain/repos/results_repo_contract.dart'
    as _i779;
import '../../features/results/domain/usecases/get_results_use_case.dart'
    as _i780;
import '../../features/results/local_data/data_source/results_local_data_source_impl.dart'
    as _i923;
import '../../features/results/presentation/view_model/results_view_model.dart'
    as _i245;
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
import '../modules/app_module.dart' as _i781;
import '../modules/dio_module.dart' as _i948;
import '../modules/preferences_module.dart' as _i721;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final preferencesModule = _$PreferencesModule();
    final dioModule = _$DioModule();
    gh.singleton<_i409.GlobalKey<_i409.NavigatorState>>(
      () => appModule.navigatorKey,
    );
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => preferencesModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i59.AppPreferences>(
      () => _i59.AppPreferences(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i1037.ResultsLocalDataSourceContract>(
      () => _i923.ResultsLocalDataSourceImpl(gh<_i59.AppPreferences>()),
    );
    gh.factory<_i41.AuthInterceptor>(
      () => _i41.AuthInterceptor(
        gh<_i59.AppPreferences>(),
        gh<_i409.GlobalKey<_i409.NavigatorState>>(),
      ),
    );
    gh.singleton<_i361.Dio>(() => dioModule.dio(gh<_i41.AuthInterceptor>()));
    gh.lazySingleton<_i531.ApiClient>(() => _i531.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i776.ApiClient>(() => _i776.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i421.ApiClient>(() => _i421.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i970.ApiClient>(() => _i970.ApiClient(gh<_i361.Dio>()));
    gh.factory<_i427.LoginApiClient>(
      () => _i427.LoginApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i849.QuestionsApiClient>(
      () => _i849.QuestionsApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i523.SignUpApiClient>(
      () => _i523.SignUpApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i447.ForgetPasswordRemoteDataSourceContract>(
      () => _i742.ForgetPasswordRemoteDatasourceImple(gh<_i421.ApiClient>()),
    );
    gh.factory<_i91.ProfileImageLocalDataSourceContract>(
      () => _i856.ProfileImageLocalDataSourceImpl(gh<_i59.AppPreferences>()),
    );
    gh.factory<_i644.LogoutRemoteDataSource>(
      () => _i644.LogoutRemoteDataSourceImpl(gh<_i531.ApiClient>()),
    );
    gh.factory<_i779.ResultsRepoContract>(
      () => _i47.ResultsRepoImpl(gh<_i1037.ResultsLocalDataSourceContract>()),
    );
    gh.factory<_i970.QuestionsRemoteDataSourceContract>(
      () => _i709.QuestionsRemoteDataSourceImpl(gh<_i849.QuestionsApiClient>()),
    );
    gh.factory<_i1044.ProfileImageRepoContract>(
      () => _i333.ProfileImageRepoImpl(
        gh<_i91.ProfileImageLocalDataSourceContract>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i880.ForgetPasswordRepoContract>(
      () => _i880.ForgetPasswordRepoImple(
        gh<_i447.ForgetPasswordRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i480.HomeRemoteDatasourceContract>(
      () => _i746.HomeRemoteDatasourceImpe(gh<_i970.ApiClient>()),
    );
    gh.factory<_i396.HomeRepoContract>(
      () => _i14.HomeRepoImple(gh<_i480.HomeRemoteDatasourceContract>()),
    );
    gh.factory<_i186.LogoutRepoContract>(
      () => _i21.LogoutRepoImpl(gh<_i644.LogoutRemoteDataSource>()),
    );
    gh.factory<_i46.QuestionsRepoContract>(
      () =>
          _i92.QuestionsRepoImpl(gh<_i970.QuestionsRemoteDataSourceContract>()),
    );
    gh.factory<_i1022.GetSavedProfileImageUseCase>(
      () => _i1022.GetSavedProfileImageUseCase(
        gh<_i1044.ProfileImageRepoContract>(),
      ),
    );
    gh.factory<_i106.PickProfileImageUseCase>(
      () =>
          _i106.PickProfileImageUseCase(gh<_i1044.ProfileImageRepoContract>()),
    );
    gh.factory<_i334.ForgetPasswordUseCase>(
      () => _i334.ForgetPasswordUseCase(gh<_i880.ForgetPasswordRepoContract>()),
    );
    gh.factory<_i106.UserInfoRemoteDataSource>(
      () => _i497.UserInfoRemoteDataSourceImple(gh<_i531.ApiClient>()),
    );
    gh.factory<_i749.ChangePasswordRemoteDataSourceContract>(
      () => _i102.ChangePasswordRemoteDataSourceImple(gh<_i531.ApiClient>()),
    );
    gh.factory<_i588.SignUpRemoteDatasourceContract>(
      () => _i45.SignUpRemoteDatasourceImpl(gh<_i523.SignUpApiClient>()),
    );
    gh.factory<_i416.ForgetPasswordViewModel>(
      () => _i416.ForgetPasswordViewModel(gh<_i334.ForgetPasswordUseCase>()),
    );
    gh.factory<_i45.GetUserInfoRepoContract>(
      () => _i495.GetUserInfoRepoImple(gh<_i106.UserInfoRemoteDataSource>()),
    );
    gh.factory<_i1061.GetQuestionsUseCase>(
      () => _i1061.GetQuestionsUseCase(gh<_i46.QuestionsRepoContract>()),
    );
    gh.factory<_i155.GetAllExamsRemoteDataSourceContract>(
      () => _i343.GetAllExamsRemoteDataSourceImple(gh<_i776.ApiClient>()),
    );
    gh.factory<_i241.ProfileImageViewModel>(
      () => _i241.ProfileImageViewModel(
        gh<_i106.PickProfileImageUseCase>(),
        gh<_i1022.GetSavedProfileImageUseCase>(),
      ),
    );
    gh.factory<_i523.UpdateProfileRemoteDataSourceContract>(
      () => _i169.UpdateProfileRemoteDataSourceImple(gh<_i531.ApiClient>()),
    );
    gh.factory<_i815.LoginRemoteDatasourceContract>(
      () => _i927.LoginRemoteDatasourceImpl(gh<_i427.LoginApiClient>()),
    );
    gh.factory<_i780.GetResultsUseCase>(
      () => _i780.GetResultsUseCase(gh<_i779.ResultsRepoContract>()),
    );
    gh.factory<_i684.GetUserInfoUseCase>(
      () => _i684.GetUserInfoUseCase(gh<_i45.GetUserInfoRepoContract>()),
    );
    gh.factory<_i909.LoginRepoContract>(
      () => _i201.LoginRepoImpl(
        gh<_i815.LoginRemoteDatasourceContract>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i353.HomeUseCase>(
      () => _i353.HomeUseCase(gh<_i396.HomeRepoContract>()),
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
    gh.factory<_i254.UpdateProfileRepoContract>(
      () => _i935.UpdateProfileRepoImple(
        gh<_i523.UpdateProfileRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i1021.LogoutUseCase>(
      () => _i1021.LogoutUseCase(gh<_i186.LogoutRepoContract>()),
    );
    gh.factory<_i338.ChangePasswordRepoContract>(
      () => _i1006.ChangePasswordRepoImple(
        gh<_i749.ChangePasswordRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i912.QuestionsViewModel>(
      () => _i912.QuestionsViewModel(
        gh<_i1061.GetQuestionsUseCase>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i77.HomeViewModel>(
      () => _i77.HomeViewModel(gh<_i353.HomeUseCase>()),
    );
    gh.factory<_i109.GetAllExamsRepoContract>(
      () => _i178.GetAllExamsRepoImple(
        gh<_i155.GetAllExamsRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i743.SignUpUseCase>(
      () => _i743.SignUpUseCase(gh<_i208.SignUpRepoContract>()),
    );
    gh.factory<_i49.GetUserInfoViewModel>(
      () => _i49.GetUserInfoViewModel(gh<_i684.GetUserInfoUseCase>()),
    );
    gh.factory<_i245.ResultsViewModel>(
      () => _i245.ResultsViewModel(gh<_i780.GetResultsUseCase>()),
    );
    gh.factory<_i553.SignUpViewModel>(
      () => _i553.SignUpViewModel(gh<_i743.SignUpUseCase>()),
    );
    gh.factory<_i134.UpdateProfileUseCase>(
      () => _i134.UpdateProfileUseCase(gh<_i254.UpdateProfileRepoContract>()),
    );
    gh.factory<_i1033.LogoutViewModel>(
      () => _i1033.LogoutViewModel(
        gh<_i1021.LogoutUseCase>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i421.LoginViewModel>(
      () => _i421.LoginViewModel(
        gh<_i420.LoginUseCase>(),
        gh<_i59.AppPreferences>(),
      ),
    );
    gh.factory<_i722.ChangePasswordUseCase>(
      () => _i722.ChangePasswordUseCase(gh<_i338.ChangePasswordRepoContract>()),
    );
    gh.factory<_i798.GetAllExamsUseCase>(
      () => _i798.GetAllExamsUseCase(gh<_i109.GetAllExamsRepoContract>()),
    );
    gh.factory<_i1062.UpdateProfileViewModel>(
      () => _i1062.UpdateProfileViewModel(gh<_i134.UpdateProfileUseCase>()),
    );
    gh.factory<_i875.ExamsViewModel>(
      () => _i875.ExamsViewModel(gh<_i798.GetAllExamsUseCase>()),
    );
    gh.factory<_i1057.ChangePasswordViewModel>(
      () => _i1057.ChangePasswordViewModel(gh<_i722.ChangePasswordUseCase>()),
    );
    return this;
  }
}

class _$AppModule extends _i781.AppModule {}

class _$PreferencesModule extends _i721.PreferencesModule {}

class _$DioModule extends _i948.DioModule {}
