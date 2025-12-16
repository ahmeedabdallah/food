import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fod_app/screen/cart/cubit/cart_cubit/cart_cubit.dart';
import 'package:fod_app/screen/get_start/splash.dart';

import 'core/utils/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return (ScreenUtilInit(
        designSize: const Size(392, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return  BlocProvider(
              create: (context) => CartCubit(),child:MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.system,
              debugShowCheckedModeBanner: false, home: Homeview()));
        }));
  }
}
class Homeview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SplashScreen();
  }
}
