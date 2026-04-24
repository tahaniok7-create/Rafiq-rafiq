import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'wave_background.dart';
import 'grade_selection_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final email = _emailController.text.trim();
    final pass = _passwordController.text.trim();
    final name = _usernameController.text.trim();
    if (email.isEmpty || pass.isEmpty || name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('الرجاء ملء جميع الحقول')));
      return;
    }

    setState(() => _isLoading = true);
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: pass);
      // تحديث الاسم العرضي إن أمكن
      await cred.user?.updateDisplayName(name);

      // الانتقال لصفحة اختيار المرحلة بعد التسجيل
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const GradeSelectionScreen()));
      }
    } on FirebaseAuthException catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'خطأ في التسجيل')));
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const WaveBackground(),
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 50),
                      const CircleAvatar(radius: 45, backgroundColor: Colors.white, child: Icon(Icons.note_alt_outlined, size: 50, color: Colors.orange)),
                      const SizedBox(height: 15),
                      const Text("SignUp", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 30),
                      _buildCard([
                        _buildInput(controller: _usernameController, hint: "Username", icon: Icons.person_outline),
                        const SizedBox(height: 15),
                        _buildInput(controller: _emailController, hint: "Email", icon: Icons.email_outlined),
                        const SizedBox(height: 15),
                        _buildInput(controller: _passwordController, hint: "Password", icon: Icons.lock_outline, isPass: true),
                        const SizedBox(height: 30),
                        _buildButton("SignUp", Colors.orange, _register),
                        const SizedBox(height: 20),
                        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Text("Have An Account? "),
                          GestureDetector(onTap: () => Navigator.pop(context), child: const Text("Login", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold))),
                        ]),
                      ]),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildCard(List<Widget> children) => Container(margin: const EdgeInsets.symmetric(horizontal: 20), padding: const EdgeInsets.all(25), decoration: BoxDecoration(color: Colors.white.withOpacity(0.95), borderRadius: BorderRadius.circular(30)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children));
  Widget _buildInput({required TextEditingController controller, required String hint, required IconData icon, bool isPass = false}) => TextField(controller: controller, obscureText: isPass, decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon), filled: true, fillColor: Colors.grey[100], border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none)));
  Widget _buildButton(String label, Color color, VoidCallback onTap) => SizedBox(width: double.infinity, child: ElevatedButton(onPressed: onTap, style: ElevatedButton.styleFrom(backgroundColor: color, padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 18))));
}