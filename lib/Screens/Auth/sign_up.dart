import 'package:appmate/Constants/app_text.dart';
import 'package:appmate/Models/auth_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
                child: Consumer<AuthModel>(
                  builder: (context, provider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          "Create Account",
                          style: style.kTitleLarge,
                        ),
                        const SizedBox(height: 35),
                        MyTextfield(
                          focus: provider.textField1,
                          onSubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(provider.textField2);
                          },
                          controller: provider.nameController,
                          labelText: "Full name",
                          textCapitalization: TextCapitalization.words,
                        ),
                        const SizedBox(height: 30),
                        MyTextfield(
                          focus: provider.textField2,
                          onSubmitted: (_) {
                            FocusScope.of(context)
                                .requestFocus(provider.textField3);
                          },
                          controller: provider.emailController,
                          labelText: "Email",
                          textCapitalization: TextCapitalization.none,
                        ),
                        const SizedBox(height: 30),
                        MyTextfield(
                          focus: provider.textField3,
                          onSubmitted: (_) {
                            FocusScope.of(context).unfocus();
                          },
                          controller: provider.passwordController,
                          labelText: "Password",
                          suffixIcon: IconButton(
                              onPressed: () {
                                provider.passwordVis();
                              },
                              icon: Icon(
                                provider.obscureText
                                    ? Icons.visibility_off
                                    : Icons.remove_red_eye_outlined,
                              )),
                          obscureText: provider.obscureText,
                          textCapitalization: TextCapitalization.sentences,
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Text("Forgot Password?",
                              style: style.kTextMedium),
                        ),
                        if (provider.message != null)
                          (Align(
                            alignment: Alignment.center,
                            child: Text(
                              provider.message!,
                              style:
                                  style.kTextMedium.copyWith(color: Colors.red),
                            ),
                          )),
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
                                      value: provider.checkPrivacy,
                                      onChanged: (value) {
                                        provider.boxChek(value);
                                      },
                                    ),
                                  ),
                                ),
                                Positioned(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 50, top: 10),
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
                        provider.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : MyElevatedButton(
                                text: "Sign Up",
                                onTap: () => provider.signUp(context)),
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
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
