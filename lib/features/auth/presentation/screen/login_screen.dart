import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "تسجيل الدخول",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue.shade800,
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/ramadan_lantern.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 100),
                _emailField(controller: _emailController),
                SizedBox(height: 20),
                _passwordField(controller: _passwordController),
                SizedBox(height: 30),
                _loginButton(
                  onPressed: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      await signInWithEmailPassword(
                        _emailController.text,
                        _passwordController.text,
                      );
                    }
                  },
                ),
                SizedBox(height: 20),
                _signUpTextButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> signInWithEmailPassword(String email, String password) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      // عرض إشعار للمستخدم إذا كان البريد الإلكتروني أو كلمة المرور غير صحيحة
      if (e.code == 'user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'البريد الإلكتروني غير مسجل.',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red.shade800,
          ),
        );
      } else if (e.code == 'wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'كلمة المرور غير صحيحة.',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red.shade800,
          ),
        );
      }
    } catch (e) {
      // عرض إشعار للمستخدم إذا كان هناك خطأ غير معروف
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'حدث خطأ غير معروف. حاول مرة أخرى.',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red.shade800,
        ),
      );
    }
  }

  Widget _emailField({required TextEditingController controller}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: 'البريد الإلكتروني',
        prefixIcon: Icon(Icons.email, color: Colors.blue.shade800),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade800),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.8),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'يرجى إدخال البريد الإلكتروني';
        }
        if (!RegExp(
          r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
        ).hasMatch(value)) {
          return 'البريد الإلكتروني غير صالح';
        }
        return null;
      },
    );
  }

  Widget _passwordField({required TextEditingController controller}) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: 'كلمة المرور',
        prefixIcon: Icon(Icons.lock, color: Colors.blue.shade800),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.blue.shade800),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.8),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'يرجى إدخال كلمة المرور';
        }
        if (value.length < 6) {
          return 'يجب أن تكون كلمة المرور على الأقل 6 أحرف';
        }
        return null;
      },
    );
  }

  Widget _loginButton({required VoidCallback onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 50),
        backgroundColor: Colors.blue.shade800,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12), // الزوايا المدورة
        ),
        elevation: 5, // ظل خفيف لإبراز الزر
      ),
      child: Text(
        'تسجيل الدخول',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    );
  }

  Widget _signUpTextButton() {
    return TextButton(
      onPressed: () {
        Navigator.pushReplacementNamed(context, '/signup');
      },
      child: Text(
        "إنشاء حساب؟",
        style: TextStyle(
          color: Colors.blue.shade800,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}