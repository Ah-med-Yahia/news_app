import 'package:flutter/material.dart';
import 'package:news_app/core/app_theme.dart';
import 'package:news_app/home/view/screens/home_screen.dart';
import 'package:news_app/news/view_model/news_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NewsViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routes: {HomeScreen.routeName: (_) => HomeScreen()},
        initialRoute: HomeScreen.routeName,
      ),
    );
  }
}
