import 'package:intl/intl.dart';
import 'package:agency_banking/functional_util/functional_utils.dart';

/* Resource for number formatting 
https://www.ablebits.com/office-addins-blog/custom-excel-number-format/
https://symbl.cc/en/unicode/table/#miscellaneous-technical

*/
class Money {
  factory Money([CurrencyModel? currency]) {
    return Money._(currency ?? ngn);
  }

  Money._(CurrencyModel currency)
    : _currency = currency,
      _numberFormat = NumberFormat('#,###.00#', 'en_NG'),
      _currencyFormat = NumberFormat.currency(
        name: currency.name,
        locale: 'en_NG',
        symbol: '₦',
        decimalDigits: currency.minorUnits,
      );
  final NumberFormat _currencyFormat;
  final NumberFormat _numberFormat;
  final CurrencyModel _currency;

  /// returns a money instance without currency shortName/symbol
  Money normalized() => Money(_currency.copyWith(shortName: ''));

  /// use this to to get the integral value of a monetary input
  /// Eg usd $1.24 becomes 124 cents and vice versa for Naira to Kobo
  int getValue(num input) => input.round();

  String numFormatV(num input) => _numberFormat.format(input);

  String formatValue(num input) => _currencyFormat.format(input);
  String formatWithCurrencySymbol(
    num input, {
    String? currencyShortName,
    int setDec = 2,
  }) {
    final currencyFormat = NumberFormat.simpleCurrency(
      name: currencyShortName ?? _currency.shortName,
      decimalDigits: setDec, // Set the number of decimal places
    );

    return currencyFormat.format(input / 100);
  }

  int sanitizeAmountToKobo(String? value) {
    if (value == null) return 0;
    try {
      final newV = value
          .replaceAll(RegExp('[A-Za-b]+'), '')
          .replaceAll(',', '')
          .trim();
      final sanitizedAmount = getValue(double.parse(newV)).inKobo;
      return sanitizedAmount;
    } catch (_) {
      return 0;
    }
  }

  num sanitizeAmountToNaira(num? value) {
    if (value == null) return 0;
    try {
      final newV = value
          .toString()
          .replaceAll(RegExp('[A-Za-b]+'), '')
          .replaceAll(',', '')
          .trim();
      final sanitizedAmount = getValue(double.parse(newV)).inNaira;
      return sanitizedAmount;
    } catch (_) {
      return 0;
    }
  }

  static const _locale = 'en';
  String formatNumber(String s) {
    if (s.isEmpty) return '';
    return NumberFormat.decimalPattern(_locale).format(double.parse(s));
  }

  String get currency =>
      NumberFormat.compactSimpleCurrency(locale: _locale).currencySymbol;
}

class CurrencyModel {
  const CurrencyModel({
    required this.name,
    required this.shortName,
    required this.locale,
    required this.minorUnits,
    required this.flag,
  });
  final String name;
  final String shortName;
  final String locale;
  final int minorUnits;
  final String flag;

  CurrencyModel copyWith({
    String? name,
    String? shortName,
    String? locale,
    int? minorUnits,
    String? flag,
  }) {
    return CurrencyModel(
      name: name ?? this.name,
      shortName: shortName ?? this.shortName,
      locale: locale ?? this.locale,
      minorUnits: minorUnits ?? this.minorUnits,
      flag: flag ?? this.flag,
    );
  }
}

final ngn = CurrencyModel(
  name: 'naira',
  shortName: 'NGN',
  locale: 'en_NG',
  minorUnits:
      2, //https://help.sap.com/doc/d847860d561a47568a936d5f3cbeb9da/4.1/en-US/core_tool/Tools_MENU/Currencies/About_currencies.htm#:~:text=The%20minor%20currency%20unit%20has,have%20no%20minor%20currency%20unit.
  flag: '',
);

List<CurrencyModel> supportedCurrencyList() => [ngn];
