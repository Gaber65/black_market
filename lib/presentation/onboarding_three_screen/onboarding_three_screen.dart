import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';
import 'package:home/widgets/custom_elevated_button.dart';
import 'package:home/widgets/custom_outlined_button.dart';

class OnboardingThreeScreen extends StatelessWidget {
  const OnboardingThreeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 9.h, vertical: 23.v),
                child:
                    Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                  Spacer(),
                  CustomImageView(
                      imagePath: ImageConstant.imgSolarHomeBold,
                      height: 245.v,
                      width: 342.h),
                  SizedBox(height: 78.v),
                  CustomElevatedButton(
                      text: "Login",
                      margin: EdgeInsets.only(left: 48.h, right: 44.h),
                      buttonStyle: CustomButtonStyles.fillSecondaryContainer,
                      buttonTextStyle:
                          CustomTextStyles.titleMediumInterPrimary_1,
                      onPressed: () {
                        onTapLogin(context);
                      }),
                  SizedBox(height: 14.v),
                  CustomOutlinedButton(
                      height: 51.v,
                      text: "Sign Up",
                      margin: EdgeInsets.only(left: 48.h, right: 44.h),
                      buttonStyle: CustomButtonStyles.outlinePrimary,
                      buttonTextStyle: CustomTextStyles.titleMediumInterPrimary,
                      onPressed: () {
                        onTapSignUp(context);
                      }),
                  SizedBox(height: 45.v),
                  Text("Login wit touch ID",
                      style: CustomTextStyles.bodyMediumTrebuchetMSBlack900)
                ])),
            bottomNavigationBar: _buildFrameSection(context)));
  }

  /// Section Widget
  Widget _buildFrameSection(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(left: 155.h, right: 155.h, bottom: 45.v),
        decoration: AppDecoration.outlinePrimary
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder14),
        child: Container(
            height: 57.v,
            width: 48.h,
            decoration: AppDecoration.fillOnPrimary,
            child: CustomImageView(
                imagePath: ImageConstant.imgGroup,
                height: 57.v,
                width: 48.h,
                alignment: Alignment.center)));
  }

  /// Navigates to the signInScreen when the action is triggered.
  onTapLogin(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.signInScreen);
  }

  /// Navigates to the registrationScreen when the action is triggered.
  onTapSignUp(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.registrationScreen);
  }
}
