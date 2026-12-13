import 'package:flutter/material.dart';

class OnboardingController extends ChangeNotifier {
final   PageController controller=PageController();
  int currentIndex = 0;
  bool isLastPage=false;

  void pageController(int index) {
    if(index==2){
      isLastPage=true;
    }else{
      isLastPage=false;
    }

    currentIndex = index;
    notifyListeners();
  }
}
