import 'package:flutter/material.dart';
import 'package:newelgandy/core/enums/request_status_enum.dart';
import 'package:newelgandy/core/mixin/safe_notify_mixin.dart';
import 'package:newelgandy/core/repo/news_repository.dart';

import 'models/news_article_model.dart';

class HomeController extends ChangeNotifier with SafeNotifyMixin {
  RequestStatusEnum everythingStatus = RequestStatusEnum.loading;
  RequestStatusEnum newsTopHeadlineStatus = RequestStatusEnum.loading;

  bool topHeadlineLoading = true;
  String? errorMassage;
  String? selectedCategory;
  List<NewsArticleModel> newsTopHeadlineList = [];
  List<NewsArticleModel> newsEverything = [];


  HomeController(this.newsRepository) {
    getTopHeadline();
    getEverything();
  }


  final BaseNewsRepository newsRepository;


  void getTopHeadline({String? category}) async {
    try {
      newsTopHeadlineList = await newsRepository.getTopHeadline(
        selectedCategory: category,
      );
      newsTopHeadlineStatus = RequestStatusEnum.loaded;
      errorMassage = null;
    } catch (e) {
      newsTopHeadlineStatus = RequestStatusEnum.error;
      errorMassage = e.toString();
    }
    safeNotify();
  }

  void getEverything() async {
    try {
      newsEverything = await newsRepository.getEverything();
      everythingStatus = RequestStatusEnum.loaded;
      errorMassage = null;
    } catch (e) {
      errorMassage = e.toString();
      everythingStatus = RequestStatusEnum.error;
    }
    safeNotify();
  }

  void updateSelectedCategory(String category) {
    selectedCategory = category;
    getTopHeadline(category: selectedCategory);
    safeNotify();
  }
}
