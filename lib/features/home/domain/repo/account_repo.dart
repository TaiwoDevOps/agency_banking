import 'package:agency_banking/features/home/home.dart';

abstract class AccountRepository {
  Future<List<AccountModel>> searchAccounts(String query);
}

class AccountRepositoryImpl implements AccountRepository {
  final AccountLocalDataSource localDataSource;

  AccountRepositoryImpl(this.localDataSource);

  @override
  Future<List<AccountModel>> searchAccounts(String query) async {
    return localDataSource.searchAccounts(query);
  }
}
