import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/modules/home/articles_cubit/states.dart';
import 'package:news_app_19/modules/home/repositories/home_repositories_interface.dart';

class ArticlesCubit extends Cubit<ArticlesStates> {


  final HomeRepositoriesInterface _homeRepositoriesInterface;
  ArticlesCubit(this._homeRepositoriesInterface) : super(LoadingGetArticlesStates());

  Future<void> getArticles(String sourceId) async {
    try {
      emit(LoadingGetArticlesStates());
      final articles = await _homeRepositoriesInterface.getArticles(sourceId);
      NetworkRequestsService.getAlArticles(sourceId);
      emit(LoadedGetArticlesStates(articles));
    } catch (e) {
      emit(ErrorGetArticlesStates(e.toString()));
    }
  }
  }
