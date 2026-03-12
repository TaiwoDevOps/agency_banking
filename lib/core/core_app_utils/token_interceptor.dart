import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/managers/endpoints.dart';
import 'package:dio/dio.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

final unauthenticatedUrls = [authEndpoints.login];

class AuthAndRefreshTokenInterceptor extends Interceptor {
  AuthAndRefreshTokenInterceptor({required this.cache, required this.baseUrl});
  final ILocalCache cache;
  final String baseUrl;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await cache.get<String>(CacheKeys.token);
    var isExpired = false;
    Log().debug('The token cached.. $token and uri is ${options.uri}');
    if (token != null) {
      isExpired = Jwt.isExpired(token);

      if (isExpired) {
        handler.reject(
          DioException(
            requestOptions: options,
            error: SessionExpiredServerException(),
          ),
        );
      } else {
        /// token is valid continue with request
        handler.next(
          options.copyWith(
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
          ),
        );
      }
    } else {
      for (final url in unauthenticatedUrls) {
        if (options.uri.path.contains(Uri.parse(url).path)) {
          handler.next(
            options.copyWith(headers: {'Content-Type': 'application/json'}),
          );

          return;
        }
      }
    }
  }
}
