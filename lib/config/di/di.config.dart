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
    gh.factory<_i523.SignUpApiClient>(
      () => _i523.SignUpApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i588.SignUpRemoteDatasourceContract>(
      () => _i45.SignUpRemoteDatasourceImpl(gh<_i523.SignUpApiClient>()),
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
    return this;
  }
}

class _$PreferencesModule extends _i721.PreferencesModule {}

class _$DioModule extends _i948.DioModule {}
