import 'package:news_app_19/models/article.dart';
import 'package:news_app_19/models/scource_model.dart';

abstract class HomeRepositoriesInterface {
  Future<List<Source>> getAllSources(String categoryId);
  Future<List<Article>> getArticles(String sourceId);

}