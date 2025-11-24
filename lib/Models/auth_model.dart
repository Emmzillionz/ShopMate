import 'dart:async';

import 'package:appmate/Screens/Home/home.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthModel extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final FocusNode textField1 = FocusNode();
  final FocusNode textField2 = FocusNode();
  final FocusNode textField3 = FocusNode();

  @override
  void dispose() {
    textField1.dispose;
    textField2.dispose;
    textField3.dispose;
    super.dispose();
  }
  late  bool? _checkPrivacy = false;
  bool? get checkPrivacy => _checkPrivacy;
  void boxChek(bool? value){
    _checkPrivacy = value;
    notifyListeners();
  }

  late bool _obscureText = true;

  bool get obscureText => _obscureText;

  void passwordVis() {
    _obscureText = !_obscureText;
    notifyListeners();
  }

  late bool _isLoading = false;
  bool get isLoading => _isLoading;
  String? _message;

  String? get message => _message;

  Future<void> signUp(BuildContext context) async{
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if(name.isEmpty || email.isEmpty || password.isEmpty){
      _message = "Please fill all the Fields";
    } else if (password.length < 6){
      _message = "Please password must be at least 6 characters";
    } else if(checkPrivacy == false){
      _message = "Please agree with our Terms and Conditions";
    }else {
      try{
        // load before signUp
        _isLoading = true;
        notifyListeners();

        // delay for app to load
        await Future.delayed(const Duration(seconds: 2));

        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        await userCredential.user?.updateDisplayName(name);

        FirebaseFirestore.instance
        .collection('user')
        .doc(userCredential.user!.uid)
        .set({
          'name': name,
          'email': email,
          'created': DateTime.now(),
        });
        _message = "Successfully SignUp";
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen(),));
      } on FirebaseAuthException catch (e){
        _message = e.message;
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }
    notifyListeners();
  }


  Future<void> login(BuildContext context) async{
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if(email.isEmpty || password.isEmpty){
      _message = "Please fill the forms";
    }else {
      try{
        _isLoading = true;
        notifyListeners();

        await Future.delayed(const Duration(seconds: 2));

        await _auth.signInWithEmailAndPassword(email: email, password: password);
        _message = "Login Successfully";
        notifyListeners();
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen(),));
      } on FirebaseAuthException catch(e){
        _message = "Error: $e";
        notifyListeners();
      }finally{
        _isLoading = false;
        notifyListeners();
      }
    }
  }
  }

//   void logging(BuildContext context) {
//     final email = emailController.text.trim();
//     final password = passwordController.text.trim();
//     if (email.isEmpty || password.isEmpty) {
//       _message = "Please fill all the Form";
//     } else {
//       Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(
//             builder: (context) => const HomeScreen(),
//           ));
//     }
//     notifyListeners();
//   }
// }
