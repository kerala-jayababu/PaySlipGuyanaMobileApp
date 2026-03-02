import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:payslipguyana/components/home/data/models/employee_permissions_model.dart';
import 'package:payslipguyana/components/home/data/repositories/home_repository.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class HomeController extends GetxController {
  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;

  RxString base64Image = "".obs;
  final box = GetStorage();

  final HomeRepository homeRepository;
  HomeController(this.homeRepository);

  Rx<EmployeePermissionsModel?> employeePermissions = Rx<EmployeePermissionsModel?>(null);
  RxList<PermissionData> permissionData = <PermissionData>[].obs;

  var isLoading = false.obs;
  RxBool canAccessResignRequest = false.obs;
  @override
  void onInit() {
    super.onInit();
    //setUserName();
    base64Image.value = box.read("company_logo") ?? "";
    //fetchEmployeePermission();
  }


  Future<void> setUserName() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }


  void fetchEmployeePermission() async {
    try {
      final userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);

      final result =
      await homeRepository.fetchEmployeePermissionData(userID);

      if (result.isSuccess && result.data?.data != null) {
        employeePermissions.value = result.data;
        permissionData.value = result.data!.data ?? [];
        canAccessResignRequest.value = hasResignRequestPermission();
      } else {
        employeePermissions.value = null;
        permissionData.clear();
      }
    } catch (e) {
      /*Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );*/
    } finally {
      isLoading(false);
    }
  }
  bool hasResignRequestPermission() {
    return permissionData.any((screen) =>
    screen.subMenus?.any((sub) =>
    sub.screenCode == 'RESIGNREQUEST' && sub.validPermissions == "VAUD") ?? false);
  }

}