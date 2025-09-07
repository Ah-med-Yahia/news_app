import 'package:flutter/material.dart';
import 'package:news_app/app_theme.dart';

class ErrorIndicator extends StatelessWidget {
  const ErrorIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Something went wrong 😥',
        style: Theme.of(
          context,
        ).textTheme.headlineMedium!.copyWith(color: AppTheme.white),
      ),
    );
  }
}
