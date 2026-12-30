import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/remote_data/api_service.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/news_details/news_details_screen.dart';
import 'package:newelgandy/features/search/cubit/search_cubit.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SearchCubit(NewsRepository(ApiService())),

      child: Scaffold(
        appBar: AppBar(title: Text('Search'), centerTitle: true),
        body: Padding(
          padding: EdgeInsets.all(AppSizes.pw8),
          child: BlocBuilder<SearchCubit,SearchState>(
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    controller: context.read<SearchCubit>().searchController,
                    onChanged: (value) {
                      context.read<SearchCubit>().getEverything();
                    },
                    decoration: InputDecoration(
                      hintText: 'Search',
                      hintStyle: TextStyle(
                        fontSize: AppSizes.sp16,
                        color: Color(0xffA0A0A0),
                      ),
                      suffixIcon: Icon(
                        Icons.search,
                        size: AppSizes.r30,
                        color: Color(0xffA0A0A0),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        final model = state.newsEverything[index];
                        return ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NewsDetailsScreen(model: model),
                              ),
                            );
                          },
                          title: Text(model.title ?? '', maxLines: 1),
                          leading: Icon(Icons.search),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          Divider(color: Color(0xffA0A0A0)),
                      itemCount: state.newsEverything.length,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
