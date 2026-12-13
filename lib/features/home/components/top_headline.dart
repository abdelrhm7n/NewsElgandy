
import 'package:material_ui/material_ui.dart';
import 'package:newelgandy/features/home/components/news_item.dart';
import 'package:newelgandy/features/home/home_controller.dart';
import 'package:provider/provider.dart';

class TopHeadline extends StatelessWidget {
  const TopHeadline({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, child) {
        return SliverList.builder(
          itemCount: controller.newsTopHeadlineList.length,
          itemBuilder: (context, index) {
            final model = controller.newsTopHeadlineList[index];
            return NewsItem(model: model);
          },
        );
      },
    );
  }
}
