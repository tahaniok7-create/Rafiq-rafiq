import 'package:flutter/material.dart';
import 'package:rafiq/screens/class7/exam/central_exams_menu.dart'; 

class CentralExamsDashboard extends StatelessWidget {
  const CentralExamsDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Central Exams", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFFF97316), 
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Choose Exam Category", 
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
            const SizedBox(height: 20),
            
            _buildCategoryCard(
              context,
              title: "Midterm Exams",
              subtitle: "First & Second term tests",
              icon: Icons.pie_chart_rounded,
              color: Colors.blueAccent,
              onTap: () => _navigateToMenu(context, "Midterm Exams"),
            ),
            
            const SizedBox(height: 16),
            
            _buildCategoryCard(
              context,
              title: "Final Exams",
              subtitle: "End of year comprehensive tests",
              icon: Icons.gavel_rounded, // ✅ تم تصحيح الخطأ هنا (حرف g صغير)
              color: Colors.redAccent,
              onTap: () => _navigateToMenu(context, "Final Exams"),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToMenu(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CentralExamsMenu(categoryTitle: title)),
    );
  }

  Widget _buildCategoryCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          // ignore: deprecated_member_use
          boxShadow: [BoxShadow(color: color.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 5))],
          // ignore: deprecated_member_use
          border: Border.all(color: color.withOpacity(0.2), width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              // ignore: deprecated_member_use
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(15)),
              child: Icon(icon, color: color, size: 35),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                  Text(subtitle, style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}