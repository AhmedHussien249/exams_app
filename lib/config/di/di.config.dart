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
    gh.factory<_i427.LoginApiClient>(
      () => _i427.LoginApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i815.LoginRemoteDatasourceContract>(
      () => _i549.LoginRemoteDatasourceImpl(gh<_i427.LoginApiClient>()),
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
