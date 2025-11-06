import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:home/presentation/iphone_13_13_pro_five_screen/iphone_13_13_pro_five_screen.dart';
import 'package:home/presentation/iphone_13_13_pro_four_screen/iphone_13_13_pro_four_screen.dart';
import 'package:home/presentation/iphone_13_13_pro_two_screen/iphone_13_13_pro_two_screen.dart';
import 'package:home/presentation/registration_screen/registration_screen.dart';
import 'package:home/presentation/sign_in_screen/sign_in_screen.dart';
import 'package:home/theme/theme_helper.dart';
import 'package:home/routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  ///Please update theme as per your need if required.
  ThemeHelper().changeTheme('primary');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: theme,
      title: 'home',
      debugShowCheckedModeBanner: false,
      // initialRoute: AppRoutes.iphone1313ProFiveScreen,
      // routes: AppRoutes.routes,
      home: RegistrationScreen(),
    );
  }
}
