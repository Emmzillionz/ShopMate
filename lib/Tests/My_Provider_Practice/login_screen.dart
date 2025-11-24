import 'package:appmate/Tests/My_Provider_Practice/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (context, value, child) => Column(
          children: [
            SizedBox(
              height: 30,
            ),
            TextField(
              controller: value.emailController,
              decoration: InputDecoration(hintText: "Email"),
            ),
            SizedBox(
              height: 20,
            ),
            TextField(
              controller: value.passwordController,
              decoration: InputDecoration(hintText: "Password"),
            ),
            if (value.message != null)
              (Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  value.message!,
                ),
              )),
          ],
        ),
      ),
    );
  }
}
