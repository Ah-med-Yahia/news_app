import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:news_app/core/api_constants.dart';
import 'package:news_app/news/data/models/news_response.dart';

class NewsDataSource {
  Future<NewsResponse> getNews(String sourceId, {required int pageNum}) async {
    Uri uri = Uri.https(ApiConstants.domainName, ApiConstants.newsEndPoint, {
      'apiKey': ApiConstants.apiKey,
      'sources': sourceId,
      'page': pageNum.toString(),
      'pageSize': '5',
    });
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return NewsResponse.fromJson(json);
  }

  Future<NewsResponse> serach(String query) async {
    Uri uri = Uri.https(ApiConstants.domainName, ApiConstants.newsEndPoint, {
      'apiKey': ApiConstants.apiKey,
      'q': query,
    });
    log(uri.toString());
    http.Response response = await http.get(uri);
    Map<String, dynamic> json = jsonDecode(response.body);
    return NewsResponse.fromJson(json);
  }
}
