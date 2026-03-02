import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DashboardController extends GetxController {
  RxInt selectedIndex = 0.obs;
  RxString base64Image = "".obs;
  final box = GetStorage();
  @override
  void onInit() {
    super.onInit();
    base64Image.value = box.read("company_logo") ?? "";
  }
  void changeTab(int index) {
    selectedIndex.value = index;
  }
}
