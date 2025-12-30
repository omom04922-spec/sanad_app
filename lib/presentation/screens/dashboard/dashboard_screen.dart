import 'package:flutter/material.dart';
import 'package:sanad_app/data/repositories/customers_repository_hybrid.dart';
import '../../widgets/dashboard_card.dart';
import '../../widgets/quick_action_button.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final CustomersRepository _repository = CustomersRepository();
  bool _isLoading = true;
  double _totalDebt = 0.0;
  int _customersCount = 0;
  int _transactionsCount = 0;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    setState(() => _isLoading = true);
    try {
      // إعادة تحميل البيانات من Supabase
      await _repository.reload();
      
      final customers = await _repository.getAllCustomersWithBalances();
      
      double totalDebt = 0;
      for (var customer in customers) {
        totalDebt += (customer['balance'] as num).toDouble();
      }

      setState(() {
        _totalDebt = totalDebt;
        _customersCount = customers.length;
        _transactionsCount = 0; // TODO: سيتم حسابه من جدول السندات لاحقاً
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('سند | SANAD'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadDashboardData,
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).pushNamed('/settings');
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadDashboardData,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistics Cards
                    Row(
                      children: [
                        Expanded(
                          child: DashboardCard(
                            title: 'إجمالي المديونيات',
                            value: _totalDebt.toStringAsFixed(0),
                            currency: 'YER',
                            icon: Icons.account_balance_wallet,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DashboardCard(
                            title: 'عدد العملاء',
                            value: _customersCount.toString(),
                            icon: Icons.people,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: DashboardCard(
                            title: 'عدد السندات',
                            value: _transactionsCount.toString(),
                            icon: Icons.receipt_long,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: DashboardCard(
                            title: 'الرسائل المتبقية',
                            value: '∞',
                            icon: Icons.message,
                            color: Colors.purple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Quick Actions
                    const Text(
                      'إجراءات سريعة',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: QuickActionButton(
                            label: 'سند قبض',
                            icon: Icons.call_received,
                            color: Colors.green,
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed('/transaction/receipt');
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: QuickActionButton(
                            label: 'سند صرف',
                            icon: Icons.call_made,
                            color: Colors.red,
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed('/transaction/payment');
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: QuickActionButton(
                            label: 'إضافة عميل',
                            icon: Icons.person_add,
                            color: Colors.blue,
                            onPressed: () async {
                              final result = await Navigator.of(context)
                                  .pushNamed('/customer/add');
                              if (result == true) {
                                _loadDashboardData();
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: QuickActionButton(
                            label: 'عرض العملاء',
                            icon: Icons.people,
                            color: Colors.teal,
                            onPressed: () async {
                              await Navigator.of(context).pushNamed('/customers');
                              _loadDashboardData();
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Recent Transactions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'آخر العمليات',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed('/transactions');
                          },
                          child: const Text('عرض الكل'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildEmptyState(),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'العملاء',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'السندات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: 'الرسائل',
          ),
        ],
        onTap: (index) async {
          switch (index) {
            case 0:
              break;
            case 1:
              await Navigator.of(context).pushNamed('/customers');
              _loadDashboardData();
              break;
            case 2:
              Navigator.of(context).pushNamed('/transactions');
              break;
            case 3:
              Navigator.of(context).pushNamed('/messages');
              break;
          }
        },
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
                Icons.receipt_long_outlined,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'لا توجد عمليات بعد',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'ابدأ بإنشاء سند قبض أو صرف',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
