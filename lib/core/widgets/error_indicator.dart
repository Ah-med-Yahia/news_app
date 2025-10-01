import 'package:flutter/material.dart';
import 'package:news_app/core/app_theme.dart';

class ErrorIndicator extends StatelessWidget {
  const ErrorIndicator({super.key,this.message='Something went wrong 😥'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.headlineMedium!.copyWith(color: AppTheme.white),
      ),
    );
  }
}
