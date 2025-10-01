import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_app/core/app_assets.dart';
import 'package:news_app/core/app_theme.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.onGotoHome});

  final VoidCallback onGotoHome;

  @override
  Widget build(BuildContext context) {
    log('in drawer');
    TextTheme textTheme = Theme.of(context).textTheme;
    Size screenSize = MediaQuery.sizeOf(context);
    return Container(
      width: screenSize.width * .7,
      color: AppTheme.black,
      child: Column(
        children: [
          Container(
            color: AppTheme.white,
            height: screenSize.height * .2,
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              'News App',
              style: textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: InkWell(
              onTap: () {
                onGotoHome();
                Navigator.pop(context);
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppAssets.homeIcon),
                  SizedBox(width: 8),
                  Text('Go To Home', style: textTheme.labelLarge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
