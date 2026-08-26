import 'package:news_app_19/models/article.dart';

sealed class ArticlesStates {}

class LoadingGetArticlesStates extends ArticlesStates {}


class LoadedGetArticlesStates extends ArticlesStates {
  final List<Article> articles;
  LoadedGetArticlesStates(this.articles);
}

class ErrorGetArticlesStates extends ArticlesStates {
  final String errorMessage;
  ErrorGetArticlesStates(this.errorMessage);
}