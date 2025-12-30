import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/serial_generator.dart';
import 'transaction_details_screen.dart';

/// شاشة قائمة السندات
class TransactionsListScreen extends StatefulWidget {
  const TransactionsListScreen({super.key});

  @override
  State<TransactionsListScreen> createState() => _TransactionsListScreenState();
}

class _TransactionsListScreenState extends State<TransactionsListScreen> {
  String _filterType = 'ALL'; // ALL, RECEIPT, PAYMENT
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('السندات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // شريط الفلترة
          _buildFilterChips(),

          // قائمة السندات
          Expanded(
            child: _buildTransactionsList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            FilterChip(
              label: const Text('الكل'),
              selected: _filterType == 'ALL',
              onSelected: (selected) {
                setState(() {
                  _filterType = 'ALL';
                });
              },
            ),
            const SizedBox(width: 8),
            FilterChip(
              label: const Text('سندات قبض'),
              selected: _filterType == 'RECEIPT',
              selectedColor: AppColors.receipt.withValues(alpha: 0.2),
              onSelected: (selected) {
                setState(() {
                  _filterType = 'RECEIPT';
                });
              },
            ),
            const SizedBox(width: 8),
            FilterChip(
              label: const Text('سندات صرف'),
              selected: _filterType == 'PAYMENT',
              selectedColor: AppColors.payment.withValues(alpha: 0.2),
              onSelected: (selected) {
                setState(() {
                  _filterType = 'PAYMENT';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionsList() {
    // TODO: Load from database
    final transactions = <Map<String, dynamic>>[];

    // تطبيق الفلتر
    final filteredTransactions = transactions.where((t) {
      if (_filterType != 'ALL' && t['type'] != _filterType) {
        return false;
      }
      return true;
    }).toList();

    if (filteredTransactions.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredTransactions.length,
      itemBuilder: (context, index) {
        final transaction = filteredTransactions[index];
        return _buildTransactionCard(transaction);
      },
    );
  }

  Widget _buildTransactionCard(Map<String, dynamic> transaction) {
    final isReceipt = transaction['type'] == 'RECEIPT';
    final color = isReceipt ? AppColors.receipt : AppColors.payment;
    final icon = isReceipt ? Icons.call_received : Icons.call_made;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          transaction['serial'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(transaction['customer']),
            Text(
              transaction['reference'],
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              SerialGenerator.formatDate(transaction['date']),
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        trailing: Text(
          SerialGenerator.formatCurrency(
            transaction['amount'],
            transaction['currency'],
          ),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => TransactionDetailsScreen(
                transactionId: transaction['id'],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'لا توجد سندات',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تصفية السندات'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('من تاريخ'),
              subtitle: Text(_startDate != null
                  ? SerialGenerator.formatDate(_startDate!)
                  : 'غير محدد'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _startDate ?? DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    _startDate = date;
                  });
                }
              },
            ),
            ListTile(
              title: const Text('إلى تاريخ'),
              subtitle: Text(_endDate != null
                  ? SerialGenerator.formatDate(_endDate!)
                  : 'غير محدد'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _endDate ?? DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    _endDate = date;
                  });
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _startDate = null;
                _endDate = null;
              });
              Navigator.pop(context);
            },
            child: const Text('إعادة تعيين'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {});
            },
            child: const Text('تطبيق'),
          ),
        ],
      ),
    );
  }
}
