import 'dart:core';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newelgandy/core/datasource/remote_data/api_service.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/home/components/categories_list.dart';
import 'package:newelgandy/features/home/components/top_headline.dart';
import 'package:newelgandy/features/home/components/trending_news.dart';
import 'package:newelgandy/features/home/cubit/home_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (context) => HomeCubit(NewsRepository(ApiService())),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [TrendingNews(), CategoriesList(), TopHeadline()],
        ),
      ),
    );
  }
}
