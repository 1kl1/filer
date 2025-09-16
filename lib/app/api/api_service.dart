import 'package:dio/dio.dart';
import 'package:filer/app/api/dio_client.dart';
import 'package:filer/app/api/result.dart';
import 'package:filer/app/auth/auth_service.dart';
import 'package:get_it/get_it.dart';
import 'package:filer/app/model/some_model.dart';

class ApiService {
  static ApiService get I => GetIt.I<ApiService>();

  late final MyDio _dio;

  void setAuthService(AuthService authService) =>
      _dio.setAuthService(authService);

  ApiService() {
    _dio = MyDio(dio: Dio());
  }

  Future<Result<SomeModel>> exampleApi(int id) => _dio.get(
        '/example/$id',
        fromJson: SomeModel.fromJson,
      );
}
