import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/modules/home/articles_cubit/states.dart';

class ArticlesCubit extends Cubit<ArticlesStates> {
  ArticlesCubit() : super(LoadingGetArticlesStates());

  Future<void> getArticles(String sourceId) async {
    try {
      emit(LoadingGetArticlesStates());
      final articles = await NetworkRequestsService.getAlArticles(sourceId);
      emit(LoadedGetArticlesStates(articles));
    } catch (e) {
      emit(ErrorGetArticlesStates(e.toString()));
    }
  }
  }
