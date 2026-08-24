import 'package:flutter/material.dart';
import 'package:news_app_19/models/article.dart';
import 'package:news_app_19/models/category_model.dart';
import 'package:news_app_19/models/scource_model.dart';

import '../../../core/network/network_requests_service.dart';

class HomeViewModel extends ChangeNotifier {

  int _selectedIndex = 0;
  CategoryModel? _selectedCategory;
  List<Source> _sourcesList = [];
  List<Article> _articlesList = [];


  int get selectedTabIndex => _selectedIndex;
  CategoryModel? get selectedCategory => _selectedCategory;
  List<Source> get sourcesList => _sourcesList;
  List<Article> get articlesList => _articlesList;

  void setSelectedCategory(CategoryModel? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSelectedTabIndex ( int index){
  _selectedIndex = index;
  getAllArticles();
  notifyListeners();
  }

  Future<void> getAllSources() async {

    try{
      final data = await NetworkRequestsService.getAllSources(
        _selectedCategory!.id,
      );
      _sourcesList = data;
      notifyListeners();
    } catch (error) {
      throw Exception("Failed to fetch sources");
    }
  }


  Future<void> getAllArticles() async {

    try{
      final data = await NetworkRequestsService.getAlArticles(
        _sourcesList[_selectedIndex].id
      );
      _articlesList = data;
      notifyListeners();
    } catch (error) {
      throw Exception("Failed to fetch articles");
    }
  }
  }
