import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newelgandy/core/enums/request_status_enum.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.newsRepository) : super(SearchState());
  final BaseNewsRepository newsRepository;

  TextEditingController searchController = TextEditingController();
  void getEverything() async {
    try {
      emit(
        state.copyWith(
          newsEverything: await newsRepository.getEverything(
            query: searchController.text,
          ),
          everythingStatus: RequestStatusEnum.loaded,
          errorMassage: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          everythingStatus: RequestStatusEnum.error,
          errorMassage: e.toString(),
        ),
      );
    }
  }
}
