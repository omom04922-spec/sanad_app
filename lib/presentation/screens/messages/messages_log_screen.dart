import 'package:flutter/material.dart';
import '../../../core/utils/serial_generator.dart';

/// شاشة سجل الرسائل
class MessagesLogScreen extends StatefulWidget {
  const MessagesLogScreen({super.key});

  @override
  State<MessagesLogScreen> createState() => _MessagesLogScreenState();
}

class _MessagesLogScreenState extends State<MessagesLogScreen> {
  String _filterChannel = 'ALL'; // ALL, WHATSAPP, SMS

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سجل الرسائل'),
      ),
      body: Column(
        children: [
          // شريط الفلترة
          _buildFilterChips(),

          // إحصائيات الرسائل
          _buildStatistics(),

          // قائمة الرسائل
          Expanded(
            child: _buildMessagesList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          FilterChip(
            label: const Text('الكل'),
            selected: _filterChannel == 'ALL',
            onSelected: (selected) {
              setState(() {
                _filterChannel = 'ALL';
              });
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.chat,
                  size: 16,
                  color: _filterChannel == 'WHATSAPP'
                      ? Colors.green
                      : Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text('واتساب'),
              ],
            ),
            selected: _filterChannel == 'WHATSAPP',
            onSelected: (selected) {
              setState(() {
                _filterChannel = 'WHATSAPP';
              });
            },
          ),
          const SizedBox(width: 8),
          FilterChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.sms,
                  size: 16,
                  color:
                      _filterChannel == 'SMS' ? Colors.blue : Colors.grey,
                ),
                const SizedBox(width: 4),
                const Text('SMS'),
              ],
            ),
            selected: _filterChannel == 'SMS',
            onSelected: (selected) {
              setState(() {
                _filterChannel = 'SMS';
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('المرسلة', '2', Colors.green),
          _buildStatItem('الفاشلة', '0', Colors.red),
          _buildStatItem('المتبقية', '98', Colors.blue),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildMessagesList() {
    // لا توجد بيانات - سيتم جلبها من قاعدة البيانات لاحقاً
    final messages = <Map<String, dynamic>>[];

    // تطبيق الفلتر
    final filteredMessages = messages.where((m) {
      if (_filterChannel != 'ALL' && m['channel'] != _filterChannel) {
        return false;
      }
      return true;
    }).toList();

    if (filteredMessages.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredMessages.length,
      itemBuilder: (context, index) {
        final message = filteredMessages[index];
        return _buildMessageCard(message);
      },
    );
  }

  Widget _buildMessageCard(Map<String, dynamic> message) {
    final isWhatsApp = message['channel'] == 'WHATSAPP';
    final icon = isWhatsApp ? Icons.chat : Icons.sms;
    final color = isWhatsApp ? Colors.green : Colors.blue;
    final status = message['status'];

    IconData statusIcon;
    Color statusColor;
    String statusText;

    switch (status) {
      case 'DELIVERED':
        statusIcon = Icons.check_circle;
        statusColor = Colors.green;
        statusText = 'تم التسليم';
        break;
      case 'SENT':
        statusIcon = Icons.check;
        statusColor = Colors.blue;
        statusText = 'تم الإرسال';
        break;
      case 'FAILED':
        statusIcon = Icons.error;
        statusColor = Colors.red;
        statusText = 'فشل';
        break;
      default:
        statusIcon = Icons.pending;
        statusColor = Colors.orange;
        statusText = 'قيد الإرسال';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          message['customer'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(statusIcon, size: 14, color: statusColor),
                const SizedBox(width: 4),
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 12,
                    color: statusColor,
                  ),
                ),
              ],
            ),
            Text(
              SerialGenerator.formatDate(message['sentAt']),
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        trailing: message['cost'] > 0
            ? Text(
                '${message['cost']} ر.ي',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              )
            : null,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'محتوى الرسالة:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    message['content'],
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        _resendMessage(message);
                      },
                      icon: const Icon(Icons.refresh, size: 16),
                      label: const Text('إعادة إرسال'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.message_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            'لا توجد رسائل',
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

  void _resendMessage(Map<String, dynamic> message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إعادة إرسال'),
        content: Text('هل تريد إعادة إرسال الرسالة إلى ${message['customer']}؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('جاري إعادة الإرسال...')),
              );
            },
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
  }
}
