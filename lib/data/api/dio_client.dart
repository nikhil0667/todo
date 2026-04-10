import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:todo/utils/constant/api_base_url.dart';

class DioHandler {
  final Dio dio;

  DioHandler()
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiBaseUrl.baseUrl,
          connectTimeout: Duration(seconds: 5),
          receiveTimeout: Duration(seconds: 3),
        ),
      ) {
    dio.options.headers = {"Accept": "application/json"};
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,

        responseBody: false,
        error: true,
        compact: true,
      ),
    );
  }
}
