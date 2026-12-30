part of 'search_cubit.dart';

class SearchState extends Equatable {
  const SearchState({
    this.newsEverything = const [],
    this.errorMassage = '',
    this.everythingStatus = RequestStatusEnum.loading,
  });

  final List<NewsArticleModel> newsEverything;
  final String? errorMassage;
  final RequestStatusEnum everythingStatus;

  SearchState copyWith({
    List<NewsArticleModel>? newsEverything,
    String? errorMassage,
    RequestStatusEnum? everythingStatus,
  }) {
    return SearchState(
      newsEverything: newsEverything ?? this.newsEverything,
      errorMassage: errorMassage ?? this.errorMassage,
      everythingStatus: everythingStatus ?? this.everythingStatus,
    );
  }

  @override
  List<Object?> get props => [newsEverything, errorMassage, everythingStatus];
}
