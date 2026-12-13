import 'dart:core';

import 'package:flutter/material.dart';
import 'package:newelgandy/core/datasource/remote_data/api_service.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/home/components/categories_list.dart';
import 'package:newelgandy/features/home/components/top_headline.dart';
import 'package:newelgandy/features/home/components/trending_news.dart';
import 'package:newelgandy/features/home/home_controller.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeController>(
      create: (context) => HomeController(NewsRepository(ApiService())),
      child: Consumer<HomeController>(
        builder: (context, HomeController controller, child) {
          return Scaffold(
            body: CustomScrollView(
              slivers: [TrendingNews(), CategoriesList(), TopHeadline()],
            ),
          );
        },
      ),
    );
  }
}
