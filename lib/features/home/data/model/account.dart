import 'package:equatable/equatable.dart';

class AccountModel extends Equatable {
  final String accountNumber;
  final String name;
  final double balance;

  const AccountModel({
    required this.accountNumber,
    required this.name,
    required this.balance,
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      accountNumber: json['accountNumber'] as String,
      name: json['name'] as String,
      balance: (json['balance'] as num).toDouble(),
    );
  }

  factory AccountModel.empty() {
    return AccountModel(accountNumber: '', balance: 0, name: '');
  }

  bool get isEmpty => accountNumber.isEmpty && balance == 0 && name.isEmpty;

  Map<String, dynamic> toJson() => {
    'accountNumber': accountNumber,
    'name': name,
    'balance': balance,
  };

  @override
  List<Object> get props => [accountNumber, name, balance];
}
