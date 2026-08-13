
import 'package:flutter/material.dart';
import 'package:news_app_19/core/gen/assets.gen.dart';
import 'package:news_app_19/modules/home/widgets/custom_drawer_widget.dart';

class HomeView extends StatelessWidget{
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: const Text('Home'),actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Assets.icons.search.svg(),
        ),
      ],),
      drawer: CustomDrawerWidget(),
      body:  const Center(child: Text('Welcome To The Home View')),
    );
  }
}