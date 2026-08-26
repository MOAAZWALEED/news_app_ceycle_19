import 'package:news_app_19/core/network/network_requests_service.dart';
import 'package:news_app_19/models/article.dart';
import 'package:news_app_19/models/scource_model.dart';
import 'package:news_app_19/modules/home/repositories/home_repositories_interface.dart';

class RemotRepositoiresImp implements HomeRepositoriesInterface {

  @override
  Future<List<Source>> getAllSources(String categoryId) async{

    return await NetworkRequestsService.getAllSources(categoryId);
  }

  @override
  Future<List<Article>> getArticles(String sourceId) async{
    return await NetworkRequestsService.getAlArticles(sourceId);
  }
}