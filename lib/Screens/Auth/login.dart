import 'package:appmate/Components/my_appbar_items.dart';
import 'package:appmate/Components/my_elevated_button.dart';
import 'package:appmate/Components/my_textfield.dart';
import 'package:appmate/Constants/app_text.dart';
import 'package:appmate/Models/auth_model.dart';
import 'package:appmate/Screens/Auth/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Home/home.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final value = context.watch<AuthModel>();
    final style = AppTextStyle();
    final sH = MediaQuery.sizeOf(context).height;
    final sW = MediaQuery.sizeOf(context).width;
    return Scaffold(
      backgroundColor: color.kBackgroundColor,
      body: Stack(
        children: [
          Container(
            width: sW,
            height: sH * 0.6,
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fitHeight,
                image: AssetImage(
                  "assets/images/login.jpg",
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 20, right: 30),
                  child: Text(
                    "Welcome\nBack",
                    textAlign: TextAlign.end,
                    style: style.kTitleLarge,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: const Alignment(0, 1),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              width: sW,
              height: sH * 0.60,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                color: color.kBackgroundColor,
                border: Border(
                  top: BorderSide(color: color.kPrimaryColor, width: 1),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Text(
                      "Login",
                      style: style.kTitleLarge,
                    ),
                    const SizedBox(height: 35),
                    MyTextfield(
                      onSubmitted: (_) {
                        FocusScope.of(context).requestFocus(value.textField2);
                      },
                      controller: value.emailController,
                      focus: value.textField1,
                      labelText: "Email",
                      textCapitalization: TextCapitalization.none,
                    ),
                    const SizedBox(height: 30),
                    MyTextfield(
                      obscureText: value.obscureText,
                      focus: value.textField2,
                      onSubmitted: (_) {
                        FocusScope.of(context).unfocus();
                      },
                      labelText: "Password",
                      controller: value.passwordController,
                      suffixIcon: IconButton(
                        icon: Icon(
                          value.obscureText
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                        onPressed: () {
                          value.passwordVis();
                        },
                      ),
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text("Forgot Password?", style: style.kTextMedium),
                    ),
                    const SizedBox(height: 20),
                    value.isLoading
                        ? Center(
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: color.kSecondaryColor),
                            ))
                        : MyElevatedButton(
                            text: "Continue",
                            onTap: () {
                              value.login(context);
                            }),
                    const SizedBox(height: 15),
                    const Align(alignment: Alignment.center, child: Text("OR")),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.center,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(color.kBackgroundColor),
                            shape: WidgetStatePropertyAll(StadiumBorder(
                                side: BorderSide(color: color.kPrimaryColor)))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/google.png",
                              height: 20,
                              width: 20,
                            ),
                            const SizedBox(width: 15),
                            Text('login with Google', style: style.kTextLarge),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Haven't registered yet? ",
                              style: style.kTextMedium),
                          GestureDetector(
                            onTap: () => Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignUp(),
                                )),
                            child: Text(
                              "Register",
                              style: TextStyle(
                                  color: color.kSecondaryColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16),
                            ),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    )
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
