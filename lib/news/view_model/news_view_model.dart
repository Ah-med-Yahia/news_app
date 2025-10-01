import 'package:flutter/material.dart';
import 'package:news_app/news/data/data_sources/news_data_source.dart';
import 'package:news_app/news/data/models/news.dart';
import 'package:news_app/news/data/models/news_response.dart';

class NewsViewModel with ChangeNotifier {
  NewsDataSource dataSource = NewsDataSource();
  String? errorMessage;
  String? errorMessageSearch;
  bool isLoading = false;
  bool isLoadingSearch = false;
  List<News> newsList = [];
  List<News> searchedList = [];
  int totalResult = 0;

  Future<void> getNews(String sourceId, {required pageNum}) async {
    isLoading = true;
    errorMessage = null;
    try {
      NewsResponse response = await dataSource.getNews(
        sourceId,
        pageNum: pageNum,
      );
      if (response.status == 'ok' && response.newsList != null) {
        newsList = response.newsList!;
        totalResult = response.totalResults!;
      } else {
        errorMessage = 'Failed to get news';
      }
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> serach(String query) async {
    isLoadingSearch = true;
    errorMessageSearch = null;
    try {
      NewsResponse response = await dataSource.serach(query);
      if (response.status == 'ok' && response.newsList != null) {
        searchedList = response.newsList!;
      } else {
        errorMessageSearch = 'Failed to get news';
      }
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoadingSearch = false;
    notifyListeners();
  }
}
