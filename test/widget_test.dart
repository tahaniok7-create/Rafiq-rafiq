import 'package:flutter/material.dart';

// 1. نقطة الانطلاق الرئيسية (Entry Point)
void main() {
  // التأكد من تهيئة جميع الخدمات قبل تشغيل التطبيق
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SmartEducationApp());
}

// 2. إعداد MaterialApp لتجنب الشاشة السوداء
class SmartEducationApp extends StatelessWidget {
  const SmartEducationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'نظام التعليم الذكي',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      // استدعاء شاشة تسجيل الدخول كبداية للتطبيق
      home: const ProfessionalLoginScreen(),
    );
  }
}

// 3. شاشة تسجيل الدخول (تمثل العملية 1 في DFD ومخطط النشاط)
class ProfessionalLoginScreen extends StatefulWidget {
  const ProfessionalLoginScreen({super.key});

  @override
  State<ProfessionalLoginScreen> createState() => _ProfessionalLoginScreenState();
}

class _ProfessionalLoginScreenState extends State<ProfessionalLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscureText = true;

  // منطق تسجيل الدخول بناءً على مخطط التتابع والنشاط
  Future<void> _submitLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // محاكاة الاتصال بـ Firebase Auth كما في المخططات
      await Future.delayed(const Duration(seconds: 2));

      setState(() => _isLoading = false);

      // بوابة القرار (Decision Gate) من مخطط النشاط
      // ملاحظة: يمكنك تغيير البريد هنا للتجربة
      if (_emailController.text == "admin@test.com") {
        _navigateToRole("admin");
      } else {
        _navigateToRole("student");
      }
    }
  }

  void _navigateToRole(String role) {
    // إظهار رسالة نجاح (التغذية الراجعة كما في مخطط التقييم)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم تسجيل الدخول بنجاح كـ $role")),
    );
    // هنا يتم الانتقال للعملية 2 أو 3 بناءً على مخطط DFD
  }

  @override
  Widget build(BuildContext context) {
    // استخدام Scaffold ضروري جداً لتجنب الشاشة السوداء
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // أيقونة تمثل كيان "المدرسة" من ERD
                  const Icon(Icons.school_rounded, size: 100, color: Color(0xFF1A237E)),
                  const SizedBox(height: 20),
                  const Text(
                    "منصة التعلم الذكي",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
                  ),
                  const SizedBox(height: 40),

                  // حقل البريد الإلكتروني (المرتبط بكيان User في ERD)
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: "البريد الإلكتروني",
                      prefixIcon: const Icon(Icons.email_outlined),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    validator: (v) => v!.isEmpty ? "يرجى إدخال البريد الإلكتروني" : null,
                  ),
                  const SizedBox(height: 20),

                  // حقل كلمة المرور
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscureText,
                    decoration: InputDecoration(
                      labelText: "كلمة المرور",
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscureText = !_obscureText),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    validator: (v) => v!.length < 6 ? "كلمة المرور قصيرة جداً" : null,
                  ),
                  const SizedBox(height: 30),

                  // زر الدخول (الذي يطلق تدفق البيانات في DFD)
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A237E),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        elevation: 2,
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("دخول النظام", style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () {}, // حالة استخدام: إنشاء حساب (Use Case)
                    child: const Text("ليس لديك حساب؟ سجل الآن"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}