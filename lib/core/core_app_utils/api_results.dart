import 'package:flutter/foundation.dart';

enum ApiStatus { idle, loading, success, noResults, error }

@immutable
class ApiResult<T> {
  factory ApiResult.loading([String? message]) =>
      ApiResult._(status: ApiStatus.loading, message: message ?? 'Loading...');

  const ApiResult._({required this.status, this.data, this.message = ''});

  factory ApiResult.idle() => const ApiResult._(status: ApiStatus.idle);

  factory ApiResult.success(T data) =>
      ApiResult._(status: ApiStatus.success, data: data);

  /// Represents a failed API call with an error [message].
  factory ApiResult.error(String message) =>
      ApiResult._(status: ApiStatus.error, message: message);
  final ApiStatus status;
  final T? data;
  final String message;

  bool get isIdle => status == ApiStatus.idle;
  bool get isLoading => status == ApiStatus.loading;
  bool get isSuccess => status == ApiStatus.success;
  bool get isError => status == ApiStatus.error;

  @override
  String toString() {
    return 'ApiResult(status: $status, data: $data, message: $message)';
  }

  R when<R>({
    required R Function() idle,
    required R Function(String? message) loading,
    required R Function(T data) success,
    required R Function(String message) error,
    required R Function(String message) noResult,
  }) {
    switch (status) {
      case ApiStatus.idle:
        return idle();
      case ApiStatus.loading:
        return loading(message);
      case ApiStatus.success:
        return success(data as T);
      case ApiStatus.noResults:
        return noResult(message);
      case ApiStatus.error:
        return error(message);
    }
  }
}
