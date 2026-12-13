import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/features/auth/login_screen.dart';
import 'package:newelgandy/features/onboarding/controller/onboarding_controller.dart';
import 'package:newelgandy/features/onboarding/model/onboarding_model.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  void onFinish(BuildContext context) {
    PreferencesManger().setBool('onboardingCompleted', true);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingController(),
      builder: (context, child) {
        final controller = context.read<OnboardingController>();
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xFFF5F5F5),
            actions: [
              Consumer(
                builder: (context, OnboardingController value, child) {
                  return value.isLastPage
                      ? SizedBox()
                      : TextButton(
                          onPressed: () {
                            onFinish(context);
                          },
                          child: Text('Skip', style: TextStyle(fontSize: AppSizes.sp16)),
                        );
                },
              ),
            ],
          ),
          body: Padding(
            padding:  EdgeInsets.symmetric(vertical: AppSizes.ph30, horizontal: AppSizes.pw16),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    itemCount: OnboardingModel.onboardingData.length,
                    onPageChanged: (int index) {
                      context.read<OnboardingController>().pageController(
                        index,
                      );
                    },
                    controller: controller.controller,
                    itemBuilder: (context, index) {
                      final model = OnboardingModel.onboardingData[index];
                      return Column(
                        children: [
                          Image.asset(model.image),
                          SizedBox(height: AppSizes.h16),
                          Text(
                            model.title,
                            style: TextStyle(
                              color: Color(0xff4E4B66),
                              fontSize: AppSizes.sp20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: AppSizes.h15),
                          Text(
                            model.desc,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xff6E7191),
                              fontSize: AppSizes.sp16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Consumer<OnboardingController>(
                  builder: (context, OnboardingController value, child) {
                    return SmoothPageIndicator(
                      controller: value.controller,
                      count: 3,
                      effect: SwapEffect(activeDotColor: Color(0xffC53030)),
                    );
                  },
                ),
                SizedBox(height: AppSizes.h120),
                Consumer<OnboardingController>(
                  builder: (context, OnboardingController value, child) {
                    return ElevatedButton(
                      onPressed: () {
                        if(!value.isLastPage){
                          controller.controller.nextPage(
                            duration: Duration(microseconds: 1),
                            curve: Curves.easeInOut,
                          );
                        }else{
                          onFinish(context);
                        }

                      },
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(MediaQuery.of(context).size.width, AppSizes.h52),
                      ),

                      child: Text(value.isLastPage ? 'Get Start' : 'Next'),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
