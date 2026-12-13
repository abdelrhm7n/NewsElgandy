import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/features/home/components/categories_list.dart';
import 'package:newelgandy/features/home/components/news_item.dart';
import 'package:newelgandy/features/home/home_controller.dart';
import 'package:provider/provider.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Categories'), centerTitle: true),
      body: Consumer<HomeController>(
        builder: (context, controller, child) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: AppSizes.ph16,
                  left: AppSizes.ph16,
                  bottom: AppSizes.ph16,
                ),
                child: SizedBox(
                  height: AppSizes.ph30,
                  child: ListView.separated(
                    itemCount: categories.length,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.only(right: AppSizes.ph16),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: AppSizes.w16),
                    itemBuilder: (context, index) {
                      bool isSelected =
                          categories[index] == controller.selectedCategory;
                      return GestureDetector(
                        onTap: () {
                          controller.updateSelectedCategory(categories[index]);
                        },
                        child: IntrinsicWidth(
                          child: Column(
                            children: [
                              Text(
                                categories[index][0].toUpperCase() +
                                    categories[index].substring(1),
                                style: TextStyle(
                                  color: Color(0xff363636),
                                  fontSize: AppSizes.sp16,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              if (isSelected) ...[
                                SizedBox(height: AppSizes.ph4),
                                Container(
                                  height: AppSizes.h2,
                                  color: Color(0xffC53030),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.newsTopHeadlineList.length,
                  itemBuilder: (context, index) {
                    final model = controller.newsTopHeadlineList[index];
                    return NewsItem(model: model);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
