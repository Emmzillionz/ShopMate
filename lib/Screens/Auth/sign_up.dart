import 'package:appmate/Constants/app_text.dart';
import 'package:appmate/Screens/Home/home.dart';
import 'package:flutter/material.dart';

import '../../Components/my_elevated_button.dart';
import '../../Components/my_textfield.dart';
import 'login.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle();
    final sH = MediaQuery.sizeOf(context).height;
    final sW = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: color.kBackgroundColor,
      body: Stack(
        children: [
          Container(
            width: sW,
            height: sH * 0.4,
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fitHeight,
                image: AssetImage(
                  "assets/images/sign_up.jpg",
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20, left: 30),
                  child: Text(
                    "Let's\nStart",
                    style: style.kTitleLarge,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              width: sW,
              height: sH * 0.7,
              decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                  color: color.kBackgroundColor,
                  border: Border(
                      top: BorderSide(color: color.kPrimaryColor, width: 1))),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      "Create Account",
                      style: style.kTitleLarge,
                    ),
                    const SizedBox(height: 35),
                    const MyTextfield(labelText: "Full name"),
                    const SizedBox(height: 30),
                    const MyTextfield(labelText: "Email"),
                    const SizedBox(height: 30),
                    const MyTextfield(
                      labelText: "Password",
                      suffixIcon: Icon(Icons.visibility_off),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text("Forgot Password?", style: style.kTextMedium),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children: [
                        Stack(
                          children: [
                            Positioned(
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Checkbox(
                                  side: BorderSide(
                                      color: color.kPrimaryColor, width: 3),
                                  value: false,
                                  onChanged: (value) {},
                                ),
                              ),
                            ),
                            Positioned(
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 50, top: 10),
                                child: Text(
                                  style: style.kTextMedium,
                                  "By agreeing to the Terms and Conditions, you are entering a legally contract with the provider.",
                                  maxLines: 4,
                                  textAlign: TextAlign.justify,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    MyElevatedButton(text: "Sign Up", onTap: ()=>  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    ),),
                    const SizedBox(height: 15),
                    Align(
                      alignment: Alignment.center,
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Already have an account? ",
                                style: style.kTextMedium),
                            GestureDetector(
                              onTap: () => Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Login(),
                                  )),
                              child: Text("Login",
                                  style: TextStyle(
                                      color: color.kSecondaryColor,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16)),
                            )
                          ]),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
