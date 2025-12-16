import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fod_app/helper/my_navigator.dart';
import '../../core/utils/color.dart';
import '../auth/view/login_view.dart';
import '../auth/view/sign_up.dart';

class LaunchView extends StatelessWidget {
  const LaunchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/image/splash.png",
              width: 202.w,
              height: 178.h,
              color: AppColor.backgroundColor,
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "YUM",
                    style: TextStyle(
                      color: AppColor.backgroundColor,
                      fontSize: 34.85.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: "QUICK",
                    style: TextStyle(
                      color: AppColor.white,
                      fontSize: 34.85.sp,
                      fontWeight: FontWeight.w800,
                      fontFamily: "Poppins",
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding:  REdgeInsets.symmetric(horizontal: 46),
              child: Text(
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
                softWrap: true,
                overflow: TextOverflow.visible,
                style: TextStyle(color: AppColor.white),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 43.h),
            SizedBox(
              width: 207.w,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  MyNavigator.goto(context, LoginView());
                },
                child: Text(
                  'Log In',
                  style: TextStyle(color: AppColor.primary),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.backgroundColor,)
              ),
            ),
            SizedBox(height: 8.h),

            SizedBox(
              width: 207.w,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () { MyNavigator.goto(context, SignUp());},
                child: Text(
                  'Sign Up',
                  style: TextStyle(color: AppColor.primary),
                ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffF3E9B5))
              ),
            ),
          ],
        ),
      ),
    );
  }
}
