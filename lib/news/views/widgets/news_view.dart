import 'package:flutter/material.dart';
import 'package:news_app/core/app_theme.dart';
import 'package:news_app/news/data/models/news.dart';
import 'package:news_app/news/view_model/news_view_model.dart';
import 'package:news_app/sources/data/models/source.dart';
import 'package:news_app/news/views/widgets/news_item.dart';
import 'package:news_app/sources/view/widgets/tab_item.dart';
import 'package:news_app/sources/viw_model/sources_view_model.dart';
import 'package:news_app/core/widgets/error_indicator.dart';
import 'package:news_app/core/widgets/loading_indicator.dart';
import 'package:provider/provider.dart';

class NewsView extends StatefulWidget {
  const NewsView({super.key, required this.categoryId});

  final String categoryId;

  @override
  State<NewsView> createState() => _NewsViewState();
}

class _NewsViewState extends State<NewsView> {
  int currentIndex = 0;
  int pageNum = 1;
  bool noMore = false;
  List<News> newsList = [];
  SourcesViewModel sourcesViewModel = SourcesViewModel();
  NewsViewModel newsViewModel = NewsViewModel();
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    sourcesViewModel.getSources(widget.categoryId);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => sourcesViewModel,
      child: Consumer<SourcesViewModel>(
        builder: (context, viewModel, _) {
          if (viewModel.isLoading) {
            return LoadingIndicator();
          } else if (viewModel.errorMessage != null) {
            return ErrorIndicator(message: viewModel.errorMessage!);
          } else {
            List<Source> sources = viewModel.sources;
            newsViewModel.getNews(sources[currentIndex].id!, pageNum: pageNum);
            scrollController.addListener(() {
              if (scrollController.position.pixels ==
                      scrollController.position.maxScrollExtent &&
                  !noMore) {
                pageNum++;
                newsViewModel.getNews(
                  sources[currentIndex].id!,
                  pageNum: pageNum,
                );
              }
            });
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
                      pageNum = 1;
                      newsList.clear();
                      setState(() {});
                    },
                  ),
                ),
                Expanded(
                  child: ChangeNotifierProvider(
                    create: (context) => newsViewModel,
                    child: Consumer<NewsViewModel>(
                      builder: (context, newsVieModel, _) {
                        if (newsVieModel.isLoading) {
                          return LoadingIndicator();
                        } else if (newsVieModel.errorMessage != null) {
                          return ErrorIndicator(
                            message: newsVieModel.errorMessage!,
                          );
                        } else {
                          newsList.addAll(newsVieModel.newsList);
                          noMore =
                              (newsVieModel.newsList.length ==
                              newsVieModel.totalResult);
                          return ListView.separated(
                            controller: scrollController,
                            padding: EdgeInsets.only(
                              top: 16,
                              left: 16,
                              right: 16,
                            ),
                            itemBuilder: (context, index) =>
                                NewsItem(news: newsList[index]),
                            separatorBuilder: (_, __) => SizedBox(height: 16),
                            itemCount: newsList.length,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

// class NewsItemList extends StatefulWidget {
//   const NewsItemList({super.key, required this.sourceId});

//   final String sourceId;

//   @override
//   State<NewsItemList> createState() => _NewsItemListState();
// }

// class _NewsItemListState extends State<NewsItemList> {
//   ScrollController scrollController = ScrollController();
//   NewsViewModel newsViewModel = NewsViewModel();
//   int page = 1;
//   bool isLoading = false;
//   bool noMore = false;
//   List<News> newsList = [];

//   @override
//   void initState() {
//     super.initState();
//     newsViewModel.getNews(widget.sourceId, pageNum: 1);
//     scrollController.addListener(() {
//       if (scrollController.position.pixels ==
//               scrollController.position.maxScrollExtent &&
//           !noMore) {
//         page++;
//         newsViewModel.getNews(widget.sourceId, pageNum: page).then((
//           newsResponse,
//         ) {
//           newsList.addAll(newsResponse.newsList ?? []);
//           noMore = (newsResponse.totalResults == newsList.length);
//           log('${newsList.length}');
//           setState(() {});
//         });
//       }
//     });
//   }

//   late Future<NewsResponse> getFutureNews;

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) => NewsViewModel(),
//       child: Consumer<NewsViewModel>(
//         builder: (context, newsVieModel, _) {
//           if (newsVieModel.isLoading) {
//             return LoadingIndicator();
//           } else if (newsVieModel.errorMessage != null) {
//             return ErrorIndicator(message: newsVieModel.errorMessage!);
//           } else {
//             if (page == 1) {
//               newsList = snapShot.data?.newsList ?? [];
//             }
//             log('${newsList.length} twoooo');
//             return ListView.separated(
//               controller: scrollController,
//               padding: EdgeInsets.only(top: 16, left: 16, right: 16),
//               itemBuilder: (_, index) {
//                 if (newsList.length == index) {
//                   return LoadingIndicator();
//                 } else {
//                   return NewsItem(news: newsList[index]);
//                 }
//               },
//               separatorBuilder: (_, __) => SizedBox(height: 16),
//               itemCount: newsList.length + (isLoading ? 1 : 0),
//             );
//           }
//         },
//       ),
//     );
//   }
// }
