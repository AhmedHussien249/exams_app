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
    gh.factory<_i447.ForgetPasswordRemoteDataSourceContract>(
      () => _i742.ForgetPasswordRemoteDatasourceImple(gh<_i421.ApiClient>()),
    );
    gh.factory<_i880.ForgetPasswordRepoContract>(
      () => _i880.ForgetPasswordRepoImple(
        gh<_i447.ForgetPasswordRemoteDataSourceContract>(),
      ),
    );
    gh.factory<_i334.ForgetPasswordUseCase>(
      () => _i334.ForgetPasswordUseCase(gh<_i880.ForgetPasswordRepoContract>()),
    );
    gh.factory<_i416.ForgetPasswordViewModel>(
      () => _i416.ForgetPasswordViewModel(gh<_i334.ForgetPasswordUseCase>()),
    );
    return this;
  }
}

class _$PreferencesModule extends _i721.PreferencesModule {}

class _$DioModule extends _i948.DioModule {}
