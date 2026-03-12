import 'package:agency_banking/features/home/home.dart';
import 'package:equatable/equatable.dart';

class TransferDto extends Equatable {
  final String accountNumber;
  final dynamic amount;
  final AccountModel account;

  const TransferDto({
    required this.accountNumber,
    required this.amount,
    required this.account,
  });

  factory TransferDto.fromJson(Map<String, dynamic> json) {
    return TransferDto(
      accountNumber: json['accountNumber'] as String,
      amount: (json['balance'] as num).toDouble(),
      account: AccountModel.empty(),
    );
  }

  factory TransferDto.empty() {
    return TransferDto(
      accountNumber: '',
      amount: 0,
      account: AccountModel.empty(),
    );
  }

  TransferDto copyWith({
    String? accountNumber,
    double? amount,
    AccountModel? account,
  }) {
    return TransferDto(
      accountNumber: accountNumber ?? this.accountNumber,
      amount: amount ?? this.amount,
      account: account ?? this.amount,
    );
  }

  bool get isEmpty => accountNumber.isEmpty && amount == 0;

  Map<String, dynamic> toJson() => {
    'accountNumber': accountNumber,
    'amount': amount,
  };

  @override
  List<Object> get props => [amount, accountNumber, account];
}

class TransferModel {
  final String transactionId;
  final bool status;

  const TransferModel({required this.transactionId, required this.status});

  factory TransferModel.fromJson(Map<String, dynamic> json) {
    return TransferModel(
      transactionId: json['transactionId'] ?? '',
      status: json['balance'] ?? false,
    );
  }

  factory TransferModel.empty() {
    return TransferModel(transactionId: '', status: false);
  }

  Map<String, dynamic> toJson() => {
    'transactionId': transactionId,
    'status': status,
  };
}
