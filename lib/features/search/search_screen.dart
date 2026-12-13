import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/remote_data/api_service.dart';
import 'package:newelgandy/core/repo/news_repository.dart';
import 'package:newelgandy/features/news_details/news_details_screen.dart';
import 'package:newelgandy/features/search/search_controller.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SearchScreenController(NewsRepository(ApiService())),

      child: Scaffold(
        appBar: AppBar(title: Text('Search'), centerTitle: true),
        body: Padding(
          padding: EdgeInsets.all(AppSizes.pw8),
          child: Consumer<SearchScreenController>(
            builder: (context, SearchScreenController controller, child) {
              return Column(
                children: [
                  TextField(
                    controller: controller.searchController,
                    onChanged: (value) {
                      controller.getEverything();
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
                        final model = controller.newsEverything[index];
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
                      itemCount: controller.newsEverything.length,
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
