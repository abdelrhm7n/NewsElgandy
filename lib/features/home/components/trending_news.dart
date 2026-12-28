import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/enums/request_status_enum.dart';
import 'package:newelgandy/core/widgets/bookmark_buttom.dart';
import 'package:newelgandy/features/home/components/view_all_component.dart';
import 'package:newelgandy/features/home/home_controller.dart';
import 'package:newelgandy/features/news_details/news_details_screen.dart';
import 'package:provider/provider.dart';

class TrendingNews extends StatelessWidget {
  const TrendingNews({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: AppSizes.h330,
        child: Stack(
          children: [
            SizedBox(
              height: AppSizes.h240,
              width: double.infinity,
              child: Image.asset(
                'assets/images/background_home.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              top: AppSizes.ph60,
              child: Column(
                children: [
                  Text(
                    'NEWST',
                    style: TextStyle(
                      fontSize: AppSizes.sp40,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffC53030),
                    ),
                  ),
                  ViewAllComponent(title: 'Trending News', onTap: () {}),
                  SizedBox(height: AppSizes.ph12),
                  SizedBox(
                    height: AppSizes.h140,
                    child: Consumer<HomeController>(
                      builder: (BuildContext context, HomeController controller, Widget? child) {
                        switch (controller.everythingStatus) {
                          case RequestStatusEnum.loading:
                            return Center(child: CircularProgressIndicator());

                          case RequestStatusEnum.error:
                            return Center(
                              child: Text(
                                controller.errorMassage!,
                                style: TextStyle(color: Colors.white),
                              ),
                            );

                          case RequestStatusEnum.loaded:
                            return ListView.separated(
                              padding: EdgeInsets.only(left: AppSizes.ph16),
                              itemCount: controller.newsEverything
                                  .take(6)
                                  .length,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                final model = controller.newsEverything[index];
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            NewsDetailsScreen(model: model),
                                      ),
                                    );
                                  },
                                  child: SizedBox(
                                    width: 240,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        AppSizes.r12,
                                      ),
                                      child: Stack(
                                        children: [
                                          if (model.urlToImage != null)
                                            Image.network(
                                              width: AppSizes.w240,
                                              height: AppSizes.h140,
                                              model.urlToImage!,
                                              fit: BoxFit.cover,
                                            ),
                                          Positioned.fill(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    Colors.black.withValues(
                                                      alpha: 0.5,
                                                    ),
                                                    Colors.black.withValues(
                                                      alpha: 0.7,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: AppSizes.ph8,
                                            right: AppSizes.pw8,
                                            child: BookmarkButton(
                                              article: model,
                                              size: 24,
                                              activeColor: Colors.white,
                                              inactiveColor: Colors.white70,
                                            ),
                                          ),
                                          Positioned(
                                            bottom: AppSizes.ph12,
                                            left: AppSizes.ph12,
                                            right: AppSizes.ph12,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  model.title!,
                                                  style: TextStyle(
                                                    color: Color(0xffFFFCFC),
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: AppSizes.sp14,
                                                  ),
                                                ),
                                                SizedBox(height: AppSizes.h8),
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Row(
                                                        children: [
                                                          CircleAvatar(
                                                            backgroundImage:
                                                                NetworkImage(
                                                                  model
                                                                      .urlToImage!,
                                                                ),
                                                            radius:
                                                                AppSizes.r10,
                                                          ),
                                                          SizedBox(
                                                            width: AppSizes.w8,
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              model.author ??
                                                                  '',
                                                              style: TextStyle(
                                                                color: Color(
                                                                  0xffFFFCFC,
                                                                ),
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                fontSize:
                                                                    AppSizes
                                                                        .sp12,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Text(
                                                      model.formatDataTime(),
                                                      style: TextStyle(
                                                        fontSize: AppSizes.sp12,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder: (
                                BuildContext context,
                                int index,
                              ) => SizedBox(width: 12),
                            );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
