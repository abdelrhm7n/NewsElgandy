
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:newelgandy/features/home/components/news_item.dart';
import 'package:newelgandy/features/home/cubit/home_cubit.dart';

class TopHeadline extends StatelessWidget {
  const TopHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit,HomeState>(
      builder: (context, state) {
        return SliverList.builder(
          itemCount: state.newsTopHeadlineList.length,
          itemBuilder: (context, index) {
            final model = state.newsTopHeadlineList[index];
            return NewsItem(model: model);
          },
        );
      },
    );
  }
}
