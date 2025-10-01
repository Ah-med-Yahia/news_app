import 'package:flutter/material.dart';
import 'package:news_app/core/app_theme.dart';
import 'package:news_app/categories/view/widgets/categories_view.dart';
import 'package:news_app/home/view/widgets/home_drawer.dart';
import 'package:news_app/categories/data/models/category_model.dart';
import 'package:news_app/news/views/widgets/news_view.dart';
import 'package:news_app/news/views/widgets/searched_news.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isSearching = false;
  String query='';
  CategoryModel? selectedCategory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(
        onChanged: (q) {
          isSearching = true;
          query = q;
          setState(() {
          });
        },
        cancelSearch: () {
          isSearching = false;
          setState(() {});
        },
      ),
      drawer: HomeDrawer(onGotoHome: resetSelectedCategory),

      body: selectedCategory == null && isSearching == false
          ? CategoriesView(onCategorySelected: onCategorySelected)
          : isSearching
          ? SearchedNews(query: query,)
          : NewsView(categoryId: selectedCategory!.id),
    );
  }

  void onCategorySelected(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
  }

  void resetSelectedCategory() {
    if (selectedCategory == null) return;
    selectedCategory = null;
    setState(() {});
  }
}

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    required this.onChanged,
    required this.cancelSearch,
  });

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();

  final Function(String)? onChanged;
  final VoidCallback cancelSearch;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _HomeAppBarState extends State<HomeAppBar> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: _isSearching
          ? TextField(
              controller: _searchController,
              autofocus: true,
              style: const TextStyle(color: AppTheme.white),
              decoration: InputDecoration(
                hintText: 'Search...',
                hintStyle: Theme.of(context).textTheme.labelLarge,
                prefixIcon: const Icon(Icons.search, color: AppTheme.white),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.close, color: AppTheme.white),
                  onPressed: () {
                    setState(() {
                      _isSearching = false;
                      _searchController.clear();
                      widget.cancelSearch();
                    });
                  },
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppTheme.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppTheme.white),
                ),
              ),
              onChanged: widget.onChanged,
            )
          : const Text("Home"),
      actions: !_isSearching
          ? [
              IconButton(
                icon: const Icon(Icons.search, color: AppTheme.white),
                onPressed: () {
                  setState(() {
                    _isSearching = true;
                  });
                },
              ),
            ]
          : [],
    );
  }
}
