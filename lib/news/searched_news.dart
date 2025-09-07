import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/API/api_services.dart';
import 'package:news_app/models/news_response/news.dart';
import 'package:news_app/news/news_item.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';

class SearchedNews extends StatelessWidget {
  const SearchedNews({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    log('in searched news');
    return FutureBuilder(
      future: APIService.serach(query),
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapShot.hasError || snapShot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          List<News> newsList = snapShot.data?.newsList ?? [];
          return ListView.separated(
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            itemBuilder: (_, index) => NewsItem(news: newsList[index]),
            separatorBuilder: (_, __) => SizedBox(height: 16),
            itemCount: newsList.length,
          );
        }
      },
    );
  }
}
