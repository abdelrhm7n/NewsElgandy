import 'package:newelgandy/core/datasource/remote_data/api_config.dart';
import 'package:newelgandy/core/datasource/remote_data/api_service.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';

abstract class BaseNewsRepository {
  Future<List<NewsArticleModel>> getTopHeadline({
    String? selectedCategory = 'general',
  });
  Future<List<NewsArticleModel>> getEverything({String? query = 'news'});
}

class NewsRepository extends BaseNewsRepository {
  NewsRepository(this.apiService);
  final BaseApiService apiService;
  @override
  Future<List<NewsArticleModel>> getTopHeadline({
    String? selectedCategory = 'general',
  }) async {
    Map<String, dynamic> result = await apiService.get(
      ApiConfig.topHeadlines,
      params: {'country': 'us', 'category': selectedCategory},
    );
    return (result['articles'] as List)
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }

  @override
  Future<List<NewsArticleModel>> getEverything({String? query = 'news'}) async {
    Map<String, dynamic> result = await apiService.get(
      ApiConfig.everything,
      params: {'q': query},
    );
    return (result['articles'] as List)
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }
}
