import 'package:appmate/Models/carousel_model.dart';
import 'package:appmate/Screens/Auth/Onboarding/onboarding_screens.dart';
import 'package:appmate/Screens/Auth/splash_screen.dart';
import 'package:appmate/Tests/My_Provider_Practice/auth_provider.dart';
import 'package:appmate/Tests/My_Provider_Practice/cart_provider.dart';
import 'package:appmate/Tests/My_Provider_Practice/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'Models/bottom_appbar_model.dart';
import 'Models/onboarding_model.dart';
import 'Screens/Auth/login.dart';
import 'Screens/Auth/sign_up.dart';
import 'Screens/Home/home.dart';
import 'Tests/My_Provider_Practice/pilot_submit.dart';
import 'Tests/My_Provider_Practice/signup_screen.dart';
import 'Tests/counter_screen.dart';
import 'Tests/text_testing.dart';
import 'main_screen_bottom_appbar.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => OnboardModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => CarouselModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => BottomAppBarModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => CounterModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => AuthModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Consumer<CounterModel>(
      builder: (context, provider, child) {
        return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: provider.currentTheme,
            darkTheme: ThemeData(textTheme: GoogleFonts.robotoTextTheme(),),
            home: const SignupScreen()
        );}
    );
  }
}

//ThemeData(
//         textTheme: GoogleFonts.robotoTextTheme(),
//       ),