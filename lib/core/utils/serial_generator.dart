import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

class SerialGenerator {
  static String generateSerial(String type, int sequence) {
    final year = DateTime.now().year;
    final prefix = type == AppConstants.transactionTypeReceipt
        ? AppConstants.receiptPrefix
        : AppConstants.paymentPrefix;
    
    final sequenceStr = sequence.toString().padLeft(4, '0');
    return '$prefix-$year-$sequenceStr';
  }

  static String formatCurrency(double amount, String currency) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '${formatter.format(amount)} $currency';
  }

  static String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd HH:mm').format(date);
  }

  static String formatDateArabic(DateTime date) {
    return DateFormat('yyyy/MM/dd - hh:mm a', 'ar').format(date);
  }
}
