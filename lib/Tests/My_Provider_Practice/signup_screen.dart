import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_provider.dart';
 // adjust path to your project

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Consumer<AuthProvider>(
        builder: (context, auth, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: auth.emailController,
                  decoration: const InputDecoration(hintText: "Email"),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: auth.passwordController,
                  decoration: const InputDecoration(hintText: "Password"),
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: auth.confirmPasswordController,
                  decoration: const InputDecoration(hintText: "Confirm Password"),
                  obscureText: true,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: (){ auth.signUp(context);},
                  child: const Text("Sign Up"),
                ),
                if (auth.message != null)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      auth.message!,
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
