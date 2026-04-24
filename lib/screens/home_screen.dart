import 'package:flutter/material.dart';
import 'class7/units_screen.dart';
import 'class8/grade8_units_screen.dart';
import 'class9/grade9_units_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // الألوان المستوحاة من تصميمك الأول
    const Color primaryLightColor = Color.fromARGB(255, 50, 187, 214);
    const Color backgroundGray = Color(0xFFF5F5F7);

    return Scaffold(
      backgroundColor: backgroundGray, 
      body: Stack(
        children: [
          // 1. الدوائر العائمة في الخلفية (نفس نمط التصميم الثاني)
          Positioned(
            top: -50,
            right: -50,
            child: _buildBackgroundCircle(220, primaryLightColor.withOpacity(0.25)), 
          ),
          Positioned(
            bottom: 60,
            left: -80,
            child: _buildBackgroundCircle(280, primaryLightColor.withOpacity(0.15)),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                
                // الأيقونة العلوية بشكلها الجديد
                _buildHeaderIcon(primaryLightColor),
                
                const SizedBox(height: 20),
                
                const Center(
                  child: Column(
                    children: [
                      Text('أهلاً بك في رفيقك،', 
                        style: TextStyle(color: Colors.black45, fontSize: 18)),
                      SizedBox(height: 8),
                      Text('اختر مرحلتك الدراسية',
                        style: TextStyle(
                          color: Color(0xFF37474F), 
                          fontSize: 26, 
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // قائمة الأزرار القابلة للتمرير
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      children: [
                        // زر الصف السابع
                        _buildCustomGradeButton(
                          context,
                          title: "الصف السابع",
                          subTitle: "7th Grade",
                          icon: Icons.filter_7,
                          baseColor: primaryLightColor,
                          iconBoxColor: const Color.fromARGB(255, 220, 243, 248),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const UnitsScreen(
                                  gradeName: "الصف السابع", 
                                  themeColor: primaryLightColor
                                ),
                              ),
                            );
                          },
                        ),

                        // زر الصف الثامن
                        _buildCustomGradeButton(
                          context,
                          title: "الصف الثامن",
                          subTitle: "8th Grade",
                          icon: Icons.filter_8,
                          baseColor: primaryLightColor,
                          iconBoxColor: const Color.fromARGB(255, 220, 243, 248),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const Grade8UnitsScreen()),
                            );
                          },
                        ),

                        // زر الصف التاسع
                        _buildCustomGradeButton(
                          context,
                          title: "الصف التاسع",
                          subTitle: "9th Grade",
                          icon: Icons.filter_9,
                          baseColor: primaryLightColor,
                          iconBoxColor: const Color.fromARGB(255, 220, 243, 248),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const Grade9UnitsScreen()),
                            );
                          },
                        ),
                        
                        const SizedBox(height: 20),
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

  // دوائر الخلفية
  Widget _buildBackgroundCircle(double size, Color color) {
    return Container(
      width: size, 
      height: size, 
      decoration: BoxDecoration(color: color, shape: BoxShape.circle)
    );
  }

  // أيقونة الهيدر العلوية
  Widget _buildHeaderIcon(Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white, 
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
        ]
      ),
      child: Icon(Icons.auto_stories, size: 50, color: color),
    );
  }

  // بناء أزرار الصفوف بتصميم البطاقات الحديثة
  Widget _buildCustomGradeButton(
    BuildContext context, {
    required String title,
    required String subTitle,
    required IconData icon,
    required Color baseColor,
    required Color iconBoxColor,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: baseColor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: baseColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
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
                  decoration: BoxDecoration(
                    color: iconBoxColor, 
                    borderRadius: BorderRadius.circular(18)
                  ),
                  child: Icon(icon, color: baseColor.withOpacity(0.8), size: 30),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, 
                        style: const TextStyle(
                          color: Colors.white, 
                          fontSize: 20, 
                          fontWeight: FontWeight.bold
                        )
                      ),
                      Text(subTitle, 
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8), 
                          fontSize: 14
                        )
                      ),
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