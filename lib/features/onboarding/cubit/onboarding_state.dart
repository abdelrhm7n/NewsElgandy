part of 'onboarding_cubit.dart';

// ignore: must_be_immutable
class OnboardingState extends Equatable {
  int currentIndex;

  bool isLastPage;

  OnboardingState({this.currentIndex = 0, this.isLastPage = false});

  @override
  List<Object> get props => [currentIndex, isLastPage];

  OnboardingState copyWith({int? currentIndex, bool? isLastPage}) {
    return OnboardingState(
      currentIndex: currentIndex ?? this.currentIndex,
      isLastPage: isLastPage ?? this.isLastPage,
    );
  }
}
