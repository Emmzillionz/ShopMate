import 'package:appmate/Models/carousel_model.dart';
import 'package:appmate/Models/products_models.dart';
import 'package:appmate/Screens/Auth/Onboarding/onboarding_screens.dart';
import 'package:appmate/Screens/Auth/splash_screen.dart';
import 'package:appmate/Tests/My_Provider_Practice/auth_provider.dart';
import 'package:appmate/Tests/My_Provider_Practice/cart_provider.dart';
import 'package:appmate/Tests/My_Provider_Practice/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'Models/auth_model.dart';
import 'Models/bottom_appbar_model.dart';
import 'Models/onboarding_model.dart';
import 'Screens/Auth/login.dart';
import 'Screens/Auth/sign_up.dart';
import 'Tests/prod/prod_models.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

final logger = Logger();
void main() async{
  logger.d("Debug message");     // for debugging
  logger.i("Info message");      // for info
  logger.w("Warning message");   // for warnings
  logger.e("Error message");
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardModel()),
        ChangeNotifierProvider(create: (_) => CarouselModel()),
        ChangeNotifierProvider(create: (_) => BottomAppBarModel()),
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => CartModel()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AuthModel()),
        ChangeNotifierProvider(create: (_) => ProductModel()),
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
    return Consumer<CounterModel>(builder: (context, provider, child) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: provider.currentTheme,
        darkTheme: ThemeData(
          textTheme: GoogleFonts.robotoTextTheme(),
        ),
        home: const Login(),
      );
    });
  }
}
