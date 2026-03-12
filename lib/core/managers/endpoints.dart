// auth endpoints
class _AuthEndpoints {
  final login = '/login';
}

// user endpoints
class _CustomerEndpoints {
  String getCustomer(int accountNumber) => '/customers/$accountNumber';
}

class _TransactEndpoints {
  final postTransact = '/transactions/deposit';
}

// endpoints
final authEndpoints = _AuthEndpoints();
final userEndpoints = _CustomerEndpoints();
final transactEndpoints = _TransactEndpoints();
