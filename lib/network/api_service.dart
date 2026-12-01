import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:egmfoundation/network/api_dio_error.dart';
import 'package:retry/retry.dart';
import 'api_enum.dart';
import 'constants.dart';
import 'package:dio/dio.dart';

class ApiHelper {
  static const Duration timeoutDuration = Duration(seconds: 60);
  static const RetryOptions retryOptions = RetryOptions(maxAttempts: 2);

  static final options = CacheOptions(
    store: MemCacheStore(),
    maxStale: const Duration(days: 7),
    priority: CachePriority.normal,
    keyBuilder: CacheOptions.defaultCacheKeyBuilder,
  );
  final dio = Dio()
    ..interceptors.add(DioCacheInterceptor(options: ApiHelper.options));

  Future<Response> apiGet({required String url, String? dataProcess}) async {
    return retryOptions.retry(() async {
      try {
        final headers = await Constants.getHTTPHeaderData(
          dataProcess: dataProcess
        );
        Response response = await _performDioCall(() => dio.request(
                  url,
                  options: Options(
                      method: 'GET',
                      responseType: ResponseType.json,
                      headers: headers),
                ))
            .timeout(timeoutDuration,
                onTimeout: () => throw ApiDioCallError.timeout());
        if (response.statusCode == 409) {
          final callFailure = ApiDioCallError.callFailure(response);
          if (callFailure is UnauthorizedDioCallFailure) {
            throw UnauthorizedExceptionDio(callFailure);
          }
        } else if(response.data == null){
          throw ApiDioCallError.serverError();
        }
        return _returnDioResponse(response);
      } on DioException catch (e) {
        if (e.response?.statusCode == null) {
          throw ApiDioCallError.serverError();
        } else if (e.response?.statusCode == 500) {
          throw ApiDioCallError.serverError();
        } else if (e.response?.statusCode == 408) {
          throw ApiDioCallError.invalidUser();
        }
        throw ApiDioCallError.callFailure(e.response!);
      } catch (e) {
        throw ApiDioCallError.failure(ApiError(errorMessage: e.toString()));
      }
    }, retryIf: (e) async {
      return false;
    });
  }

  Future<Response> apiPost(
      {required String url, String? json, String? dataProcess}) async {
    return retryOptions.retry(() async {
      try {
        final headers = await Constants.getHTTPHeaderData(
          dataProcess: dataProcess
        );
        final response = await _performDioCall(() => dio
            .request(
              url,
              data: json,
              options: Options(
                method: 'POST',
                responseType: ResponseType.json,
                headers: headers,
              ),
            )
            .timeout(timeoutDuration,
                onTimeout: () => throw ApiDioCallError.timeout()));
        if (response.statusCode == 409) {
          final callFailure = ApiDioCallError.callFailure(response);
          if (callFailure is UnauthorizedDioCallFailure) {
            throw UnauthorizedExceptionDio(callFailure);
          }
        }
        return _returnDioResponse(response);
      } on DioException catch (e) {
        if (e.response?.statusCode == null) {
          throw ApiDioCallError.serverError();
        } else if (e.response?.statusCode == 500) {
          throw ApiDioCallError.serverError();
        } else if (e.response?.statusCode == 408) {
          throw ApiDioCallError.invalidUser();
        } else if (e.response?.statusCode == 401) {
          throw ApiDioCallError.serverError();
        }
        throw ApiDioCallError.callFailure(e.response!);
      } catch (e) {
        throw ApiDioCallError.failure(ApiError(errorMessage: e.toString()));
      }
    }, retryIf: (e) async {
      return false;
    });
  }

  static Future<Response> _performDioCall(
      Future<Response> Function() httpCall) async {
    final response = await httpCall();
    return response;
  }

  static Future<Response> _returnDioResponse(Response response) async {
    switch (response.statusCode) {
      case 200:
        return response;
      default:
        return response;
    }
  }

}
