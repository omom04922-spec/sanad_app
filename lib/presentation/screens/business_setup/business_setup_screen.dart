import 'package:flutter/material.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/app_constants.dart';

class BusinessSetupScreen extends StatefulWidget {
  const BusinessSetupScreen({super.key});

  @override
  State<BusinessSetupScreen> createState() => _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends State<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _phoneController = TextEditingController();
  
  String _selectedCurrency = AppConstants.currencyYemeni;
  File? _logoFile;

  @override
  void dispose() {
    _businessNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إعداد النشاط التجاري'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              'مرحباً بك في سند',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'الرجاء إدخال معلومات نشاطك التجاري',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Logo Upload
            Center(
              child: GestureDetector(
                onTap: _pickLogo,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[400]!),
                  ),
                  child: _logoFile != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            _logoFile!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_photo_alternate,
                              size: 40,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'إضافة شعار',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Business Name
            TextFormField(
              controller: _businessNameController,
              decoration: const InputDecoration(
                labelText: 'اسم المحل/الشركة',
                prefixIcon: Icon(Icons.business),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال اسم المحل';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Phone Number
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
                hintText: '777123456',
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'الرجاء إدخال رقم الهاتف';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Default Currency
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'العملة الافتراضية',
                prefixIcon: Icon(Icons.attach_money),
                border: OutlineInputBorder(),
              ),
              value: _selectedCurrency,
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
                setState(() {
                  _selectedCurrency = value!;
                });
              },
            ),
            const SizedBox(height: 30),

            // Save Button
            ElevatedButton(
              onPressed: _saveBusinessSettings,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text(
                'حفظ والمتابعة',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _pickLogo() {
    // TODO: Implement image picker
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('سيتم إضافة اختيار الصورة قريباً')),
    );
  }

  void _saveBusinessSettings() async {
    if (_formKey.currentState!.validate()) {
      print('\n💼 حفظ إعدادات الأعمال...');
      print('   - اسم المحل: ${_businessNameController.text}');
      print('   - رقم الهاتف: ${_phoneController.text}');
      print('   - العملة الافتراضية: $_selectedCurrency');
      
      try {
        // حفظ في SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('business_name', _businessNameController.text);
        await prefs.setString('business_phone', _phoneController.text);
        await prefs.setString('default_currency', _selectedCurrency);
        await prefs.setBool('business_setup_complete', true);
        
        print('✅ تم حفظ الإعدادات في SharedPreferences');
        
        // TODO: حفظ في Supabase أيضاً
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تم حفظ المعلومات بنجاح'),
              backgroundColor: Colors.green,
            ),
          );
          
          // الانتقال إلى Dashboard
          print('🏠 الانتقال إلى Dashboard');
          Navigator.of(context).pushReplacementNamed('/dashboard');
        }
      } catch (e) {
        print('❌ خطأ في حفظ الإعدادات: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('خطأ في حفظ المعلومات: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}
