import 'dart:async';
import 'package:agency_banking/core/core.dart';
import 'package:agency_banking/core/managers/base_api_method_vm.dart';
import 'package:agency_banking/features/home/home.dart';

class HomeVm extends BaseApiMethodVm {
  final SearchAccountsUseCase _searchAccountsUseCase;

  HomeVm(this._searchAccountsUseCase);

  ApiStatus _state = ApiStatus.idle;
  List<AccountModel> _results = [];
  String _errorMessage = '';
  String _lastQuery = '';
  Timer? _debounce;

  ApiStatus get state => _state;
  List<AccountModel> get results => _results;
  String get errorMessage => _errorMessage;
  bool get hasResults => _results.isNotEmpty;

  void onSearchChanged(String query) {
    _lastQuery = query;

    if (query.isEmpty) {
      _reset();
      return;
    }

    _state = ApiStatus.loading;
    _results = [];
    notifyListeners();

    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _performSearch(query);
    });
  }

  Future<void> _performSearch(String query) async {
    if (query != _lastQuery) return;

    try {
      final results = await _searchAccountsUseCase(query);

      if (query != _lastQuery) return;

      if (query.length == 10 && results.isEmpty) {
        _state = ApiStatus.noResults;
        _results = [];
        _errorMessage = 'No account found for "$query"';
      } else if (results.isEmpty) {
        _state = ApiStatus.loading;
        _results = [];
      } else {
        _state = ApiStatus.success;
        _results = results;
      }
    } catch (e) {
      if (query != _lastQuery) return;
      _state = ApiStatus.error;
      _errorMessage = 'Something went wrong. Please try again.';
    }

    notifyListeners();
  }

  AccountModel _selectedAccount = AccountModel.empty();
  AccountModel get selectedAccount => _selectedAccount;
  set selectedAccount(AccountModel val) {
    _selectedAccount = val;
    notifyListeners();
  }

  void _reset() {
    _debounce?.cancel();
    _state = ApiStatus.idle;
    _results = [];
    _errorMessage = '';
    notifyListeners();
  }

  void clearSearch() {
    _lastQuery = '';
    _reset();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
