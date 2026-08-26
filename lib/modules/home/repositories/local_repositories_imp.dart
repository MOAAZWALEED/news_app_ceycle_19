import 'package:news_app_19/models/article.dart';
import 'package:news_app_19/models/scource_model.dart';
import 'package:news_app_19/modules/home/repositories/home_repositories_interface.dart';

class LocalRepositoriesImp  implements HomeRepositoriesInterface{

   @override
  Future<List<Article>> getArticles(String sourceId) {
     throw UnimplementedError();
   }


   @override
   Future<List<Source>> getAllSources(String sourceId) {
     throw UnimplementedError();
   }

  }
