part of 'home_cubit.dart';

class HomeState extends Equatable {
  HomeState({
    this.everythingStatus = RequestStatusEnum.loading,
    this.newsTopHeadlineStatus = RequestStatusEnum.loading,
    this.errorMassage,
    this.selectedCategory,
    this.newsTopHeadlineList = const [],
    this.newsEverything = const [],
  });
  final RequestStatusEnum everythingStatus;
  final RequestStatusEnum newsTopHeadlineStatus;
  final String? errorMassage;
  final String? selectedCategory;
  final List<NewsArticleModel> newsTopHeadlineList;
  final List<NewsArticleModel> newsEverything;
  @override
  List<Object?> get props => [
    everythingStatus,
    newsTopHeadlineStatus,
    errorMassage,
    selectedCategory,
    newsTopHeadlineStatus,
    newsEverything,
  ];

  HomeState copyWith({
    RequestStatusEnum? everythingStatus,
    RequestStatusEnum? newsTopHeadlineStatus,
    String? errorMassage,
    String? selectedCategory,
    List<NewsArticleModel>? newsTopHeadlineList,
    List<NewsArticleModel>? newsEverything,
  }) {
    return HomeState(
      everythingStatus: everythingStatus ?? this.everythingStatus,
      newsTopHeadlineStatus: newsTopHeadlineStatus ?? this.newsTopHeadlineStatus,
      errorMassage: errorMassage ,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      newsTopHeadlineList: newsTopHeadlineList ?? this.newsTopHeadlineList,
      newsEverything: newsEverything ?? this.newsEverything,
    );
  }
}
