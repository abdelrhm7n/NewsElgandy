import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';
import 'package:newelgandy/core/datasource/local_data/preferences_manger.dart';
import 'package:newelgandy/features/auth/login_screen.dart';
import 'package:newelgandy/features/onboarding/cubit/onboarding_cubit.dart';
import 'package:newelgandy/features/onboarding/model/onboarding_model.dart';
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
    return BlocProvider(
      create: (context) => OnboardingCubit(),
      child: Builder(
        builder: (context) {
          final controller = context.read<OnboardingCubit>();
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Color(0xFFF5F5F5),
              actions: [
                BlocBuilder<OnboardingCubit, OnboardingState>(
                  builder: (context, state) {
                    return state.isLastPage
                        ? SizedBox()
                        : TextButton(
                            onPressed: () {
                              onFinish(context);
                            },
                            child: Text(
                              'Skip',
                              style: TextStyle(fontSize: AppSizes.sp16),
                            ),
                          );
                  },
                ),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(
                vertical: AppSizes.ph30,
                horizontal: AppSizes.pw16,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      itemCount: OnboardingModel.onboardingData.length,
                      onPageChanged: (int index) {
                        context.read<OnboardingCubit>().onPageChange(index);
                      },
                      controller: controller.pageController,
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
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return SmoothPageIndicator(
                        controller: context
                            .read<OnboardingCubit>()
                            .pageController,
                        count: 3,
                        effect: SwapEffect(activeDotColor: Color(0xffC53030)),
                      );
                    },
                  ),
                  SizedBox(height: AppSizes.h120),
                  BlocBuilder<OnboardingCubit, OnboardingState>(
                    builder: (context, state) {
                      return ElevatedButton(
                        onPressed: () {
                          if (!state.isLastPage) {
                            controller.pageController.nextPage(
                              duration: Duration(microseconds: 1),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            onFinish(context);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(
                            MediaQuery.of(context).size.width,
                            AppSizes.h52,
                          ),
                        ),

                        child: Text(state.isLastPage ? 'Get Start' : 'Next'),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
