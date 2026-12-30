import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newelgandy/core/enums/request_status_enum.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this.newsRepository) : super(HomeState()) {
    getTopHeadline();
    getEverything();
  }
  final BaseNewsRepository newsRepository;

  void getTopHeadline({String? category}) async {
    try {
      emit(state.copyWith(newsTopHeadlineStatus: RequestStatusEnum.loading));
      final articles = await newsRepository.getTopHeadline(
        selectedCategory: state.selectedCategory,
      );
      emit(
        state.copyWith(
          newsTopHeadlineList: articles,
          newsTopHeadlineStatus: RequestStatusEnum.loaded,
          errorMassage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          newsTopHeadlineStatus: RequestStatusEnum.error,
          errorMassage: e.toString(),
        ),
      );
    }
  }

  void getEverything() async {
    try {
      final articles = await newsRepository.getEverything();

      emit(state.copyWith(newsEverything:articles,everythingStatus: RequestStatusEnum.loaded,errorMassage: null ));
    } catch (e) {
      emit(state.copyWith(everythingStatus:RequestStatusEnum.error,errorMassage: e.toString() ));
    }
  }

  void updateSelectedCategory(String category) {
    emit(state.copyWith(selectedCategory:category));
    getTopHeadline(category: category);
  }
}
