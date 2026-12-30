import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/features/home/categories_screen.dart';
import 'package:newelgandy/features/home/components/view_all_component.dart';
import 'package:newelgandy/features/home/cubit/home_cubit.dart';
import 'package:provider/provider.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: BlocBuilder<HomeCubit,HomeState>(
        builder: (context, state) {
          return Column(
            children: [
              ViewAllComponent(
                title: 'Categories',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return BlocProvider.value(
                          value: context.read<HomeCubit>(),
                          child: CategoriesScreen(),
                        );
                      },
                    ),
                  );
                },
                colorTitle: Color(0xff141414),
              ),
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
                    padding: EdgeInsets.only(right: AppSizes.ph12),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: AppSizes.w8),
                    itemBuilder: (context, index) {
                      bool isSelected =
                          categories[index] == state.selectedCategory;
                      return GestureDetector(
                        onTap: () {

                          context.read<HomeCubit>().updateSelectedCategory(categories[index]);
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
            ],
          );
        },
      ),
    );
  }
}

List<String> categories = [
  'business',
  'entertainment',
  'general',
  'health',
  'science',
  'sports',
  'technology',
];
