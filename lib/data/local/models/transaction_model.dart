class TransactionModel {
  final String id;
  final String serialNumber;
  final String transactionType;
  final String customerId;
  final String accountId;
  final double amount;
  final String currency;
  final double oldBalance;
  final double newBalance;
  final String? reference;
  final double? exchangeRate;
  final DateTime transactionDate;
  final DateTime? undoUntil;
  final bool isUndone;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool deleted;
  final String? hash;

  TransactionModel({
    required this.id,
    required this.serialNumber,
    required this.transactionType,
    required this.customerId,
    required this.accountId,
    required this.amount,
    required this.currency,
    required this.oldBalance,
    required this.newBalance,
    this.reference,
    this.exchangeRate,
    required this.transactionDate,
    this.undoUntil,
    this.isUndone = false,
    required this.createdAt,
    required this.updatedAt,
    this.deleted = false,
    this.hash,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serial_number': serialNumber,
      'transaction_type': transactionType,
      'customer_id': customerId,
      'account_id': accountId,
      'amount': amount,
      'currency': currency,
      'old_balance': oldBalance,
      'new_balance': newBalance,
      'reference': reference,
      'exchange_rate': exchangeRate,
      'transaction_date': transactionDate.toIso8601String(),
      'undo_until': undoUntil?.toIso8601String(),
      'is_undone': isUndone,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'deleted': deleted,
      'hash': hash,
    };
  }

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      serialNumber: json['serial_number'],
      transactionType: json['transaction_type'],
      customerId: json['customer_id'],
      accountId: json['account_id'],
      amount: json['amount'].toDouble(),
      currency: json['currency'],
      oldBalance: json['old_balance'].toDouble(),
      newBalance: json['new_balance'].toDouble(),
      reference: json['reference'],
      exchangeRate: json['exchange_rate']?.toDouble(),
      transactionDate: DateTime.parse(json['transaction_date']),
      undoUntil: json['undo_until'] != null 
          ? DateTime.parse(json['undo_until']) 
          : null,
      isUndone: json['is_undone'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      deleted: json['deleted'] ?? false,
      hash: json['hash'],
    );
  }
}
