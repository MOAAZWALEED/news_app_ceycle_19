import 'package:flutter/material.dart';
import 'package:news_app_19/modules/home/view_model/home_view_model.dart';
import 'package:news_app_19/modules/home/views/home_view.dart';
import 'package:news_app_19/modules/splash/presentation/pages/splash_page.dart';
import 'package:provider/provider.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
        );



      case AppRoutes.home:
        return MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider(
                create: (context) => HomeViewModel(),
                child: const HomeView(),
            ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const SplashPage(),
        );
    }
  }
}
