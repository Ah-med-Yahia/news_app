import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/API/api_services.dart';
import 'package:news_app/app_theme.dart';
import 'package:news_app/models/news_response/news.dart';
import 'package:news_app/models/news_response/news_response.dart';
import 'package:news_app/models/sources_response/source.dart';
import 'package:news_app/models/sources_response/sources_response.dart';
import 'package:news_app/news/news_item.dart';
import 'package:news_app/news/tab_item.dart';
import 'package:news_app/widgets/error_indicator.dart';
import 'package:news_app/widgets/loading_indicator.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  late Future<SourcesResponse> getSourcesFuture = APIService.getSources(
    widget.categoryId,
  );
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getSourcesFuture,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapShot.hasError || snapShot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          List<Source> sources = snapShot.data?.sources ?? [];
          return Column(
            children: [
              DefaultTabController(
                length: sources.length,
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicatorColor: AppTheme.white,
                  tabAlignment: TabAlignment.start,
                  labelPadding: EdgeInsetsDirectional.only(start: 16),
                  isScrollable: true,
                  tabs: sources
                      .map(
                        (source) => TabItem(
                          source: source,
                          isSelected: currentIndex == sources.indexOf(source),
                        ),
                      )
                      .toList(),
                  onTap: (index) {
                    if (currentIndex == index) return;
                    currentIndex = index;
                    setState(() {});
                  },
                ),
              ),
              Expanded(child: NewsItemList(key: ValueKey(sources[currentIndex].id),sourceId: sources[currentIndex].id!)),
            ],
          );
        }
      },
    );
  }
}

class NewsItemList extends StatefulWidget {
  const NewsItemList({super.key, required this.sourceId});

  final String sourceId;

  @override
  State<NewsItemList> createState() => _NewsItemListState();
}

class _NewsItemListState extends State<NewsItemList> {
  ScrollController scrollController = ScrollController();
  int page = 1;
  bool isLoading = false;
  bool noMore = false;
  List<News> newsList = [];

  @override
  void initState() {
    super.initState();
    getFutureNews=APIService.getNews(widget.sourceId, pageNum: 1);
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          !noMore) {
        page++;
        APIService.getNews(widget.sourceId, pageNum: page).then((newsResponse) {
          newsList.addAll(newsResponse.newsList ?? []);
          noMore = (newsResponse.totalResults == newsList.length);
          log('${newsList.length}');
          setState(() {});
        });
      }
    });
  }

  late Future<NewsResponse> getFutureNews;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: getFutureNews,
      builder: (context, snapShot) {
        if (snapShot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapShot.hasError || snapShot.data?.status != 'ok') {
          return ErrorIndicator();
        } else {
          if (page == 1) {
            newsList = snapShot.data?.newsList ?? [];
          }
          log('${newsList.length} twoooo');
          return ListView.separated(
            controller: scrollController,
            padding: EdgeInsets.only(top: 16, left: 16, right: 16),
            itemBuilder: (_, index) {
              if (newsList.length == index) {
                return LoadingIndicator();
              } else {
                return NewsItem(news: newsList[index]);
              }
            },
            separatorBuilder: (_, __) => SizedBox(height: 16),
            itemCount: newsList.length + (isLoading ? 1 : 0),
          );
        }
      },
    );
  }
}
