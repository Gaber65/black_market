import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';
import 'package:home/widgets/app_bar/appbar_subtitle.dart';
import 'package:home/widgets/app_bar/custom_app_bar.dart';
import 'package:home/widgets/custom_elevated_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Iphone1313ProFourScreen extends StatelessWidget {
  const Iphone1313ProFourScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 32.v),
                child: Column(children: [
                  CustomImageView(
                      imagePath: ImageConstant.imgVector1,
                      height: 318.v,
                      width: 310.h),
                  SizedBox(height: 93.v),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                          width: 288.h,
                          margin: EdgeInsets.only(right: 38.h),
                          child: Text("Suitable prices for\n all students",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.headlineLarge))),
                  SizedBox(height: 65.v),
                  CustomElevatedButton(
                      width: 174.h,
                      text: "Next",
                      onPressed: () {
                        onTapNext(context);
                      }),
                  SizedBox(height: 28.v),
                  SizedBox(
                      height: 5.v,
                      child: AnimatedSmoothIndicator(
                          activeIndex: 0,
                          count: 3,
                          effect: ScrollingDotsEffect(
                              spacing: 10,
                              activeDotColor: appTheme.black900,
                              dotColor: appTheme.black900.withOpacity(0.5),
                              dotHeight: 5.v,
                              dotWidth: 5.h)))
                ]))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(actions: [
      AppbarSubtitle(
          text: "Skip", margin: EdgeInsets.fromLTRB(40.h, 16.v, 40.h, 15.v))
    ]);
  }

  /// Navigates to the onboardingThreeScreen when the action is triggered.
  onTapNext(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.onboardingThreeScreen);
  }
}
