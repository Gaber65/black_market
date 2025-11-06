import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';
import 'package:home/widgets/app_bar/appbar_leading_image.dart';
import 'package:home/widgets/app_bar/appbar_title.dart';
import 'package:home/widgets/app_bar/custom_app_bar.dart';
import 'package:home/widgets/custom_checkbox_button.dart';
import 'package:home/widgets/custom_elevated_button.dart';
import 'package:home/widgets/custom_text_form_field.dart';

class RegistrationScreen extends StatelessWidget {
  RegistrationScreen({Key? key})
      : super(
          key: key,
        );

  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool checkbox = false;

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
            padding: EdgeInsets.symmetric(
              horizontal: 30.h,
              vertical: 22.v,
            ),
            child: Column(
              children: [
                _buildName(context),
                SizedBox(height: 25.v),
                _buildEmail(context),
                SizedBox(height: 25.v),
                _buildPassword(context),
                SizedBox(height: 15.v),
                _buildCheckbox(context),
                Spacer(),
                _buildSignUp(context),
                SizedBox(height: 11.v),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "Don’t have an account? ",
                        style: CustomTextStyles.bodyMediumGray900,
                      ),
                      TextSpan(
                        text: " ",
                      ),
                      TextSpan(
                        text: "Sign In",
                        style: CustomTextStyles.titleSmallGray90001,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 24.v),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 70.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgButton,
        margin: EdgeInsets.only(
          left: 30.h,
          top: 8.v,
          bottom: 8.v,
        ),
      ),
      centerTitle: true,
      title: AppbarTitle(
        text: "Sign Up",
      ),
    );
  }

  /// Section Widget
  Widget _buildName(BuildContext context) {
    return CustomTextFormField(
      controller: nameController,
      validator: (value) {
        return "";
      },
      hintText: "Enter your name",
      prefix: Container(
        margin: EdgeInsets.fromLTRB(25.h, 16.v, 15.h, 16.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgIconUseroutline,
          height: 24.adaptSize,
          width: 24.adaptSize,
        ),
      ),
      prefixConstraints: BoxConstraints(
        maxHeight: 56.v,
      ),
    );
  }

  /// Section Widget
  Widget _buildEmail(BuildContext context) {
    return CustomTextFormField(
      controller: emailController,
      hintText: "Enter your email",
      validator: (value) {
        return "";
      },
      textInputType: TextInputType.emailAddress,
      prefix: Container(
        margin: EdgeInsets.fromLTRB(25.h, 16.v, 15.h, 16.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgIconEmail,
          height: 24.adaptSize,
          width: 24.adaptSize,
        ),
      ),
      prefixConstraints: BoxConstraints(
        maxHeight: 56.v,
      ),
    );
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
          width: 24.adaptSize,
        ),
      ),
      prefixConstraints: BoxConstraints(
        maxHeight: 56.v,
      ),
      suffix: Container(
        margin: EdgeInsets.fromLTRB(12.h, 16.v, 25.h, 16.v),
        child: CustomImageView(
          imagePath: ImageConstant.imgIconEyeSlash,
          height: 24.adaptSize,
          width: 24.adaptSize,
        ),
      ),
      suffixConstraints: BoxConstraints(
        maxHeight: 56.v,
      ),
      obscureText: true,
      contentPadding: EdgeInsets.symmetric(vertical: 17.v),
    );
  }

  /// Section Widget
  Widget _buildCheckbox(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(right: 39.h),
        child: CustomCheckboxButton(
          alignment: Alignment.centerLeft,
          text: "I agree to the healthcare Terms of Service and Privacy Policy",
          isExpandedText: true,
          value: checkbox,
          onChange: (value) {
            checkbox = value;
          },
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildSignUp(BuildContext context) {
    return CustomElevatedButton(
      height: 56.v,
      text: "Sign Up",
      onPressed: () {
        if (_formKey.currentState!.validate()) {}
      },
      buttonStyle: CustomButtonStyles.fillGray,
      buttonTextStyle: CustomTextStyles.titleMediumPrimary,
    );
  }
}
