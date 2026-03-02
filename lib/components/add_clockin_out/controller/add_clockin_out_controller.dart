import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/add_clockin_out/data/repositories/add_clock_inout_repository.dart';
import 'package:payslipguyana/components/clock_in_out/controller/clockin_out_controller.dart';
import 'package:payslipguyana/components/clock_in_out/data/repositories/clockin_out_repository.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';
import 'package:payslipguyana/utils/show_snackbar.dart';

class AddClockInOutController extends GetxController {
  final AddClockInOutRepository addClockInOutRepository;
  AddClockInOutController(this.addClockInOutRepository);

  var isLoading = false.obs;

  TimeOfDay? selectedTime;
  RxString selectedTimeText = "".obs;

  TextEditingController reasonController = TextEditingController();

  RxBool isFormValid = false.obs;

  void validateForm() {
    isFormValid.value =
        selectedTime != null && reasonController.text.trim().isNotEmpty;
  }

  void clearData(){
    isLoading.value=false;

    selectedTime=null;
    selectedTimeText.value="";
    reasonController.text="";

  }
  Future<void> pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: false, // 12-hour
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      selectedTime = picked;
      // 👇 FORCE AM/PM using DateFormat
      final now = DateTime.now();
      final dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      selectedTimeText.value = DateFormat('hh:mm a').format(dateTime);
      validateForm();
    }
  }


  void addMissingTimeAPI({required String idClock,required String date,required String clockType,required BuildContext context}) async {
    try {
      isLoading(true);
      await addClockInOutRepository.addMissingTimeAPI(
          reason: reasonController.text.trim(),idClock: idClock,date: date,clockType: clockType,time: formatTimeOfDay(selectedTime)).then((result) async {
        if (result.isSuccess && result.data != null) {
          showSnackBar(
            bgColor: Colors.green,
            message: "Missing Details Saved Successfully",
            context: context,
          );
          Get.put(ClockInOutController(ClockInOutRepository()));
          Get.find<ClockInOutController>().fetchCheckInCheckOut(context);
          context.go("/$routeDashboard/$routeClockInOut");
        } else {
          showSnackBar(
            bgColor: Colors.red,
            message: result.error,
            context: context,
          );
        }
      });
    } catch (e) {
      showSnackBar(
        bgColor: Colors.red,
        message: e.toString(),
        context: context,
      );
    } finally {
      isLoading(false);
    }
  }

}
