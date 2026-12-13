import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:newelgandy/core/enums/request_status_enum.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';
import 'package:newelgandy/core/mixin/safe_notify_mixin.dart';

class SearchScreenController extends ChangeNotifier with SafeNotifyMixin {
  SearchScreenController(this.newsRepository);
  final BaseNewsRepository newsRepository;
  List<NewsArticleModel> newsEverything = [];
  String? errorMassage;
  RequestStatusEnum everythingStatus = RequestStatusEnum.loading;
  TextEditingController searchController = TextEditingController();


  void getEverything() async {
    try {
      newsEverything = await newsRepository.getEverything(query: searchController.text);
      everythingStatus = RequestStatusEnum.loaded;
      errorMassage = null;
    } catch (e) {
      errorMassage = e.toString();
      everythingStatus = RequestStatusEnum.error;
    }
    safeNotify();
  }
}
