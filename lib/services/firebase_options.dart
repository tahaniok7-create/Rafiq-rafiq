// استيراد كلاس FirebaseOptions المسؤول عن هيكلة بيانات الربط
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

// استيراد أدوات التحقق من نوع المنصة (Platform)
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  
  static FirebaseOptions get currentPlatform {
    
    // التعديل: نبدأ بفحص نظام التشغيل أولاً (Mobile/Desktop Platforms)
    switch (defaultTargetPlatform) {
      
      // الحالة الأولى: إذا اكتشف النظام أن المنصة هي أندرويد
      case TargetPlatform.android:
        return android; // يتم إرجاع إعدادات الأندرويد فوراً وينتهي الفحص

      // في حال لم يكن أندرويد، ننتقل للفحص التالي
      default:
        // فحص: هل التطبيق يعمل على متصفح ويب؟
        if (kIsWeb) {
          return web; // إرجاع إعدادات الويب
        }
        
        // إذا لم يكن أندرويد ولم يكن ويب، يتم رمي خطأ بعدم دعم المنصة
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // إعدادات الويب (تظل كما هي دون تغيير)
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAgm02h1T14asrBXVw7iIsM8O9F293eJ4I',
    appId: '1:615968819401:web:96e2a22904c000f1202518',
    messagingSenderId: '615968819401',
    projectId: 'rfiq10-bf8d4',
    authDomain: 'rfiq10-bf8d4.firebaseapp.com',
    storageBucket: 'rfiq10-bf8d4.firebasestorage.app',
  );

  // إعدادات الأندرويد (تظل كما هي دون تغيير)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAgm02h1T14asrBXVw7iIsM8O9F293eJ4I',
    appId: '1:615968819401:android:f18774ce08970ef1202518',
    messagingSenderId: '615968819401',
    projectId: 'rfiq10-bf8d4',
    storageBucket: 'rfiq10-bf8d4.firebasestorage.app',
  );
}