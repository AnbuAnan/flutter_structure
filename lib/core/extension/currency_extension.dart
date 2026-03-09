import 'package:intl/intl.dart';

extension CurrencyExtension on String {
  String toCurrencyFormat() {
    NumberFormat formatter = NumberFormat.currency(
      name: "INR",
      locale: 'en_IN',
      decimalDigits: 0,
      symbol: '₹',
    );
    return formatter.format(this);
  }
}

extension DoubleToCurrencyExtension on double {
  String toCurrencyFormat() {
    NumberFormat formatter = NumberFormat.currency(
      name: "INR",
      locale: 'en_IN',
      decimalDigits: 0,
      symbol: '₹',
    );
    return formatter.format(toInt());
  }
}

extension DoubleToCurrencyExtensionWithoutsymbol on double {
  String toCurrencyFormatwithoutsymbol() {
    NumberFormat formatter = NumberFormat.currency(
      name: "INR",
      locale: 'en_IN',
      decimalDigits: 0,
      symbol: '',
    );
    return formatter.format(toInt());
  }
}

extension DoubleToCurrencyExtensionint on int {
  String toCurrencyFormatint() {
    NumberFormat formatter = NumberFormat.currency(
      name: "INR",
      locale: 'en_IN',
      decimalDigits: 0,
      symbol: '₹',
    );
    return formatter.format(toInt());
  }
}
