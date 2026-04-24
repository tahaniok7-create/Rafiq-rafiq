import 'package:flutter/material.dart';

class WaveBackground extends StatelessWidget {
  const WaveBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. الخلفية الأساسية (اللون البيج الفاتح)
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFFFF3E0),
          ),

          // 2. التصميم العلوي المنحني (S-Curve) المستوحى من Modychat
          ClipPath(
            clipper: HeaderCurveClipper(),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.45,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 10, 15, 71), // كحلي داكن
                    Color.fromARGB(255, 50, 65, 159), // أزرق ملكي
                  ],
                ),
              ),
            ),
          ),

          // 3. طبقات "الخيال التعليمي" (كودك الأصلي)
          _buildWave(context, const Color.fromARGB(255, 244, 243, 242), 0.35, 15, 0.15),
          _buildWave(context, const Color.fromARGB(255, 252, 249, 248), 0.32, 8, 0.3),

          // 4. محتوى الصفحة
               
        ],
      ),
    );
  }

  Widget _buildWave(BuildContext context, Color color, double heightFactor, double yOffset, double opacity) {
    return Opacity(
      opacity: opacity,
      child: CustomPaint(
        size: Size.infinite,
        painter: _WavePainter(color: color, heightFactor: heightFactor, yOffset: yOffset),
      ),
    );
  }
}

// الكلاس المسؤول عن رسم الانحناء العلوي (S-Curve)
class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height * 0.7);

    // الانحناء الأول (محدب)
    var firstControlPoint = Offset(size.width * 0.25, size.height);
    var firstEndPoint = Offset(size.width * 0.5, size.height * 0.8);

    // الانحناء الثاني (مقعر)
    var secondControlPoint = Offset(size.width * 0.75, size.height * 0.6);
    var secondEndPoint = Offset(size.width, size.height * 0.85);

    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);
    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// البينتر الخاص بك (كما هو دون تعديل)
class _WavePainter extends CustomPainter {
  final Color color;
  final double heightFactor;
  final double yOffset;

  _WavePainter({required this.color, required this.heightFactor, required this.yOffset});

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..shader = LinearGradient(
        colors: [color, color.withOpacity(0.5)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height * heightFactor))
      ..style = PaintingStyle.fill;

    var path = Path();
    path.lineTo(0, size.height * heightFactor + yOffset);
    path.quadraticBezierTo(
      size.width * 0.25, size.height * (heightFactor + 0.03) + yOffset, 
      size.width * 0.5, size.height * heightFactor + yOffset
    );
    path.quadraticBezierTo(
      size.width * 0.75, size.height * (heightFactor - 0.03) + yOffset, 
      size.width, size.height * heightFactor + yOffset
    );
    path.lineTo(size.width, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}