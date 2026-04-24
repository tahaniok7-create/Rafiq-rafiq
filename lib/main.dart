import 'package:flutter/material.dart'; // استيراد مكتبة التصميم الأساسية من Flutter
import 'package:firebase_core/firebase_core.dart'; // استيراد المكتبة الأساسية لتشغيل خدمات Firebase
import 'package:firebase_auth/firebase_auth.dart'; // استيراد مكتبة الهوية والمصادقة (تسجيل الدخول)
import 'services/firebase_options.dart'; // استيراد ملف الإعدادات الذي يحتوي على مفاتيح الربط (API Keys)
import 'screens/grade_selection_screen.dart'; // استيراد شاشة اختيار الصفوف (تظهر بعد تسجيل الدخول)
import 'screens/login_screen.dart'; // استيراد شاشة تسجيل الدخول (تظهر للمستخدم الجديد)

/// نقطة انطلاق التطبيق - الدالة main
/// تم استخدام async لأن تهيئة Firebase تتطلب انتظار (await)
Future<void> main() async {
  // التأكد من أن جميع أدوات Flutter (الروابط) جاهزة قبل البدء بأي كود برمجى
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    // البدء الفعلي لربط التطبيق بـ Firebase باستخدام الإعدادات المحددة للمنصة الحالية
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // في حال حدوث أي خطأ أثناء الربط، سيتم طباعته في وحدة التحكم (Console)
    debugPrint("خطأ في تهيئة Firebase: $e");
  }

  // تشغيل ويدجت التطبيق الرئيسية
  runApp(const MyApp());
}

/// كلاس MyApp: هو الجذر الأساسي لشجرة الويدجت في تطبيقك
class MyApp extends StatelessWidget {
  const MyApp({super.key}); // المنشئ (Constructor) مع مفتاح فريد لتعريف الويدجت

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Educational App', // اسم التطبيق الذي يظهر في مدير المهام
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blue, // اللون الأساسي للتطبيق
        useMaterial3: true, // تفعيل لغة التصميم الثالثة والأحدث من جوجل
      ),
      // تحديد شاشة البداية لتكون AuthWrapper التي تفحص حالة المستخدم
      home: const AuthWrapper(), 
    );
  }
}

/// كلاس AuthWrapper: يعمل كـ "حارس بوابه" 
/// يقرر هل نأخذ المستخدم لشاشة الدخول أم لشاشة اختيار الصفوف
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // استخدام StreamBuilder لمراقبة تدفق البيانات المباشر من Firebase
    return StreamBuilder<User?>(
      // الاستماع لتغييرات حالة المستخدم (سجل دخول، سجل خروج، انتهت جلسته)
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        
        // 1. حالة الانتظار (Waiting State):
        // إذا كان التطبيق لا يزال يتصل بـ Firebase ليعرف حالة الجلسة
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              // عرض دائرة تحميل في منتصف الشاشة
              child: CircularProgressIndicator(),
            ),
          );
        }

        // 2. حالة وجود بيانات (User Found):
        // إذا وجد "لقطة" (snapshot) تحتوي على بيانات مستخدم، فهذا يعني أنه مسجل دخول
        if (snapshot.hasData) {
          return const GradeSelectionScreen(); // توجيهه لشاشة الصفوف
        }

        // 3. حالة عدم وجود بيانات (No User):
        // إذا كان الـ snapshot فارغاً، فهذا يعني أن المستخدم لم يسجل دخوله بعد
        return const LoginScreen(); // توجيهه لشاشة تسجيل الدخول
      },
    );
  }
}