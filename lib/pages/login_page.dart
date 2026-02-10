import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../admin/admin_home_page.dart';
import '../config.dart';
import 'register_page.dart';
import 'password_page.dart'; // import halaman PasswordPage

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;
  bool isLoading = false;
  String errorMsg = '';

  Future<void> _login() async {
    setState(() {
      isLoading = true;
      errorMsg = '';
    });

    final response = await http.post(
      Uri.parse('${AppConfig.baseUrl}login_admin.php'),
      body: {
        'username': emailController.text,
        'password': passwordController.text,
      },
    );

    final data = json.decode(response.body);

    if (data['status'] == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('adminUsername', data['data']['username']);
      await prefs.setString('adminNama', data['data']['nama']);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AdminHomePage()),
      );
    } else {
      setState(() {
        errorMsg = data['message'];
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bglogin.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Overlay
          Container(color: Colors.black.withOpacity(0.4)),
          // Card Form Login
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Login Form',
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                        SizedBox(height: 24),
                        TextField(
                          controller: emailController,
                          decoration: InputDecoration(
                            labelText: 'Username:',
                            prefixIcon: Icon(Icons.email, color: Colors.pink),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Password:',
                            prefixIcon: Icon(Icons.lock, color: Colors.pink),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PasswordPage(),
                                ),
                              );
                            },
                            child: Text("Forgot Password?",
                                style: TextStyle(color: Colors.blue)),
                          ),
                        ),
                        if (errorMsg.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              errorMsg,
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        Row(
                          children: [
                            Checkbox(
                              value: rememberMe,
                              onChanged: (val) =>
                                  setState(() => rememberMe = val!),
                            ),
                            Text("Remember Me"),
                            Spacer(),
                            ElevatedButton(
                              onPressed: isLoading ? null : _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                foregroundColor: Colors.white,
                                shape: StadiumBorder(),
                              ),
                              child: isLoading
                                  ? SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text("Login"),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text("Belum punya akun?"),
                        TextButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => RegisterPage()),
                          ),
                          child: Text('Daftar di sini',
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
