import 'dart:math';
import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/widgets/bookmark_buttom.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';
import 'package:newelgandy/features/news_details/news_details_screen.dart';

class NewsItem extends StatelessWidget {
  const NewsItem({super.key, required this.model});
  final NewsArticleModel model;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NewsDetailsScreen(model: model),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizes.ph16,
          vertical: AppSizes.pw8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.r8),
              child: Image.network(
                model.urlToImage ?? '',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/images/news.jpg',
                    height: AppSizes.ph70,
                    width: AppSizes.w140,
                  );
                },
                height: AppSizes.ph70,
                width: AppSizes.w140,
              ),
            ),
            SizedBox(width: AppSizes.w8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    model.title ?? 'No Title',
                    style: TextStyle(
                      fontSize: AppSizes.sp16,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: AppSizes.r10,
                        backgroundImage: NetworkImage(model.urlToImage ?? ''),
                      ),
                      SizedBox(width: AppSizes.w8),
                      Expanded(
                        child: Row(
                          children: [
                            Text(
                              (model.author ?? '').substring(
                                0,
                                min((model.author ?? '').length, 10),
                              ),
                              style: TextStyle(
                                color: Color(0xff141414),
                                fontWeight: FontWeight.w400,
                                fontSize: AppSizes.sp12,
                              ),
                            ),
                            SizedBox(width: AppSizes.w8),
                            Expanded(
                              child: Text(
                                model.formatDataTime(),
                                style: TextStyle(
                                  color: Color(0xff141414),
                                  fontWeight: FontWeight.w400,
                                  fontSize: AppSizes.sp12,
                                ),
                              ),
                            ),
                            BookmarkButton(
                              article: model,
                              size: 20,
                            ),
                          ],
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
    );
  }
}
