import 'package:agency_banking/features/home/home.dart';

abstract class AccountLocalDataSource {
  Future<List<AccountModel>> searchAccounts(String query);
}

class AccountLocalDataSourceImpl implements AccountLocalDataSource {
  static const List<Map<String, dynamic>> _dummyAccounts = [
    {'accountNumber': '0123456789', 'name': 'Jane Doe', 'balance': 25000.00},
    {
      'accountNumber': '0234567891',
      'name': 'Michael Osei',
      'balance': 142500.75,
    },
    {'accountNumber': '0345678912', 'name': 'Abena Mensah', 'balance': 8750.50},
    {
      'accountNumber': '0456789123',
      'name': 'Kwame Boateng',
      'balance': 320000.00,
    },
    {'accountNumber': '0567891234', 'name': 'Ama Asante', 'balance': 55000.25},
    {'accountNumber': '0678912345', 'name': 'Kofi Adjei', 'balance': 17800.00},
    {'accountNumber': '0789123456', 'name': 'Efua Darko', 'balance': 99500.60},
    {'accountNumber': '0891234567', 'name': 'Yaw Tetteh', 'balance': 4200.00},
    {
      'accountNumber': '0912345678',
      'name': 'Akosua Frimpong',
      'balance': 213000.90,
    },
    {'accountNumber': '0123498765', 'name': 'Nana Ofori', 'balance': 67800.00},
    {'accountNumber': '0198765432', 'name': 'Adwoa Quaye', 'balance': 15300.45},
    {
      'accountNumber': '0287654321',
      'name': 'Fiifi Antwi',
      'balance': 450000.00,
    },
    {'accountNumber': '0376543210', 'name': 'Mansa Owusu', 'balance': 32100.75},
    {
      'accountNumber': '0465432109',
      'name': 'Adjoa Nkrumah',
      'balance': 88800.30,
    },
    {
      'accountNumber': '0554321098',
      'name': 'Kojo Amponsah',
      'balance': 11200.00,
    },
    {'accountNumber': '0643210987', 'name': 'Afia Bonsu', 'balance': 165000.00},
    {
      'accountNumber': '0732109876',
      'name': 'Ekow Acheampong',
      'balance': 7600.50,
    },
    {
      'accountNumber': '0821098765',
      'name': 'Serwa Amoah',
      'balance': 280000.20,
    },
    {'accountNumber': '0910987654', 'name': 'Nii Armar', 'balance': 43500.00},
    {
      'accountNumber': '0109876543',
      'name': 'Akua Dankwa',
      'balance': 122750.80,
    },
    {
      'accountNumber': '0198761234',
      'name': 'Kwabena Asare',
      'balance': 9100.00,
    },
    {
      'accountNumber': '0287652345',
      'name': 'Ohemaa Sarpong',
      'balance': 510000.00,
    },
    {
      'accountNumber': '0376543456',
      'name': 'Yoofi Barimah',
      'balance': 25600.40,
    },
    {'accountNumber': '0465434567', 'name': 'Akosua Poku', 'balance': 77300.15},
    {
      'accountNumber': '0554325678',
      'name': 'Kwesi Laryea',
      'balance': 190000.00,
    },
  ];

  @override
  Future<List<AccountModel>> searchAccounts(String query) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 600));

    if (query.isEmpty) return [];

    final results = _dummyAccounts
        .where((acc) => (acc['accountNumber'] as String).contains(query))
        .map((acc) => AccountModel.fromJson(acc))
        .toList();

    return results;
  }
}
