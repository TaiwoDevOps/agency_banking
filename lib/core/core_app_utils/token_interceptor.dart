import 'package:agency_banking/core/core.dart';
import 'package:dio/dio.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';
import 'package:agency_banking/ui_widgets/ui_widgets.dart';

final unauthenticatedUrls = [];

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
              // 'channel': TransactionChannel.mobile.index,
              // 'SecureData': RemoteAppConfig.headerSecretKey,
            },
          ),
        );
      }
    } else {
      for (final url in unauthenticatedUrls) {
        if (options.uri.path.contains(Uri.parse(url).path)) {
          /// token is not available continue with request only if request url is not an authorized url

          handler.next(
            options.copyWith(
              headers: {
                'Content-Type': 'application/json',
                // 'channel': TransactionChannel.mobile.index,
                // 'SecureData': RemoteAppConfig.headerSecretKey,
              },
            ),
          );

          return;
        }
      }
    }
  }
}
