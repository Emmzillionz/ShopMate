// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import 'auth_provider.dart';
//
// class AuthScreen extends StatelessWidget {
//   const AuthScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<AuthModel>(
//       builder: (context, auth, child) {
//         return Scaffold(
//           appBar: AppBar(title: Text(auth.isLogin ? "Login" : "Signup")),
//           body: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 TextField(
//                   controller: auth.emailController,
//                   decoration: const InputDecoration(labelText: "Email"),
//                 ),
//                 TextField(
//                   controller: auth.passwordController,
//                   decoration: const InputDecoration(labelText: "Password"),
//                   obscureText: true,
//                 ),
//                 if (!auth.isLogin)
//                   TextField(
//                     controller: auth.confirmPasswordController,
//                     decoration: const InputDecoration(labelText: "Confirm Password"),
//                     obscureText: true,
//                   ),
//                 const SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: auth.submit,
//                   child: Text(auth.isLogin ? "Login" : "Signup"),
//                 ),
//                 TextButton(
//                   onPressed: auth.toggleMode,
//                   child: Text(auth.isLogin
//                       ? "Don't have an account? Signup"
//                       : "Already have an account? Login"),
//                 ),
//                 if (auth.message != null)
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Text(
//                       auth.message!,
//                       style: const TextStyle(color: Colors.blue),
//                     ),
//                   ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
