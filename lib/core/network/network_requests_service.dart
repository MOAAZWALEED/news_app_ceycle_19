import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app_19/core/network/end_points.dart';
import 'package:news_app_19/core/network/net_work_constant.dart';
import 'package:news_app_19/models/article.dart';
import 'package:news_app_19/models/scource_model.dart';


class NetworkRequestsService {
  NetworkRequestsService._();

  static Future<List<Source>> getAllSources(String categoryId) async {


    final queryParameters =
      {
        "apiKey": NetWorkConstant.opiKey,
        "category": categoryId,
      };


    final response = await http.get(Uri.https(
      NetWorkConstant.baseUrl,
      EndPoints.allSources,
      queryParameters,
    ));

    final decodedResponse = jsonDecode(response.body);

    final date = ScourceModel.fromJson(decodedResponse);
    return date.sources;
  }

  static Future<List<Article>> getAlArticles(String sourceId) async {

    final queryParameters =
    {
      "apiKey": NetWorkConstant.opiKey,
      "sources": sourceId,
    };


    final response = await http.get(Uri.https(
      NetWorkConstant.baseUrl,
      EndPoints.allArticles,
      queryParameters,
    ),
    );

    final decodedResponse = jsonDecode(response.body);

    List<Article> articles = [];

     for (var article in decodedResponse ["articles"]) {

       final Article date = Article.fromJson(article);
       articles.add(date);
     }
     return articles;
  }
}