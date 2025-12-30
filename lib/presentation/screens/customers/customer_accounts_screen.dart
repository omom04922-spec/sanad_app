import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/repositories/customers_repository_hybrid.dart';

/// شاشة إدارة حسابات العميل (متعدد العملات)
class CustomerAccountsScreen extends StatefulWidget {
  final String customerId;
  final String customerName;

  const CustomerAccountsScreen({
    super.key,
    required this.customerId,
    required this.customerName,
  });

  @override
  State<CustomerAccountsScreen> createState() =>
      _CustomerAccountsScreenState();
}

class _CustomerAccountsScreenState extends State<CustomerAccountsScreen> {
  final CustomersRepository _repository = CustomersRepository();
  List<Map<String, dynamic>> _accounts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  Future<void> _loadAccounts() async {
    print('\n💳 تحميل حسابات العميل: ${widget.customerName}');
    setState(() => _isLoading = true);
    try {
      final accounts = await _repository.getCustomerAccounts(widget.customerId);
      setState(() {
        _accounts = accounts;
        _isLoading = false;
      });
      print('✅ تم تحميل ${_accounts.length} حساب');
      if (_accounts.isNotEmpty) {
        print('📋 قائمة الحسابات:');
        for (var account in _accounts) {
          print('   - ${account['accountName']} (${account['currency']}) - رصيد: ${account['balance']}');
        }
      }
    } catch (e) {
      print('❌ خطأ في تحميل الحسابات: $e');
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في تحميل الحسابات: $e')),
        );
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('حسابات ${widget.customerName}'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadAccounts,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // معلومات العميل
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.person, size: 40),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.customerName,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const Text(
                                      'عرض كشف الحساب',
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // قائمة الحسابات
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'الحسابات',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: _showAddAccountDialog,
                        icon: const Icon(Icons.add),
                        label: const Text('إضافة حساب'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // عرض الحسابات
                  if (_accounts.isEmpty)
                    _buildEmptyState()
                  else
                    ..._accounts.map((account) => _buildAccountCard(
                          account['accountName'],
                          account['currency'],
                          (account['balance'] as num).toDouble(),
                          account['provider'],
                        )),

                  // إجمالي المديونيات
                  if (_accounts.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _buildTotalCard(),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _buildEmptyState() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Center(
          child: Column(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'لا توجد حسابات',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'اضغط "إضافة حساب" لإنشاء حساب جديد',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTotalCard() {
    // حساب الإجمالي لكل عملة
    Map<String, double> totals = {};
    for (var account in _accounts) {
      String currency = account['currency'];
      double balance = (account['balance'] as num).toDouble();
      totals[currency] = (totals[currency] ?? 0) + balance;
    }

    return Card(
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'إجمالي المديونيات',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            ...totals.entries.map((entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    '${entry.value.toStringAsFixed(2)} ${entry.key}',
                    style: TextStyle(
                      fontSize: entry.key == 'YER' ? 20 : 16,
                      fontWeight: entry.key == 'YER'
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: entry.key == 'YER'
                          ? Colors.orange.shade900
                          : Colors.grey[700],
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountCard(
    String accountName,
    String currency,
    double balance,
    String? provider,
  ) {
    final isDebit = balance > 0;
    final color = isDebit ? AppColors.payment : AppColors.receipt;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.account_balance_wallet,
            color: color,
          ),
        ),
        title: Text(accountName),
        subtitle: provider != null ? Text('المصرف: $provider') : null,
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${balance.toStringAsFixed(2)} $currency',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              isDebit ? 'مديون' : 'دائن',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        onTap: () {
          // TODO: Show account statement
        },
      ),
    );
  }

  void _showAddAccountDialog() {
    final accountNameController = TextEditingController();
    String selectedCurrency = AppConstants.currencyYemeni;
    final providerController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إضافة حساب جديد'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: accountNameController,
                decoration: const InputDecoration(
                  labelText: 'اسم الحساب',
                  hintText: 'حساب ريال يمني',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: selectedCurrency,
                decoration: const InputDecoration(
                  labelText: 'العملة',
                ),
                items: const [
                  DropdownMenuItem(
                    value: AppConstants.currencyYemeni,
                    child: Text('ريال يمني (YER)'),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.currencySaudi,
                    child: Text('ريال سعودي (SAR)'),
                  ),
                  DropdownMenuItem(
                    value: AppConstants.currencyUSD,
                    child: Text('دولار أمريكي (USD)'),
                  ),
                ],
                onChanged: (value) {
                  selectedCurrency = value!;
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: providerController,
                decoration: const InputDecoration(
                  labelText: 'المصرف (اختياري)',
                  hintText: 'الكريمي، التضامن، ...',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (accountNameController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('الرجاء إدخال اسم الحساب'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              print('\n💳 إضافة حساب جديد للعميل: ${widget.customerName}');
              print('   - اسم الحساب: ${accountNameController.text.trim()}');
              print('   - العملة: $selectedCurrency');
              
              Navigator.pop(context);
              
              try {
                await _repository.addAccount(
                  customerId: widget.customerId,
                  accountName: accountNameController.text.trim(),
                  currency: selectedCurrency,
                  provider: providerController.text.trim().isEmpty
                      ? null
                      : providerController.text.trim(),
                );

                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إضافة الحساب بنجاح'),
                      backgroundColor: Colors.green,
                    ),
                  );
                  
                  // إعادة تحميل الحسابات
                  print('🔄 إعادة تحميل الحسابات...');
                  await _repository.reload();
                  await _loadAccounts();
                }
              } catch (e) {
                print('❌ خطأ في إضافة الحساب: $e');
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('خطأ في إضافة الحساب: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }
}
