import 'package:agency_banking/features/home/home.dart';

class SearchAccountsUseCase {
  final AccountRepository repository;

  SearchAccountsUseCase(this.repository);

  Future<List<AccountModel>> call(String query) async {
    return repository.searchAccounts(query);
  }
}
