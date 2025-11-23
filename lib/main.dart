import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todooo/core/utils/app_colors.dart';
import 'package:todooo/features/splash/page/splash_page.dart';

import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, widget) => MaterialApp(
        theme: ThemeData(
          fontFamily: 'Lexend Deca',
          scaffoldBackgroundColor: AppColors.backgroundColorPage,
          textSelectionTheme: TextSelectionThemeData(
            cursorColor: Colors.green,
            selectionHandleColor: Colors.blueGrey,
          ),
        ),
        debugShowCheckedModeBanner: false,
        title: 'To Do App',
        home: const SplashPage(),
      ),
    );
  }
}
