import 'dart:math';

import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/widgets/bookmark_buttom.dart';
import 'package:newelgandy/core/widgets/custom_cached_network_image.dart';
import 'package:newelgandy/core/widgets/custom_svg_picture.dart';
import 'package:newelgandy/features/home/models/news_article_model.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key, required this.model});

  final NewsArticleModel model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('News Details'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.pw16),
          child: Column(
            children: [
              SizedBox(height: AppSizes.ph8),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSizes.r4),
                child: CustomCachedNetworkImage(
                  imagePath: model.urlToImage ?? '',
                  width: double.infinity,
                  height: 230,
                ),
              ),
              SizedBox(height: AppSizes.ph16),
              Text(
                model.title ?? '',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: AppSizes.sp20,
                ),
              ),
              SizedBox(height: AppSizes.ph16),
              Row(
                children: [
                  CircleAvatar(
                    radius: AppSizes.r16,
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
                            fontSize: AppSizes.sp14,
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
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSizes.ph16),

              Text(
                model.description ?? '',
                style: TextStyle(
                  fontSize: AppSizes.sp16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff363636),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
