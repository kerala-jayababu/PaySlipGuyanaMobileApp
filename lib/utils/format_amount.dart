import 'package:intl/intl.dart';

String formatAmount(num value) {
  final formatter = NumberFormat('#,##0.00', 'en_US');
  return formatter.format(value);
}
