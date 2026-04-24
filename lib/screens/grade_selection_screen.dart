import 'package:flutter/material.dart';
import 'class7/units_screen.dart'; 
// تأكد أن المسار هنا مطابق لمكان ملفك (لاحظ إزالة المسافة في اسم المجلد إن وجدت)
import 'class8/grade8_units_screen.dart'; 
import 'class9/grade9_units_screen.dart'; // تأكد أن المجلد اسمه class9 والملف grade9_units_screen.dart

class GradeSelectionScreen extends StatelessWidget {
  const GradeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7), 
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: _buildBackgroundCircle(220, const Color(0xFF4FC3F7).withOpacity(0.25)), 
          ),
          Positioned(
            bottom: 60,
            left: -80,
            child: _buildBackgroundCircle(280, const Color(0xFF29B6F6).withOpacity(0.15)),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                _buildHeaderIcon(),
                const SizedBox(height: 20),
                const Center(
                  child: Column(
                    children: [
                      Text('مرحباً بك مجدداً،', style: TextStyle(color: Colors.black45, fontSize: 18)),
                      SizedBox(height: 8),
                      Text('اختر مرحلتك الدراسية',
                        style: TextStyle(color: Color(0xFF37474F), fontSize: 26, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        // --- الصف السابع: يفتح UnitsScreen العامة ---
                        _buildCustomGradeButton(
                          context,
                          title: "الصف السابع",
                          subTitle: "7th Grade",
                          icon: Icons.filter_7,
                          baseColor: const Color(0xFF5C6BC0), 
                          accentColor: Colors.orangeAccent,
                          iconBoxColor: const Color(0xFFFFCCBC),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const UnitsScreen(gradeName: "الصف السابع", themeColor: Color(0xFF5C6BC0)),
                              ),
                            );
                          },
                        ),

                        // --- الصف الثامن: يفتح Grade8UnitsScreen الخاصة به ---
                        _buildCustomGradeButton(
                          context,
                          title: "الصف الثامن",
                          subTitle: "8th Grade",
                          icon: Icons.filter_8,
                          baseColor: const Color(0xFF26A69A), 
                          accentColor: Colors.purpleAccent,
                          iconBoxColor: const Color(0xFFE1BEE7),
                          onTap: () {
                            // التغيير هنا: استدعاء الكلاس Grade8UnitsScreen بدلاً من UnitsScreen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Grade8UnitsScreen(),
                              ),
                            );
                          },
                        ),

                        // --- الصف التاسع ---
                        // --- الصف التاسع ---
_buildCustomGradeButton(
  context,
  title: "الصف التاسع",
  subTitle: "9th Grade",
  icon: Icons.filter_9,
  baseColor: const Color(0xFF42A5F5), 
  accentColor: Colors.tealAccent,
  iconBoxColor: const Color(0xFFB2DFDB),
  onTap: () {
    // تم التعديل هنا لفتح صفحة وحدات الصف التاسع
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const Grade9UnitsScreen(), 
      ),
    );
  },
),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ... (بقية دوائر الخلفية والأيقونة العلوية كما هي في كودك)
  Widget _buildBackgroundCircle(double size, Color color) {
    return Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
  }

  Widget _buildHeaderIcon() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: const Icon(Icons.auto_stories, size: 50, color: Color(0xFF1976D2)),
    );
  }

  Widget _buildCustomGradeButton(
    BuildContext context, {
    required String title,
    required String subTitle,
    required IconData icon,
    required Color baseColor,
    required Color accentColor,
    required Color iconBoxColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: baseColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(25),
          onTap: onTap, 
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Container(
                  height: 60, width: 60,
                  decoration: BoxDecoration(color: iconBoxColor, borderRadius: BorderRadius.circular(18)),
                  child: Icon(icon, color: baseColor.withOpacity(0.8), size: 30),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text(subTitle, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}