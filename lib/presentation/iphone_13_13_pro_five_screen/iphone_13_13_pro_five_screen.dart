import 'package:flutter/material.dart';
import 'package:home/core/app_export.dart';

class Iphone1313ProFiveScreen extends StatelessWidget {
  const Iphone1313ProFiveScreen({Key? key})
      : super(
          key: key,
        );

  @override
  Widget build(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    return SafeArea(
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: Container(
          width: mediaQueryData.size.width,
          height: mediaQueryData.size.height,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            gradient: LinearGradient(
              begin: Alignment(0.5, 0),
              end: Alignment(0.5, 1),
              colors: [
                appTheme.gray60000,
                appTheme.black900.withOpacity(0.53),
              ],
            ),
            image: DecorationImage(
              image: AssetImage(
                ImageConstant.imgIphone1313Pro,
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            width: double.maxFinite,
            padding: EdgeInsets.only(top: 60.v),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 5.v),
                SizedBox(
                  height: 145.v,
                  width: 205.h,
                  child: Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(left: 11.h),
                          child: Text(
                            "R",
                            style: CustomTextStyles.poppinsOnPrimaryContainer,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 74.h,
                            top: 33.v,
                          ),
                          child: Text(
                            "esi",
                            style: CustomTextStyles
                                .headlineLargeOnPrimaryContainer,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: 16.h,
                            bottom: 26.v,
                          ),
                          child: Text(
                            "dential",
                            style: CustomTextStyles
                                .headlineLargeOnPrimaryContainer,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 11.v),
                          child: Text(
                            "Making dreams come to you",
                            style:
                                CustomTextStyles.bodyMediumOnPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
