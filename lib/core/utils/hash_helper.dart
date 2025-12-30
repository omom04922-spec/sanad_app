import 'dart:convert';
import 'package:crypto/crypto.dart';

class HashHelper {
  static const String _secretKey = 'SANAD_SECRET_KEY_2024';

  static String generateTransactionHash({
    required String id,
    required double amount,
    required double oldBalance,
    required String customerId,
  }) {
    final data = '$id$amount$oldBalance$customerId$_secretKey';
    final bytes = utf8.encode(data);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static bool verifyTransactionHash({
    required String id,
    required double amount,
    required double oldBalance,
    required String customerId,
    required String hash,
  }) {
    final calculatedHash = generateTransactionHash(
      id: id,
      amount: amount,
      oldBalance: oldBalance,
      customerId: customerId,
    );
    return calculatedHash == hash;
  }

  static String generateHmac(String payload) {
    final key = utf8.encode(_secretKey);
    final bytes = utf8.encode(payload);
    final hmac = Hmac(sha256, key);
    final digest = hmac.convert(bytes);
    return digest.toString();
  }
}
