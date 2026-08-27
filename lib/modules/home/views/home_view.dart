
import 'package:flutter/material.dart';
import 'package:news_app_19/core/gen/assets.gen.dart';
import 'package:news_app_19/core/l10n/app_localizations.dart';
import 'package:news_app_19/main.dart';
import 'package:news_app_19/models/category_model.dart';
import 'package:news_app_19/modules/home/widgets/custom_drawer_widget.dart';
import '../widgets/category_card_item.dart';
import '../widgets/selected_category_view.dart';

class HomeView extends StatefulWidget{
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {


  final List<CategoryModel> _categories = [
    CategoryModel(
      id: 'general',
      name: 'General',
      imagePath: Assets.images.earth.path,
    ),
    CategoryModel(
      id: 'business',
      name: 'Business',
      imagePath: Assets.images.money.path,
    ),
    CategoryModel(
      id: 'sports',
      name: 'Sports',
      imagePath: Assets.images.sport.path,
    ),
    CategoryModel(
      id: 'technology',
      name: 'Technology',
      imagePath: Assets.images.technology.path,
    ),
    CategoryModel(
      id: 'science',
      name: 'Science',
      imagePath: Assets.images.science.path,
    ),
    CategoryModel(
      id: 'popcornTime',
      name: 'BopcornTime',
      imagePath: Assets.images.popcornTime.path,
    ),
    CategoryModel(
      id: 'health',
      name: 'Health',
      imagePath: Assets.images.helth.path,
    ),

  ];

  CategoryModel? _selectedCategory;
  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(centerTitle: true,title:
       Text(
         _selectedCategory == null ? local.news_app :_selectedCategory!.name,
       ),
        actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Assets.icons.search.svg(),
        ),
      ],
      ),
      drawer: CustomDrawerWidget(
        onHomeTap: () {
          setState(() {
            _selectedCategory = null;
            navigatorKey.currentState!.pop();
          });
        },
      ),
      body: _selectedCategory == null
          ? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                'Good Morning\nHere is Some News For You',
              style: theme.textTheme.headlineSmall?.copyWith(height: 1.2,),
            ),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context,  index) {
                  return GestureDetector(
                    onTap: (){
                      setState(() {
                        _selectedCategory = _categories[index];
                      });
                    },
                      child: CategoryCardItem(index : index,categoryModel: _categories[index],));
                },
                separatorBuilder: (context,  index) {
                  return SizedBox(height: 16);
                },
                itemCount: _categories.length,
              ),
            ),
          ],
        ),
      )
          : SelectedCategoryView(selectedCategory: _selectedCategory!,),
    );
  }
}