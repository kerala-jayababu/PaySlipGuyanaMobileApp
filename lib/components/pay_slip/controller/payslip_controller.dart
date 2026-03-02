import 'dart:io';
import 'package:open_filex/open_filex.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/leave_passage/data/models/salary_month_model.dart';
import 'package:payslipguyana/components/pay_slip/data/models/payslip_detail_model.dart';
import 'package:payslipguyana/components/pay_slip/data/models/salary_details_employee_model.dart';
import 'package:payslipguyana/components/pay_slip/data/repositories/payslip_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';
import 'package:path_provider/path_provider.dart';

class PayslipController extends GetxController {

  final PayslipRepository payslipRepository;
  PayslipController(this.payslipRepository);

  var isMonthsLoading = false.obs;
  var isLoading = false.obs;
  var isPDFLoading = false.obs;
  var isPayslipDetailLoading = false.obs;
  RxList<SalaryMonthsModel> salaryMonthsList = <SalaryMonthsModel>[].obs;
  RxList<SalaryDetailsEmployeeData> salaryDetailsEmployeeList = <SalaryDetailsEmployeeData>[].obs;
  /// Payslip detail (single payslip)
  Rx<PaySlipDetailData?> paySlipDetail = Rx<PaySlipDetailData?>(null);
  /// Salary breakdown list
  RxList<EmployeeSalaryDetails> earningData= <EmployeeSalaryDetails>[].obs;
  RxList<EmployeeSalaryDetails> deductionData = <EmployeeSalaryDetails>[].obs;
  dynamic totalAmount=0.00;
  //
  RxInt selectedSalaryFromMonthId = 0.obs;
  RxInt selectedSalaryToMonthId = 0.obs;
  RxString selectedSalaryFromMonth = "".obs;
  RxString selectedSalaryToMonth = "".obs;
  RxString userName = "".obs;
  RxString userRole = "".obs;
  RxString userImage = "".obs;
  RxInt selectedIndex = 0.obs;
  @override
  void onInit() {
    super.onInit();
    fetchSalaryMonthList();
    _loadUserProfile();
  }
  void setSelectIndex(int index){
    selectedIndex.value = index;
    update();
  }
  void setTotalAmount(dynamic earning,dynamic deduction){
    totalAmount = earning-deduction;;
    update();
  }
  Future<void> _loadUserProfile() async {
    userName.value = await SharedPrefManager.shared.getUserName();
    userRole.value = await SharedPrefManager.shared.getUserRole();
    userImage.value = await SharedPrefManager.shared.getUserImage();
  }

  void fetchSalaryMonthList() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isMonthsLoading(true);

      final result = await payslipRepository.fetchSalaryMonthData(
          userID
      );
      salaryMonthsList.clear();
      if (result.isSuccess && result.data != null) {
        salaryMonthsList.value = result.data!;
        filterAndSortSalaryMonths();
        setDefaultCurrentYearFirstMonth();
        setDefaultCurrentYearCurrentMonth();
        fetchSalaryDetailsEmployeeList();
      } else {
        salaryMonthsList.clear();
       /* showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );*/
      }
    } catch (e) {
    /*  showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );*/
    } finally {
      isMonthsLoading(false);
    }
  }
  void fetchSalaryDetailsEmployeeList() async {
    try {
      String userID = await SharedPrefManager.shared.getUserID();
      isLoading(true);
      salaryDetailsEmployeeList.clear();
      final result = await payslipRepository.fetchSalaryDetailsEmployeeData(
        selectedSalaryFromMonthId.value,
        selectedSalaryToMonthId.value,
        userID,
      );
      if (result.isSuccess && result.data != null) {
        salaryDetailsEmployeeList.value = result.data!.data ?? [];
      } else {
        salaryDetailsEmployeeList.clear();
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
      isLoading(false);
    }
  }

  Future<void> viewPayslipPdf(
      int idEmployeeSalary,
      String salaryMonth,
      BuildContext context,
      ) async {
    try {
      isPDFLoading(true);

      final result =
      await payslipRepository.generatePayslipPdf(idEmployeeSalary.toString());

      if (result.isSuccess && result.data != null) {
        final bytes = result.data!;

        final dir = await getTemporaryDirectory();
        final file = File(
          "${dir.path}/payslip_$idEmployeeSalary.pdf",
        );

        await file.writeAsBytes(bytes, flush: true);

        context.go("/$routeDashboard/$routePaySlip/$routePdfView?filePath=${file.path}&monthName=$salaryMonth");

      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isPDFLoading(false);
    }
  }

  Future<void> downloadPayslipPdf(
      String idEmployeeSalary,
      BuildContext context,
      ) async {
    try {
      isPDFLoading(true);

      final result =
      await payslipRepository.generatePayslipPdf(idEmployeeSalary);

      if (result.isSuccess && result.data != null) {
        final bytes = result.data!;

        // 📁 App documents directory
        final dir = await getDownloadDirectory();
        //final dir = await getApplicationDocumentsDirectory();

        final filePath =
            "${dir.path}/Payslip_$idEmployeeSalary.pdf";

        final file = File(filePath);
        await file.writeAsBytes(bytes, flush: true);

        showSnackBar(
          bgColor: Colors.green,
          message: "Payslip downloaded successfully",
          context: context,
        );

        //debugPrint("PDF saved at: $filePath");
        openPayslipPdf(
          idEmployeeSalary,
          context,
        );
      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: result.error,
          context: context,
        );
      }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isPDFLoading(false);
    }
  }

  Future<void> openPayslipPdf(
      String idEmployeeSalary,
      BuildContext context,
      ) async {
    try {
      final dir = await getDownloadDirectory();
      //final dir = await getApplicationDocumentsDirectory();
      final filePath = "${dir.path}/Payslip_$idEmployeeSalary.pdf";

      final file = File(filePath);

      if (await file.exists()) {
        await OpenFilex.open(filePath);
      } else {
        showSnackBar(
          bgColor: Colors.red,
          message: "Payslip not found. Please download first.",
          context: context,
        );
      }
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    }
  }

  Future<Directory> getDownloadDirectory() async {
    if (Platform.isAndroid) {
      return Directory('/storage/emulated/0/Download');
    } else {
      return await getApplicationDocumentsDirectory();
    }
  }

  void filterAndSortSalaryMonths() {
    final now = DateTime.now();

    // Current month (start of month)
    final currentMonth = DateTime(now.year, now.month);

    // Current Salary Month + 2
    final maxAllowedMonth = DateTime(
      currentMonth.year,
      currentMonth.month + 2,
    );

    final filteredList = salaryMonthsList.where((item) {
      if (item.salaryMonthDate == null) return false;

      final date = DateTime.parse(item.salaryMonthDate!);

      // Normalize salary month date to month start
      final salaryMonth = DateTime(date.year, date.month);

      return salaryMonth.isBefore(maxAllowedMonth) ||
          salaryMonth.isAtSameMomentAs(maxAllowedMonth);
    }).toList();

    // 🔁 Normal order: Jan → Dec
    filteredList.sort((a, b) {
      final dateA = DateTime.parse(a.salaryMonthDate!);
      final dateB = DateTime.parse(b.salaryMonthDate!);
      return dateA.compareTo(dateB);
    });

    salaryMonthsList.value = filteredList;
  }

  void setDefaultCurrentYearFirstMonth() {
    final currentYear = DateTime.now().year;


    try {
      final firstMonthOfYear = salaryMonthsList.firstWhere(
            (item) =>
        DateTime.parse(item.salaryMonthDate!).year == currentYear,
      );
      selectedSalaryFromMonthId.value = firstMonthOfYear.idSalaryMonth!;
      selectedSalaryFromMonth.value=firstMonthOfYear.salaryMonthText!;
      selectedSalaryToMonthId.value = firstMonthOfYear.idSalaryMonth!;
      selectedSalaryToMonth.value = firstMonthOfYear.salaryMonthText!;
    } catch (e) {
// No month found for current year → keep dropdown unselected
      selectedSalaryFromMonthId.value = 0;
      selectedSalaryFromMonth.value="";
    }
  }
  void setDefaultCurrentYearCurrentMonth() {
    final now = DateTime.now();
    try {
      final currentMonthItem = salaryMonthsList.firstWhere(
            (item) {
          final date = DateTime.parse(item.salaryMonthDate!);
          return date.year == now.year && date.month == now.month;
        },
      );
      selectedSalaryToMonthId.value = currentMonthItem.idSalaryMonth!;
      selectedSalaryToMonth.value = currentMonthItem.salaryMonthText!;
    } catch (e) {
// If current month not found → fallback to first month of year
      setDefaultCurrentYearFirstMonth();
    }
  }

  /// Fetch Payslip Detail
  Future<void> fetchPaySlipDetail(
      String IdSalaryMonth,
      BuildContext context,
      ) async {
    try {
      isPayslipDetailLoading(true);

      String userID = await SharedPrefManager.shared.getUserID();
      final result =
      await payslipRepository.fetchPaySlipDetails(IdSalaryMonth,userID);


      if (result.isSuccess && result.data != null) {
        final list = result.data!.data ?? [];


        if (list.isNotEmpty) {
          paySlipDetail.value = list.first;
          final details = list.first.employeeSalaryDetails ?? [];
          setTotalAmount(paySlipDetail.value!.totalEarnings,paySlipDetail.value!.totalDeductions);
          splitSalaryDetails(details);
        } else {
          paySlipDetail.value = null;
          earningData.clear();
          deductionData.clear();
        }
      } else {
        _showError(result.error, context);
      }
    } catch (e) {
      _showError(e.toString(), context);
    } finally {
      isPayslipDetailLoading(false);
    }
  }
  void splitSalaryDetails(List<EmployeeSalaryDetails> list) {
    earningData.value =
        list.where((e) => e.headType == "EARNING").toList();
    deductionData.value =
        list.where((e) => e.headType == "DEDUCTION").toList();
  }
  void _showError(String msg, BuildContext context) {
    showSnackBar(
      bgColor: Colors.red,
      message: msg,
      context: context,
    );
  }
}
