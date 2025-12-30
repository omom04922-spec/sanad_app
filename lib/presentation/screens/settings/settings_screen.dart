import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';
import '../business_setup/business_setup_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _themeMode = AppConstants.themeModeSystem;
  String _businessName = 'غير محدد';
  String _businessPhone = 'غير محدد';
  String _defaultCurrency = 'YER';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    print('\n⚙️ تحميل الإعدادات...');
    setState(() => _isLoading = true);
    
    try {
      final prefs = await SharedPreferences.getInstance();
      
      setState(() {
        _businessName = prefs.getString('business_name') ?? 'غير محدد';
        _businessPhone = prefs.getString('business_phone') ?? 'غير محدد';
        _defaultCurrency = prefs.getString('default_currency') ?? 'YER';
        _themeMode = prefs.getString('theme_mode') ?? AppConstants.themeModeSystem;
        _isLoading = false;
      });
      
      print('✅ تم تحميل الإعدادات:');
      print('   - اسم المحل: $_businessName');
      print('   - الهاتف: $_businessPhone');
      print('   - العملة: $_defaultCurrency');
      print('   - الثيم: $_themeMode');
    } catch (e) {
      print('❌ خطأ في تحميل الإعدادات: $e');
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadSettings,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              children: [
                // Business Profile Section
                _buildSectionHeader('معلومات النشاط التجاري'),
                ListTile(
                  leading: const Icon(Icons.business),
                  title: const Text('اسم المحل/الشركة'),
                  subtitle: Text(_businessName),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _editBusinessProfile,
                ),
                ListTile(
                  leading: const Icon(Icons.phone),
                  title: const Text('رقم الهاتف'),
                  subtitle: Text(_businessPhone),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _editBusinessProfile,
                ),
                ListTile(
                  leading: const Icon(Icons.attach_money),
                  title: const Text('العملة الافتراضية'),
                  subtitle: Text(_getCurrencyLabel(_defaultCurrency)),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _editBusinessProfile,
                ),
                const Divider(),

                // Theme Settings
                _buildSectionHeader('المظهر'),
                ListTile(
                  leading: const Icon(Icons.palette),
                  title: const Text('وضع المظهر'),
                  subtitle: Text(_getThemeModeLabel()),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: _showThemeModeDialog,
                ),
                const Divider(),

                // Subscription Info
                _buildSectionHeader('الاشتراك'),
                ListTile(
                  leading: const Icon(Icons.card_membership),
                  title: const Text('الباقة الحالية'),
                  subtitle: const Text('تجريبية'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Show subscription details
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.message),
                  title: const Text('الرسائل المتبقية'),
                  subtitle: const Text('∞ غير محدود'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Show message usage
                  },
                ),
                const Divider(),

                // Sync Settings
                _buildSectionHeader('المزامنة'),
                ListTile(
                  leading: const Icon(Icons.sync),
                  title: const Text('مزامنة الآن'),
                  subtitle: const Text('آخر مزامنة: لم يتم بعد'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Trigger sync
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('جاري المزامنة...')),
                    );
                  },
                ),
                const Divider(),

                // About Section
                _buildSectionHeader('حول التطبيق'),
                const ListTile(
                  leading: Icon(Icons.info),
                  title: Text('الإصدار'),
                  subtitle: Text('1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: const Text('المساعدة والدعم'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Show help
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('سياسة الخصوصية'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // TODO: Show privacy policy
                  },
                ),
                const SizedBox(height: 20),

                // Reset Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: OutlinedButton.icon(
                    onPressed: _showResetDialog,
                    icon: const Icon(Icons.restore, color: Colors.orange),
                    label: const Text(
                      'إعادة تعيين الإعدادات',
                      style: TextStyle(color: Colors.orange),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.orange),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  String _getThemeModeLabel() {
    switch (_themeMode) {
      case AppConstants.themeModeLight:
        return 'فاتح ☀️';
      case AppConstants.themeModeDark:
        return 'داكن 🌙';
      default:
        return 'حسب النظام ⚙️';
    }
  }

  String _getCurrencyLabel(String currency) {
    switch (currency) {
      case 'YER':
        return 'ريال يمني (YER)';
      case 'SAR':
        return 'ريال سعودي (SAR)';
      case 'USD':
        return 'دولار أمريكي (USD)';
      default:
        return currency;
    }
  }

  void _editBusinessProfile() async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const BusinessSetupScreen(),
      ),
    );
    
    if (result == true || mounted) {
      _loadSettings();
    }
  }

  Future<void> _saveThemeMode(String mode) async {
    print('\n🎨 تغيير الثيم إلى: $mode');
    
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('theme_mode', mode);
      
      setState(() {
        _themeMode = mode;
      });
      
      print('✅ تم حفظ الثيم');
      
      // TODO: تطبيق الثيم على التطبيق بالكامل
      // سيتم تطبيقه في main.dart لاحقاً
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم تغيير المظهر إلى ${_getThemeModeLabel()}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      print('❌ خطأ في حفظ الثيم: $e');
    }
  }

  void _showThemeModeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختر وضع المظهر'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.wb_sunny),
              title: const Text('فاتح ☀️'),
              trailing: _themeMode == AppConstants.themeModeLight
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                _saveThemeMode(AppConstants.themeModeLight);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.nightlight_round),
              title: const Text('داكن 🌙'),
              trailing: _themeMode == AppConstants.themeModeDark
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                _saveThemeMode(AppConstants.themeModeDark);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings_system_daydream),
              title: const Text('حسب النظام ⚙️'),
              trailing: _themeMode == AppConstants.themeModeSystem
                  ? const Icon(Icons.check, color: Colors.blue)
                  : null,
              onTap: () {
                _saveThemeMode(AppConstants.themeModeSystem);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إعادة تعيين الإعدادات'),
        content: const Text(
          'هل أنت متأكد من إعادة تعيين جميع الإعدادات؟\n'
          'سيتم حذف جميع البيانات والعودة إلى شاشة الإعداد الأولي.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              print('\n🔄 إعادة تعيين الإعدادات...');
              
              try {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                
                print('✅ تم مسح جميع الإعدادات');
                
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إعادة تعيين الإعدادات'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                  
                  // العودة إلى شاشة الإعداد
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/business-setup',
                    (route) => false,
                  );
                }
              } catch (e) {
                print('❌ خطأ في إعادة التعيين: $e');
              }
            },
            child: const Text(
              'إعادة تعيين',
              style: TextStyle(color: Colors.orange),
            ),
          ),
        ],
      ),
    );
  }
}
