import 'package:flutter/material.dart';
import 'package:news_app_19/models/category_model.dart';
import 'package:news_app_19/modules/home/widgets/article_card_item.dart';
import 'package:provider/provider.dart';
import '../view_model/home_view_model.dart';


class SelectedCategoryView  extends StatefulWidget{

  final CategoryModel selectedCategory;
  const SelectedCategoryView({super.key, required this.selectedCategory});

  @override
  State<SelectedCategoryView> createState() => _SelectedCategoryViewState();
}

class _SelectedCategoryViewState extends State<SelectedCategoryView> with SingleTickerProviderStateMixin {


  TabController? _tabController;

  @override
  void initState() {
    super.initState();

    Future.wait([
      Provider.of<HomeViewModel>(context, listen: false).getAllSources(),
    ]).then((value) {
      Provider.of<HomeViewModel>(context, listen: false).getAllArticles();
    },);
  }


  @override
  Widget build(BuildContext context) {

    final vm = Provider.of<HomeViewModel>(context);


    return  Column(
      spacing: 16,
      children: [
        DefaultTabController(
          length: vm.sourcesList.length,
          child: TabBar(
            controller: _tabController,
            isScrollable:true,
            dividerHeight: 0,
            indicatorColor: Colors.black,
            labelPadding: EdgeInsets.symmetric(horizontal: 14),
            tabAlignment: TabAlignment.start,
            onTap: vm.setSelectedTabIndex,
            tabs: vm.sourcesList
                .map(
                  (e) => Text(
                    e.name,
                    style: TextStyle(fontSize: 16, color: Colors.black,),
            ),
            ).toList(),
          ),
        ),
    Expanded(
    child: ListView.separated(
    padding: EdgeInsets.symmetric(horizontal: 16),
    itemCount: vm.articlesList.length,
    itemBuilder: (context, index) {
    final article = vm.articlesList[index];
    return ArticleCardItem(article: article);
    },
    separatorBuilder: (context, index) => SizedBox(height: 16,),
    ),
    ),
      ],
    );
  }
}