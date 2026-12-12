import 'package:elbono_news/core/healpers/app_assets.dart';
import 'package:elbono_news/features/category/view/category_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3),() {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => CategoryScreen(),));
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Spacer(),
            Image.asset(AppAssets.newsLogoLight),
            Spacer(),
            Image.asset(AppAssets.newsBrandingLight,width: 250,),
          ],
        ),
      ),
    );
  }
}
