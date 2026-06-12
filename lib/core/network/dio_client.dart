import 'package:dio/dio.dart';
import 'package:movie_app_pro/core/constants/api_constants.dart';

class DioClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    )  
  )
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters.addAll(
            {
              'api_key': ApiConstants.apiKey
            }
          );
          handler.next(options);
        },
      )
    );
}