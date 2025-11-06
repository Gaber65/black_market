import 'package:flutter/material.dart';
import 'package:home/presentation/iphone_13_13_pro_five_screen/iphone_13_13_pro_five_screen.dart';
import 'package:home/presentation/iphone_13_13_pro_two_screen/iphone_13_13_pro_two_screen.dart';
import 'package:home/presentation/iphone_13_13_pro_three_screen/iphone_13_13_pro_three_screen.dart';
import 'package:home/presentation/iphone_13_13_pro_four_screen/iphone_13_13_pro_four_screen.dart';
import 'package:home/presentation/onboarding_three_screen/onboarding_three_screen.dart';
import 'package:home/presentation/sign_in_screen/sign_in_screen.dart';
import 'package:home/presentation/registration_screen/registration_screen.dart';
import 'package:home/presentation/app_navigation_screen/app_navigation_screen.dart';

class AppRoutes {
  static const String iphone1313ProFiveScreen = '/iphone_13_13_pro_five_screen';

  static const String iphone1313ProTwoScreen = '/iphone_13_13_pro_two_screen';

  static const String iphone1313ProThreeScreen =
      '/iphone_13_13_pro_three_screen';

  static const String iphone1313ProFourScreen = '/iphone_13_13_pro_four_screen';

  static const String onboardingThreeScreen = '/onboarding_three_screen';

  static const String signInScreen = '/sign_in_screen';

  static const String registrationScreen = '/registration_screen';

  static const String appNavigationScreen = '/app_navigation_screen';

  static Map<String, WidgetBuilder> routes = {
    iphone1313ProFiveScreen: (context) => Iphone1313ProFiveScreen(),
    iphone1313ProTwoScreen: (context) => Iphone1313ProTwoScreen(),
    iphone1313ProThreeScreen: (context) => Iphone1313ProThreeScreen(),
    iphone1313ProFourScreen: (context) => Iphone1313ProFourScreen(),
    onboardingThreeScreen: (context) => OnboardingThreeScreen(),
    signInScreen: (context) => SignInScreen(),
    registrationScreen: (context) => RegistrationScreen(),
    appNavigationScreen: (context) => AppNavigationScreen()
  };
}
