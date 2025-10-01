import 'package:flutter/material.dart';
import 'package:news_app/sources/data/models/source.dart';

class TabItem extends StatelessWidget {
  const TabItem({super.key, required this.source, required this.isSelected});

  final Source source;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Text(
      source.name!,
      style: isSelected ? textTheme.titleMedium : textTheme.titleSmall,
    );
  }
}
