import 'package:flutter/material.dart';
import 'package:payslipguyana/components/dashboard/data/models/response_model.dart';
import 'package:payslipguyana/config/constants.dart';
import 'package:payslipguyana/services/http_service.dart';
import 'package:payslipguyana/utils/shared_preference_manager.dart';

class AddClockInOutRepository {

  Future<ApiResult<ResponseModel>> addMissingTimeAPI({
    required String time,
    required String date,
    required String reason,
    required String idClock,
    required String clockType,
  }) async {
    final userID = await SharedPrefManager.shared.getUserID();

    final List<Map<String, dynamic>> body = [
      {
        "idClockDetail": int.parse(idClock),
        "idEmployee": int.parse(userID),
        "clockType": clockType,
        "time": "$date $time",
        "reason": reason,
      }
    ];

    //debugPrint("REQUEST BODY => $body");

    return await apiHelper.post<ResponseModel>(
      AppConstants.updateClockInOutMissingEntriesUrl,
      data: body, // ✅ RAW JSON ARRAY
      parse: (body) => ResponseModel.fromJson(body),
    );
  }
}





