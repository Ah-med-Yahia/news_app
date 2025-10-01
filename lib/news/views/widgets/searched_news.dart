import 'package:flutter/material.dart';
import 'package:news_app/core/widgets/error_indicator.dart';
import 'package:news_app/core/widgets/loading_indicator.dart';
import 'package:news_app/news/data/models/news.dart';
import 'package:news_app/news/view_model/news_view_model.dart';
import 'package:news_app/news/views/widgets/news_item.dart';
import 'package:provider/provider.dart';

class SearchedNews extends StatelessWidget {
  const SearchedNews({super.key, required this.query});

  final String query;

  @override
  Widget build(BuildContext context) {
    if (query != '') {
      Provider.of<NewsViewModel>(context, listen: false).serach(query);
    }

    return Consumer<NewsViewModel>(
      builder: (context, newsVieModel, _) {
        if (newsVieModel.isLoadingSearch) {
          return LoadingIndicator();
        } else if (newsVieModel.errorMessageSearch != null) {
          return ErrorIndicator();
        } else {
          List<News> newsList =query==''?[]: newsVieModel.searchedList;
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
