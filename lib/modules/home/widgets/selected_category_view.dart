import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/models/category_model.dart';
import 'package:news_app_19/modules/home/articles_cubit/cubit.dart';
import 'package:news_app_19/modules/home/articles_cubit/states.dart';
import 'package:news_app_19/modules/home/repositories/remot_repositoires_imp.dart';
import 'package:news_app_19/modules/home/sources_cubit/cubit.dart';
import 'package:news_app_19/modules/home/sources_cubit/states.dart';
import 'package:news_app_19/modules/home/widgets/article_card_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SelectedCategoryView extends StatefulWidget {
  final CategoryModel selectedCategory;
  const SelectedCategoryView({super.key, required this.selectedCategory});

  @override
  State<SelectedCategoryView> createState() => _SelectedCategoryViewState();
}

class _SelectedCategoryViewState extends State<SelectedCategoryView> {


  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    NetworkRequestsService.getAllSources( widget.selectedCategory.id);
  }

  @override
  Widget build(BuildContext context) {

    final repositoriesImp = RemotRepositoiresImp();
    //final repositoriesImp = LocalRepositoriesImp();

    return MultiBlocProvider(
      providers: [
        BlocProvider<SourcesCubit>(
            create: (context) =>
            SourcesCubit(repositoriesImp)
              ..getSources(widget.selectedCategory.id),
        ),
        BlocProvider<ArticlesCubit>(
          create: (context) => ArticlesCubit(repositoriesImp),
        ),
      ],
      child: Column(
        spacing: 16,
        children: [
          BlocConsumer<SourcesCubit, SourcesStates>(
            listener: (context, state) {
              if (state is LoadedSourcesState) {
                context.read<ArticlesCubit>().getArticles(
                    state.sources[_selectedIndex].id);
              }
            },
            builder: (context, state) {
              switch(state) {

                case LoadingSourcesState():
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Skeletonizer(
                        child: Bone(
                      width: double.infinity,
                      height: 50,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    ),
                  );

                  case ErrorSourcesState():
                    return Text(state.errorMessage);

                    case LoadedSourcesState():
                      return DefaultTabController(
                        length: state.sources.length,
                        child: TabBar(
                          isScrollable: true,
                          dividerHeight: 0,
                          indicatorColor: Colors.black,
                          labelPadding: EdgeInsets.symmetric(horizontal: 14),
                          tabAlignment: TabAlignment.start,
                          onTap: (index) {
                            _selectedIndex = index;
                            context.read<ArticlesCubit>().getArticles(
                                state.sources[_selectedIndex].id);
                          },
                          tabs: state.sources
                              .map(
                                (e) =>
                                Text(
                                  e.name,
                                  style: TextStyle(fontSize: 16, color: Colors.black),
                                ),
                          )
                              .toList(),
                        ),
                      );
                   }
            },
          ),
          BlocBuilder<ArticlesCubit, ArticlesStates>(
              builder: (context, state) {
                switch (state) {
                  case LoadingGetArticlesStates():
                    return Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemBuilder: (context, index) {
                      return Skeletonizer(child: Bone(width: double.infinity, height: 260, borderRadius: BorderRadius.circular(12.0)));
                    }, separatorBuilder: (context, index) {
                      return SizedBox(height: 16);
                    } , itemCount: 4));

                    case ErrorGetArticlesStates():
                      return Text(state.errorMessage);


                      case LoadedGetArticlesStates():
                        return Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: state.articles.length,
                            itemBuilder: (context, index) {
                              final article = state.articles[index];
                              return ArticleCardItem(article: article);
                            },
                            separatorBuilder: (context, index) => const SizedBox(height: 16),
                          ),
                        );
                }
              },
                    ),
        ],
      ),
    );



/*
    return FutureBuilder<List<Source>>(
      future: NetworkRequestsService.getAllSources(widget.selectedCategory.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text( snapshot.error.toString()));
        }

        final sources = snapshot.data ?? [];

        return Column(
          spacing: 16,
          children: [
            DefaultTabController(
              length: sources.length,
              child: TabBar(
                isScrollable: true,
                dividerHeight: 0,
                indicatorColor: Colors.black,
                labelPadding:  EdgeInsets.symmetric(horizontal: 14),
                tabAlignment: TabAlignment.start,
                onTap: (index) {
                  _selectedIndex = index;
                },
                tabs: sources
                    .map(
                      ( e) => Text(
                     e.name,
                    style:  TextStyle(fontSize: 16, color: Colors.black),
                  ),
                )
                    .toList(),
              ),
            ),
            FutureBuilder<List<Article>>(
              future: NetworkRequestsService.getAlArticles(
                sources[_selectedIndex].id,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }

                final articles = snapshot.data ?? [];

                return Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      final article = articles[index];
                      return ArticleCardItem(article: article);
                    },
                    separatorBuilder: (context, index) => const SizedBox(height: 16),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
 */
  }
}