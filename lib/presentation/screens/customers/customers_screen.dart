import 'package:flutter/material.dart';
import 'package:sanad_app/data/repositories/customers_repository_hybrid.dart';
import 'customer_form_screen.dart';
import 'customer_accounts_screen.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  final TextEditingController _searchController = TextEditingController();
  final CustomersRepository _repository = CustomersRepository();
  String _searchQuery = '';
  List<Map<String, dynamic>> _customers = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCustomers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCustomers() async {
    print('\n🔄 تحميل قائمة العملاء...');
    setState(() => _isLoading = true);
    try {
      final customers = _searchQuery.isEmpty
          ? await _repository.getAllCustomersWithBalances()
          : await _repository.searchCustomers(_searchQuery);
      setState(() {
        _customers = customers;
        _isLoading = false;
      });
      print('✅ تم عرض ${_customers.length} عميل في الشاشة');
    } catch (e) {
      print('❌ خطأ في تحميل العملاء: $e');
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('خطأ في تحميل البيانات: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة العملاء'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              _showSearchDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // شريط البحث
          if (_searchQuery.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.blue.shade50,
              child: Row(
                children: [
                  const Icon(Icons.search, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('البحث عن: $_searchQuery'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () {
                      setState(() {
                        _searchQuery = '';
                      });
                      _loadCustomers();
                    },
                  ),
                ],
              ),
            ),

          // قائمة العملاء
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _buildCustomersList(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          print('\n📝 فتح نموذج إضافة عميل...');
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const CustomerFormScreen(),
            ),
          );
          print('📥 العودة من نموذج الإضافة - النتيجة: $result');
          if (result == true) {
            print('🔄 إعادة تحميل البيانات بعد الإضافة...');
            // إعادة تحميل البيانات من Supabase
            await _repository.reload();
            await _loadCustomers();
          }
        },
        icon: const Icon(Icons.person_add),
        label: const Text('إضافة عميل'),
      ),
    );
  }

  Widget _buildCustomersList() {
    if (_customers.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      onRefresh: _loadCustomers,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _customers.length,
        itemBuilder: (context, index) {
          final customer = _customers[index];
          return _buildCustomerCard(customer);
        },
      ),
    );
  }

  Widget _buildCustomerCard(Map<String, dynamic> customer) {
    final balance = customer['balance'] as double;
    final hasDebt = balance > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              hasDebt ? Colors.orange.shade100 : Colors.green.shade100,
          child: Icon(
            Icons.person,
            color: hasDebt ? Colors.orange.shade700 : Colors.green.shade700,
          ),
        ),
        title: Text(
          customer['name'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(customer['phone']),
            Text(
              '${customer['accounts']} حساب',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${balance.toStringAsFixed(0)} ${customer['currency']}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color:
                    hasDebt ? Colors.orange.shade700 : Colors.green.shade700,
              ),
            ),
            Text(
              hasDebt ? 'مديون' : 'مسدد',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        onTap: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => CustomerAccountsScreen(
                customerId: customer['id'],
                customerName: customer['name'],
              ),
            ),
          );
          // تحديث البيانات عند العودة
          await _repository.reload();
          await _loadCustomers();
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
            Icons.people_outline,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          Text(
            _searchQuery.isEmpty ? 'لا يوجد عملاء' : 'لا توجد نتائج',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _searchQuery.isEmpty
                ? 'ابدأ بإضافة عميل جديد'
                : 'جرب البحث بكلمات أخرى',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('البحث عن عميل'),
        content: TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: 'اسم العميل أو رقم الهاتف',
            prefixIcon: Icon(Icons.search),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _searchQuery = _searchController.text;
              });
              Navigator.pop(context);
              _loadCustomers();
            },
            child: const Text('بحث'),
          ),
        ],
      ),
    );
  }
}
