import 'package:elbono_news/core/healpers/app_themer.dart';
import 'package:elbono_news/features/category/view/category_screen.dart';
import 'package:elbono_news/features/home/view/home_screen.dart';
import 'package:elbono_news/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: AppThemer.lightTheme,
          darkTheme: AppThemer.darkTheme,
          themeMode: ThemeMode.light,
          home: CategoryScreen(),
        );
      },
    );
  }
}