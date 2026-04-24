// هذا الكود بلغة Dart ويعرف شكل بيانات المستخدم في التطبيق
class UserModel {
  final String uid;    // المعرف الفريد من Firebase
  final String name;   // اسم الطالب أو المشرف
  final String email;  // البريد الإلكتروني
  final String role;   // (Student أو Admin) لتحديد الصلاحيات

  // "Constructor" لإنشاء كائن جديد من هذا الموديل
  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
  });

  // دالة لتحويل البيانات القادمة من Firebase (Map) إلى كائن (Object) يفهمه Flutter
  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      role: data['role'] ?? 'Student',
    );
  }

  // دالة لتحويل بيانات الكائن إلى (Map) لإرسالها وتخزينها في Firebase أو SQLite
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'role': role,
    };
  }
}