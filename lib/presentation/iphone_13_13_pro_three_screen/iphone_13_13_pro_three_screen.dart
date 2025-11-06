import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';
import 'package:home/widgets/custom_elevated_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Iphone1313ProThreeScreen extends StatelessWidget {
  const Iphone1313ProThreeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    return SafeArea(
        child: Scaffold(
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 25.h, vertical: 32.v),
                child: Column(children: [
                  SizedBox(height: 9.v),
                  Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                          padding: EdgeInsets.only(right: 15.h),
                          child:
                              Text("Skip", style: theme.textTheme.bodyLarge))),
                  SizedBox(height: 48.v),
                  CustomImageView(
                      imagePath: ImageConstant.imgVector318x310,
                      height: 318.v,
                      width: 310.h),
                  SizedBox(height: 80.v),
                  Container(
                      width: 260.h,
                      margin: EdgeInsets.symmetric(horizontal: 25.h),
                      child: Text("Facilitating gym housing restaurants",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineLarge)),
                  SizedBox(height: 32.v),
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

  /// Navigates to the iphone1313ProFourScreen when the action is triggered.
  onTapNext(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.iphone1313ProFourScreen);
  }
}
