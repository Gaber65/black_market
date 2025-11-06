import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';
import 'package:home/widgets/app_bar/appbar_leading_image.dart';
import 'package:home/widgets/app_bar/appbar_title.dart';
import 'package:home/widgets/app_bar/custom_app_bar.dart';
import 'package:home/widgets/custom_elevated_button.dart';
import 'package:home/widgets/custom_outlined_button.dart';
import 'package:home/widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class SignInScreen extends StatelessWidget {
  SignInScreen({Key? key}) : super(key: key);

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            appBar: _buildAppBar(context),
            body: Form(
                key: _formKey,
                child: Container(
                    width: double.maxFinite,
                    padding:
                        EdgeInsets.symmetric(horizontal: 30.h, vertical: 22.v),
                    child: Column(children: [
                      _buildEmail(context),
                      SizedBox(height: 25.v),
                      _buildPassword(context),
                      SizedBox(height: 15.v),
                      Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                              padding: EdgeInsets.only(right: 4.h),
                              child: Text("Forgot password?",
                                  style: theme.textTheme.labelLarge))),
                      SizedBox(height: 47.v),
                      _buildSignIn(context),
                      SizedBox(height: 11.v),
                      GestureDetector(
                          onTap: () {
                            onTapTxtDonthaveanaccount(context);
                          },
                          child: RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                    text: "Don’t have an account? ",
                                    style: CustomTextStyles.bodyMediumGray900),
                                TextSpan(text: " "),
                                TextSpan(
                                    text: "Sign up",
                                    style: theme.textTheme.titleSmall)
                              ]),
                              textAlign: TextAlign.left)),
                      SizedBox(height: 51.v),
                      _buildEleven(context),
                      SizedBox(height: 25.v),
                      _buildSignInWithGoogle(context),
                      SizedBox(height: 25.v),
                      _buildSignInWithFacebook(context),
                      SizedBox(height: 5.v)
                    ])))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 70.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgButton,
            margin: EdgeInsets.only(left: 30.h, top: 8.v, bottom: 8.v)),
        centerTitle: true,
        title: AppbarTitle(text: "Sign In"));
  }

  /// Section Widget
  Widget _buildEmail(BuildContext context) {
    return CustomTextFormField(
        controller: emailController,
        hintText: "Enter your email",
        textInputType: TextInputType.emailAddress,
        prefix: Container(
            margin: EdgeInsets.fromLTRB(25.h, 16.v, 15.h, 16.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconEmail,
                height: 24.adaptSize,
                width: 24.adaptSize)),
        prefixConstraints: BoxConstraints(maxHeight: 56.v));
  }

  /// Section Widget
  Widget _buildPassword(BuildContext context) {
    return CustomTextFormField(
        controller: passwordController,
        hintText: "Enter your password",
        textInputAction: TextInputAction.done,
        textInputType: TextInputType.visiblePassword,
        prefix: Container(
            margin: EdgeInsets.fromLTRB(25.h, 16.v, 15.h, 16.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconPassword,
                height: 24.adaptSize,
                width: 24.adaptSize)),
        prefixConstraints: BoxConstraints(maxHeight: 56.v),
        suffix: Container(
            margin: EdgeInsets.fromLTRB(12.h, 16.v, 25.h, 16.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconEyeSlash,
                height: 24.adaptSize,
                width: 24.adaptSize)),
        suffixConstraints: BoxConstraints(maxHeight: 56.v),
        obscureText: true,
        contentPadding: EdgeInsets.symmetric(vertical: 17.v));
  }

  /// Section Widget
  Widget _buildSignIn(BuildContext context) {
    return CustomElevatedButton(
        height: 56.v,
        text: "Sign In",
        buttonStyle: CustomButtonStyles.fillOnPrimaryContainer,
        buttonTextStyle: CustomTextStyles.titleMediumPrimary);
  }

  /// Section Widget
  Widget _buildOR(BuildContext context) {
    return CustomElevatedButton(
        height: 32.v,
        width: 37.h,
        text: "OR",
        buttonStyle: CustomButtonStyles.fillPrimary,
        buttonTextStyle: CustomTextStyles.bodyLargeOnSecondaryContainer,
        alignment: Alignment.center);
  }

  /// Section Widget
  Widget _buildEleven(BuildContext context) {
    return SizedBox(
        height: 32.v,
        width: 300.h,
        child: Stack(alignment: Alignment.center, children: [
          Align(
              alignment: Alignment.center,
              child: SizedBox(width: 300.h, child: Divider())),
          _buildOR(context)
        ]));
  }

  /// Section Widget
  Widget _buildSignInWithGoogle(BuildContext context) {
    return CustomOutlinedButton(
        text: "Sign in with Google",
        leftIcon: Container(
            margin: EdgeInsets.only(right: 25.h),
            child: CustomImageView(
                imagePath: ImageConstant.imgGoogle,
                height: 20.adaptSize,
                width: 20.adaptSize)));
  }

  /// Section Widget
  Widget _buildSignInWithFacebook(BuildContext context) {
    return CustomOutlinedButton(
        text: "Sign in with Facebook",
        leftIcon: Container(
            padding: EdgeInsets.fromLTRB(7.h, 4.v, 6.h, 4.v),
            margin: EdgeInsets.only(right: 30.h),
            decoration: BoxDecoration(
                color: appTheme.blue600,
                borderRadius: BorderRadius.circular(10.h)),
            child: CustomImageView(
                imagePath: ImageConstant.imgF, height: 11.v, width: 6.h)));
  }

  /// Navigates to the registrationScreen when the action is triggered.
  onTapTxtDonthaveanaccount(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.registrationScreen);
  }
}
