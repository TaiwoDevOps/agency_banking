import 'package:agency_banking/core/core.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

abstract class BaseApiMethodVm extends ChangeNotifier {
  //----------------------------------------------------------------------------
  // --- Loading State ---
  //----------------------------------------------------------------------------
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Track multiple loading states with keys (useful for multiple simultaneous operations)
  final Map<String, bool> _loadingStates = {};

  bool isLoadingFor(String key) => _loadingStates[key] ?? false;

  //----------------------------------------------------------------------------
  // --- Error Handling ---
  //----------------------------------------------------------------------------
  String? _lastError;
  String? get lastError => _lastError;

  void clearError() {
    _lastError = null;
    notifyListeners();
  }

  //----------------------------------------------------------------------------
  // --- API Call Helpers ---
  //----------------------------------------------------------------------------

  /// Standard API call execution
  /// [loadingKey] (Optional): If provided, uses a keyed loader.
  /// If null, uses the global [isLoading] loader.
  @protected
  Future<T?> executeApiCall<T>(
    Future<Either<Failure, T>> Function() apiCall,
    void Function(ApiResult<T> result) updateState, {
    void Function(T data)? onSuccess,
    void Function(Failure failure)? onFailure,
    bool setLoading = true,
    String? loadingKey,
  }) async {
    _setLoadingState(true, key: loadingKey, setLoading: setLoading);
    updateState(ApiResult.loading());
    notifyListeners();

    final failureOrSuccess = await apiCall();
    T? returnValue;

    await failureOrSuccess.fold(
      (failure) async {
        _lastError = failure.message;
        updateState(ApiResult.error(failure.message));
        if (onFailure != null) onFailure(failure);
        returnValue = null;
      },
      (data) async {
        _lastError = null;
        updateState(ApiResult.success(data));
        if (onSuccess != null) onSuccess(data);
        returnValue = data;
      },
    );

    _setLoadingState(false, key: loadingKey, setLoading: setLoading);
    notifyListeners();
    return returnValue;
  }

  /// Execute API call with a specific loading key
  /// Useful when you have multiple operations and want to track them separately
  /// [NOTE: This method is now redundant, as executeApiCall() supports loadingKey,
  /// but it is left for backward compatibility.]
  @protected
  @Deprecated('Use other methods() instead. Will be removed soon')
  Future<T?> executeApiCallWithKey<T>(
    String loadingKey,
    Future<Either<Failure, T>> Function() apiCall,
    void Function(ApiResult<T> result) updateState, {
    void Function(T data)? onSuccess,
    void Function(Failure failure)? onFailure,
  }) async {
    _setLoadingFor(loadingKey, true);
    updateState(ApiResult.loading());
    notifyListeners();

    final failureOrSuccess = await apiCall();
    T? returnValue;

    failureOrSuccess.fold(
      (failure) {
        _lastError = failure.message;
        updateState(ApiResult.error(failure.message));
        if (onFailure != null) onFailure(failure);
        returnValue = null;
      },
      (data) {
        _lastError = null;
        updateState(ApiResult.success(data));
        if (onSuccess != null) onSuccess(data);
        returnValue = data;
      },
    );

    _setLoadingFor(loadingKey, false);
    notifyListeners();

    return returnValue;
  }

  /// Execute API call without state management
  /// Returns Either<Failure, T> for more control
  /// [loadingKey] (Optional): If provided, uses a keyed loader.
  @protected
  Future<Either<Failure, T>> executeApiCallRaw<T>(
    Future<Either<Failure, T>> Function() apiCall, {
    bool setLoading = true,
    String? loadingKey,
  }) async {
    _setLoadingState(true, key: loadingKey, setLoading: setLoading);
    notifyListeners();

    final result = await apiCall();

    result.fold(
      (failure) => _lastError = failure.message,
      (_) => _lastError = null,
    );

    _setLoadingState(false, key: loadingKey, setLoading: setLoading);
    notifyListeners();

    return result;
  }

  /// Execute multiple API calls in parallel
  /// [loadingKey] (Optional): If provided, uses a keyed loader.
  @protected
  Future<void> executeParallelApiCalls(
    List<Future<void> Function()> apiCalls, {
    bool setLoading = true,
    String? loadingKey, // <-- ENHANCEMENT
  }) async {
    _setLoadingState(true, key: loadingKey, setLoading: setLoading);
    notifyListeners();

    await Future.wait(apiCalls.map((call) => call()));

    _setLoadingState(false, key: loadingKey, setLoading: setLoading);
    notifyListeners();
  }

  //----------------------------------------------------------------------------
  // --- Loading State Management ---
  //----------------------------------------------------------------------------

  /// Internal helper to set loading state without notifying
  void _setLoadingState(bool value, {String? key, bool setLoading = true}) {
    if (!setLoading) return;

    if (key != null) {
      if (value) {
        _loadingStates[key] = true;
      } else {
        _loadingStates.remove(key);
      }
    } else {
      _isLoading = value;
    }
  }

  void setLoading({required bool value}) {
    _isLoading = value;
    notifyListeners();
  }

  void setLoadingSilent({required bool value}) {
    _isLoading = value;
    notifyListeners();
  }

  void _setLoadingFor(String key, bool value) {
    if (value) {
      _loadingStates[key] = true;
    } else {
      _loadingStates.remove(key);
    }
  }

  //----------------------------------------------------------------------------
  // --- Lifecycle ---
  //----------------------------------------------------------------------------

  @override
  void dispose() {
    _loadingStates.clear();
    super.dispose();
  }
}
