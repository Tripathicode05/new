
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/domain/constants/appthemes.dart';
import 'package:myapp/domain/constants/cubits/themecubits.dart';
import 'package:myapp/domain/constants/cubits/themestates.dart';
import 'package:myapp/screens/bottomnav/botomnav.dart';
//import 'package:myapp/screens/home_screen/home_screen.dart';
import 'package:myapp/screens/onboarding_screen/onboarding_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  // ignore: avoid_print
  print("🔥 Firebase Connected Successfully!");

  //WidgetsFlutterBinding.ensureInitialized();

  // try {
  // await Firebase.initializeApp();
  //  print("✅ Firebase initialized successfully!");
 // } catch (e) {
  //  print("❌ Firebase initialization failed: $e");
//  }


  runApp(BlocProvider(create: (_) => ThemeCubit(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
  User? user = FirebaseAuth.instance.currentUser; 

    return BlocBuilder<ThemeCubit,ThemeStates>(
      builder: (context,state){
        return  MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Chat App',
          theme: state is LightThemeStates ? AppThemes.lightTheme : AppThemes.darkTheme,
          home: user != null ? BottomNavScreen() : OnBoardingScreen(),
        );
      },
    );
  }
}