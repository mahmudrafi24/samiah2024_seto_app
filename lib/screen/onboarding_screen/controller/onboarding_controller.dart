import 'package:get/get.dart';

class OnboardingController extends GetxController {
  var currentIndex = 0.obs;
  var isLastPage = false.obs;

  void onPageChange(int index) {
    currentIndex.value = index;
    if (index == 3) {
      isLastPage.value = true;
    } else {
      isLastPage.value = false;
    }
  }

  void nextPage() {
    if (currentIndex.value < 2) {
      currentIndex.value++;
    }
  }

  void onSkip() {
    currentIndex.value = 3;
    isLastPage.value = true;
  }

  void onGetStarted() {
    currentIndex.value = 0;
    isLastPage.value = false;
  }
}
