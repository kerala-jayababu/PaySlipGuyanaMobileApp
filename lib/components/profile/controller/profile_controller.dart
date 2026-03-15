import 'package:get/get.dart';
import 'package:payslipguyana/components/profile/data/models/bank_account_model.dart';
import 'package:payslipguyana/components/profile/data/models/experience_model.dart';
import 'package:payslipguyana/components/profile/data/models/profile_model.dart';
import 'package:payslipguyana/components/profile/data/models/qualification_model.dart';
import 'package:payslipguyana/components/profile/data/repositories/profile_repository.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
class ProfileController extends GetxController {

  final ProfileRepository profileRepository;
  ProfileController(this.profileRepository);

  var isLoading = false.obs;
  var isBankLoading = false.obs;
  var isQualificationLoading = false.obs;
  var isExperienceLoading = false.obs;
  RxBool isAPILoading = false.obs;
  Rx<ProfileData?> profileDetail = Rx<ProfileData?>(null);
  RxList<BankAccountData> bankAccountList = <BankAccountData>[].obs;
  RxList<QualificationData> qualificationList = <QualificationData>[].obs;
  RxList<ExperienceData> experienceList = <ExperienceData>[].obs;

  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;
  @override
  void onInit() {
    super.onInit();

  }


  Future<void> loadProfileDataSequentially() async {
    try {
      isAPILoading(true);
      await _loadUserProfile();
      await fetchProfileDetail();     // 1️⃣
      await fetchBankAccount();       // 2️⃣
      await fetchQualification();     // 3️⃣
      await fetchExperience();        // 4️⃣

    } catch (e) {

    } finally {
      isAPILoading(false);
    }
  }

  Future<void> _loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }


  /// Fetch Payslip Detail
  Future<void> fetchProfileDetail() async {
    try {
      isLoading(true);

      String userID = await SharedPrefManager.shared.getUserID();
      final result = await profileRepository.fetchProfileData(userID);

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];

        if (list.isNotEmpty) {
          profileDetail.value = list.first;
        } else {
          profileDetail.value = null;
        }
      }
    } catch (e) {
     // _showError(e.toString(), context);
    } finally {
      isLoading(false);
    }
  }

  Future fetchBankAccount() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isBankLoading(true);

      final result = await profileRepository.fetchBankAccountData(
        userID,
      );

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];

       /* list.sort(
              (a, b) => (a.bankName ?? "")
              .toLowerCase()
              .compareTo((b.bankName ?? "").toLowerCase()),
        );*/

        bankAccountList.value = list;
      }else {
        bankAccountList.clear();
       /* showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );*/
      }
    } catch (e) {
     /* showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );*/
    } finally {
      isBankLoading(false);
    }
  }
  Future fetchQualification() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isQualificationLoading(true);

      final result = await profileRepository.fetchQualificationData(
        userID,
      );

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];

        // ✅ SORT by bankName
       /* list.sort(
              (a, b) => (a.qualificationName ?? "")
              .toLowerCase()
              .compareTo((b.qualificationName ?? "").toLowerCase()),
        );*/

        qualificationList.value = list;
      } else {
        qualificationList.clear();
        /* showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );*/
      }
    } catch (e) {
      /* showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );*/
    } finally {
      isQualificationLoading(false);
    }
  }
  Future fetchExperience() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isExperienceLoading(true);

      final result = await profileRepository.fetchExperienceData(
        userID,
      );

      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];

        // ✅ SORT by bankName
       /* list.sort(
              (a, b) => (a.companyName ?? "")
              .toLowerCase()
              .compareTo((b.companyName ?? "").toLowerCase()),
        );*/

        experienceList.value = list;
      } else {
        experienceList.clear();
        /* showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );*/
      }
    } catch (e) {
      /* showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );*/
    } finally {
      isExperienceLoading(false);
    }
  }
  String calculateDuration(String fromDate, String toDate) {
    try {
      final from = DateTime.parse(fromDate);
      final to = DateTime.parse(toDate);

      final int totalDays = to.difference(from).inDays;

      // Average year length including leap years
      final double years = totalDays / 365.25;

      // Round to 1 decimal (change to 2 if needed)
      final double roundedYears = double.parse(years.toStringAsFixed(1));

      return "${formatDate(fromDate)} to ${formatDate(toDate)}\n"
          "(${roundedYears} years)";
    } catch (e) {
      return "";
    }
  }

}
