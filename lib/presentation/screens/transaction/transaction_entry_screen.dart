import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';

class TransactionEntryScreen extends StatefulWidget {
  final String transactionType;

  const TransactionEntryScreen({
    super.key,
    required this.transactionType,
  });

  @override
  State<TransactionEntryScreen> createState() => _TransactionEntryScreenState();
}

class _TransactionEntryScreenState extends State<TransactionEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _referenceController = TextEditingController();
  
  String? _selectedCustomer;
  String? _selectedAccount;
  bool _sendNotification = true;
  DateTime _transactionDate = DateTime.now();

  @override
  void dispose() {
    _amountController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isReceipt = widget.transactionType == AppConstants.transactionTypeReceipt;
    final color = isReceipt ? AppColors.receipt : AppColors.payment;
    final title = isReceipt ? 'سند قبض' : 'سند صرف';
    final icon = isReceipt ? Icons.call_received : Icons.call_made;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: color,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Transaction Type Indicator
            Card(
              color: color.withValues(alpha: 0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(icon, color: color, size: 32),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                        Text(
                          'رقم السند: سيتم توليده تلقائياً',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Customer Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'اختر العميل',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              value: _selectedCustomer,
              items: const [
                // TODO: Load from database
              ],
              onChanged: (value) {
                setState(() {
                  _selectedCustomer = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء اختيار العميل';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Account Selection
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'اختر الحساب',
                prefixIcon: Icon(Icons.account_balance_wallet),
                border: OutlineInputBorder(),
              ),
              value: _selectedAccount,
              items: const [
                // TODO: Load customer accounts
              ],
              onChanged: (value) {
                setState(() {
                  _selectedAccount = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء اختيار الحساب';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Amount Input
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'المبلغ',
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(),
                hintText: '0.00',
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال المبلغ';
                }
                final amount = double.tryParse(value);
                if (amount == null || amount <= 0) {
                  return 'الرجاء إدخال مبلغ صحيح';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Reference/Note
            TextFormField(
              controller: _referenceController,
              decoration: const InputDecoration(
                labelText: 'البيان (اختياري)',
                prefixIcon: Icon(Icons.note),
                border: OutlineInputBorder(),
                hintText: 'سبب العملية',
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),

            // Transaction Date
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('تاريخ السند'),
              subtitle: Text(
                '${_transactionDate.year}-${_transactionDate.month.toString().padLeft(2, '0')}-${_transactionDate.day.toString().padLeft(2, '0')}',
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _transactionDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() {
                    _transactionDate = date;
                  });
                }
              },
            ),
            const Divider(),

            // Send Notification Toggle
            SwitchListTile(
              title: const Text('إرسال إشعار للعميل'),
              subtitle: const Text('سيتم إرسال رسالة فور حفظ السند'),
              value: _sendNotification,
              onChanged: (value) {
                setState(() {
                  _sendNotification = value;
                });
              },
              secondary: const Icon(Icons.notifications_active),
            ),
            const SizedBox(height: 30),

            // Save Button
            ElevatedButton(
              onPressed: _saveTransaction,
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'حفظ السند',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveTransaction() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement save logic
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('جاري حفظ السند...'),
          duration: Duration(seconds: 2),
        ),
      );
      
      // Navigate back after save
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.of(context).pop();
        }
      });
    }
  }
}
