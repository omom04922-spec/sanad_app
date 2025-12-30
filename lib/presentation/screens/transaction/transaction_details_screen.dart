import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// شاشة تفاصيل السند (الفاتورة)
class TransactionDetailsScreen extends StatefulWidget {
  final String transactionId;

  const TransactionDetailsScreen({
    super.key,
    required this.transactionId,
  });

  @override
  State<TransactionDetailsScreen> createState() =>
      _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState
    extends State<TransactionDetailsScreen> {
  bool _canUndo = true; // TODO: Check if within 60 seconds

  @override
  Widget build(BuildContext context) {
    // TODO: Load transaction data from database
    final color = AppColors.receipt;
    final icon = Icons.call_received;
    final title = 'سند قبض';

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل السند'),
        backgroundColor: color,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareTransaction,
          ),
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: _printTransaction,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // رأس السند
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  // شعار المحل
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.receipt_long,
                      size: 40,
                      color: Colors.blue,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'جاري التحميل...',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Text(
                    'جاري التحميل...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // نوع السند
                  Row(
                    children: [
                      Icon(icon, color: color, size: 32),
                      const SizedBox(width: 12),
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // بيانات السند
                  _buildInfoCard([
                    _buildInfoRow('رقم السند', 'جاري التحميل...'),
                    _buildInfoRow('التاريخ', 'جاري التحميل...'),
                    _buildInfoRow('العميل', 'جاري التحميل...'),
                    _buildInfoRow('الحساب', 'جاري التحميل...'),
                  ]),

                  const SizedBox(height: 16),

                  // المبلغ
                  Card(
                    color: color.withValues(alpha: 0.1),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'المبلغ',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'جاري التحميل...',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // البيان
                  _buildInfoCard([
                    _buildInfoRow('البيان', 'جاري التحميل...'),
                  ]),

                  const SizedBox(height: 20),

                  // زر التراجع (إذا كان متاحاً)
                  if (_canUndo)
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _showUndoConfirmation,
                        icon: const Icon(Icons.undo, color: Colors.red),
                        label: const Text(
                          'التراجع عن السند',
                          style: TextStyle(color: Colors.red),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.red),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: children,
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: valueStyle ??
                const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  void _shareTransaction() {
    // TODO: Implement share
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('جاري المشاركة...')),
    );
  }

  void _printTransaction() {
    // TODO: Implement print/PDF
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('جاري الطباعة...')),
    );
  }

  void _showUndoConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تأكيد التراجع'),
        content: const Text(
          'هل أنت متأكد من التراجع عن هذا السند؟\n'
          'سيتم إرسال رسالة اعتذار للعميل.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Undo transaction
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم التراجع عن السند'),
                  backgroundColor: Colors.orange,
                ),
              );
            },
            child: const Text(
              'تراجع',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
