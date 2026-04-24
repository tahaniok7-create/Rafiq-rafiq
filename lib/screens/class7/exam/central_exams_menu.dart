import 'package:flutter/material.dart';

// ✅ التأكد من الاستيرادات الصحيحة
import 'package:rafiq/screens/class7/exam/exam2/exam21445.dart'; 
import 'package:rafiq/screens/class7/exam/exam1/amna_exam_screen.dart'; 
import 'package:rafiq/screens/class7/exam/exam1/exams_container_screen.dart'; 
import 'package:rafiq/screens/class7/exam/exam2/exam2_kim1446.dart'; 

class CentralExamsMenu extends StatelessWidget {
  final String categoryTitle;
  const CentralExamsMenu({super.key, required this.categoryTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          categoryTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFF97316),
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // --- 1. قسم الاختبارات النصفية (يحتوي على زرين فقط) ---
              _buildCategoryCard(
                context,
                "Midterm Exams",
                "الاختبارات النصفية",
                Icons.auto_stories_rounded,
                const Color(0xFF6366F1),
                [
                  ModelData("Midterm Model 1", "النموذج النصفي 1", const ExamsContainerScreen()),
                  ModelData("Midterm Model 2", "النموذج النصفي 2", const AmnaExamScreen()),
                ],
              ),
              
              const SizedBox(height: 25),
              
              // --- 2. قسم الاختبارات النهائية (يحتوي على زرين فقط) ---
              _buildCategoryCard(
                context,
                "Final Exams",
                "الاختبارات النهائية",
                Icons.workspace_premium_rounded,
                const Color(0xFFF43F5E),
                [
                  // ✅ الزر الأول يفتح صفحة كيم 1446 حصراً
                  ModelData(
                    "Final Exam - Model 1", 
                    "النموذج النهائي 1", 
                    const Exam2Kim1446(),
                  ),
                  // الزر الثاني يفتح النموذج النهائي الآخر
                  ModelData(
                    "Final Exam - Model 2", 
                    "النموذج النهائي 2", 
                    const Exam21445(),
                  ), 
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, String title, String arabic, IconData icon, Color color, List<ModelData> models) {
    return InkWell(
      onTap: () {
        // عند الضغط، ننتقل لصفحة فرعية تعرض فقط القائمة الممررة (زرين)
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SubModelsPage(
              title: arabic, 
              models: models, 
              themeColor: color,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          // ignore: deprecated_member_use
          border: Border.all(color: color.withOpacity(0.3), width: 2),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: color.withOpacity(0.1), 
              blurRadius: 10, 
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: color.withOpacity(0.1), 
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: color, size: 35),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(
                    arabic, 
                    style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade400, size: 20),
          ],
        ),
      ),
    );
  }
}

class SubModelsPage extends StatelessWidget {
  final String title;
  final List<ModelData> models;
  final Color themeColor;

  const SubModelsPage({
    super.key, 
    required this.title, 
    required this.models, 
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: themeColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: ListView.builder(
          itemCount: models.length, // سيظهر هنا زرين فقط بناءً على ما مررناه
          itemBuilder: (context, index) {
            final model = models[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                height: 90,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: themeColor,
                    elevation: 2,
                    side: BorderSide(color: themeColor, width: 1.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(builder: (context) => model.page),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        model.title, 
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                      Text(model.arabicTitle, style: TextStyle(fontSize: 15, color: themeColor)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ModelData {
  final String title;
  final String arabicTitle;
  final Widget page;
  ModelData(this.title, this.arabicTitle, this.page);
}