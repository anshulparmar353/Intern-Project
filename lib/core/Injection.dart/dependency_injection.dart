import 'package:get_it/get_it.dart';
import 'package:inter_test/features/auth/data/datasource/auth_remote_datasource.dart';

final getIt = GetIt.instance;

Future<void> init() async {

  getIt.registerSingletonAsync<AuthRemoteDatasource>(
    () async => AuthRemoteDatasource(getIt(),getIt()),
  );


}
