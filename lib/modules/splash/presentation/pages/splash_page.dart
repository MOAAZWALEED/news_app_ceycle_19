import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app_19/core/gen/assets.gen.dart';
import 'package:news_app_19/core/routes/app_routes.dart';
import 'package:news_app_19/main.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(
      Duration(seconds: 3),
        (){
        navigatorKey.currentState!.pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
        }
    );
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Assets.images.newsLogo.image(),
      ),
    );
  }
}
