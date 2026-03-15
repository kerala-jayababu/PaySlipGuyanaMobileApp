import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payslipguyana/components/add_clockin_out/ui/add_clock_in_out.dart';
import 'package:payslipguyana/components/add_leave_passage/ui/add_leave_passage.dart';
import 'package:payslipguyana/components/add_overtime_transaction/ui/add_overtime_transaction.dart';
import 'package:payslipguyana/components/apply_leave/ui/apply_leave.dart';
import 'package:payslipguyana/components/attendance_detail/ui/attendance_detail.dart';
import 'package:payslipguyana/components/attendance_report/ui/attendance_report.dart';
import 'package:payslipguyana/components/clock_in_out/ui/clockin_out_report.dart';
import 'package:payslipguyana/components/dashboard/ui/dashboard_screen.dart';
import 'package:payslipguyana/components/edit_leave_passage/ui/edit_leave_passage.dart';
import 'package:payslipguyana/components/edit_overtime_transaction/ui/edit_overtime_transaction.dart';
import 'package:payslipguyana/components/error_page/view.dart';
import 'package:payslipguyana/components/leave_passage/data/models/leave_passage_model.dart';
import 'package:payslipguyana/components/leave_passage/ui/leave_passage.dart';
import 'package:payslipguyana/components/leave_report/data/models/leave_employee_model.dart';
import 'package:payslipguyana/components/leave_report/ui/leave_report.dart';
import 'package:payslipguyana/components/login/ui/login_screen.dart';
import 'package:payslipguyana/components/manual_access/ui/manual_access.dart';
import 'package:payslipguyana/components/manual_access/ui/view.dart';
import 'package:payslipguyana/components/otp/ui/otp_screen.dart';
import 'package:payslipguyana/components/overtime_transaction/data/models/overtime_transaction_model.dart';
import 'package:payslipguyana/components/overtime_transaction/ui/overtime_transaction.dart';
import 'package:payslipguyana/components/pay_slip/ui/detail/pay_slip_detail.dart';
import 'package:payslipguyana/components/pay_slip/ui/pay_slip.dart';
import 'package:payslipguyana/components/pdf_view/ui/pdf_view.dart';
import 'package:payslipguyana/components/resignation_request/ui/resignation_view.dart';
import 'package:payslipguyana/components/splash/view.dart';
import 'package:payslipguyana/components/update_leave/ui/update_leave.dart';

const String routeInitial = '/';
const String routeLogin = 'login';
const String routeOTP = 'otp';
const String routeDashboard = 'dashboard';
const String routeAttendanceReport = 'attendanceReport';
const String routeAddOvertimeTransaction2 = 'addOvertimeTransaction2';
const String routeApplyLeave2 = 'applyLeave2';
const String routeAttendanceDetail = 'attendanceDetail';
const String routeManualAccess = 'manualAccess';
const String routeOvertimeTransaction = 'overtimeTransaction';
const String routeAddOvertimeTransaction = 'addOvertimeTransaction';
const String routeEditOvertimeTransaction = 'editOvertimeTransaction';
const String routeClockInOut = 'clockInOut';
const String routeAddCheckInCheckOut = 'addCheckInCheckOut';
const String routeAddLeavePassage = 'addLeavePassage';
const String routeEditLeavePassage = 'editLeavePassage';
const String routeLeavePassage = 'leavePassage';
const String routeApplyLeave = 'applyLeave';
const String routeUpdateLeave = 'updateLeave';
const String routeResignationRequest = 'resignationRequest';
const String routeLeaveReport = 'leaveReport';
const String routePaySlip = 'paySlip';
const String routePaySlipDetail= 'paySlipDetail';
const String routePdfView = 'pdfView';

final GoRouter appRoutes = GoRouter(
  routes: [
    GoRoute(
      path: routeInitial,
      pageBuilder: (context, state) =>
          MaterialPage(key: state.pageKey, child: SplashScreen()),
      routes: [
        GoRoute(
          path: routeLogin,
          pageBuilder: (context, state) {
            return MaterialPage(key: state.pageKey, child: LoginScreen());
          },
        ),
        GoRoute(
          path: routeOTP,
          pageBuilder: (context, state) {
            final email = state.uri.queryParameters["email"] ?? "";
            return MaterialPage(
              key: state.pageKey,
              child: OTPScreen(emailAddress: email),
            );
          },
        ),
        GoRoute(
          path: routeDashboard,
          pageBuilder: (context, state) =>
              MaterialPage(key: state.pageKey, child: DashboardPage()),
          routes: [
            GoRoute(
              path: routeAttendanceReport,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: AttendanceReport(),
                );
              },
              routes: [
                GoRoute(
                  path:  routeApplyLeave2,
                  pageBuilder: (context, state) {
                    final selectedToDate = state.uri.queryParameters["selectedToDate"] ?? "";
                    final selectedFromDate = state.uri.queryParameters["selectedFromDate"] ?? "";
                    return MaterialPage(
                      key: state.pageKey,
                      child: ApplyLeaveScreenView(isFromReport: true,selectedToDate: selectedToDate,selectedFromDate: selectedFromDate),
                    );
                  },
                ),
                GoRoute(
                    path:  routeAttendanceDetail,
                    pageBuilder: (context, state) {
                      final date = state.uri.queryParameters["date"] ?? "";
                      final filterDate = state.uri.queryParameters["filterDate"] ?? "";
                      final lastOutTime = state.uri.queryParameters["lastOutTime"] ?? "";
                      final firstInTime = state.uri.queryParameters["firstInTime"] ?? "";
                      final actualHours = state.uri.queryParameters["actualHours"] ?? "";
                      final statusDetail = state.uri.queryParameters["statusDetail"] ?? "";
                      final totalHours = state.uri.queryParameters["totalHours"] ?? "";
                      final expectedOutTime = state.uri.queryParameters["expectedOutTime"] ?? "";
                      final expectedInTime = state.uri.queryParameters["expectedInTime"] ?? "";
                      return MaterialPage(
                        key: state.pageKey,
                        child: AttendanceDetail(
                          expectedOutTime: expectedOutTime,expectedInTime: expectedInTime,
                          date: date,lastOutTime: lastOutTime,firstInTime: firstInTime,
                        filterDate: filterDate,
                        actualHours: actualHours,statusDetail: statusDetail,totalHours: totalHours,),
                      );
                    },
                ),

                GoRoute(
                  path: routeAddOvertimeTransaction2,
                  pageBuilder: (context, state) {
                    final date = state.uri.queryParameters["date"] ?? "";
                    final startTime = state.uri.queryParameters["startTime"] ?? "";
                    return MaterialPage(
                      key: state.pageKey,
                      child: AddOvertimeScreenView(date: date,startTime: startTime),
                    );
                  },
                ),
              ]
            ),
            GoRoute(
                path: routeManualAccess,
                pageBuilder: (context, state) {
                  return MaterialPage(
                    key: state.pageKey,
                    child: ManualAccess(),
                  );
                }
            ),
            GoRoute(
              path: routeOvertimeTransaction,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: OvertimeTransaction(),
                );
              },
              routes: [
                GoRoute(
                  path: routeAddOvertimeTransaction,
                  pageBuilder: (context, state) {
                    return MaterialPage(
                      key: state.pageKey,
                      child: AddOvertimeScreenView(date: "",startTime: ""),
                    );
                  },
                ),
                GoRoute(
                  path: routeEditOvertimeTransaction,
                  builder: (context, state) {
                    final OvertimeTransactionData data =
                    state.extra as OvertimeTransactionData;
                    return EditOvertimeScreenView(overtimeTransactionData: data);
                  },
                ),
              ]
            ),
            GoRoute(
              path: routeClockInOut,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: ClockInOutScreen(),
                );
              },     routes: [
              GoRoute(
                  path:  routeAddCheckInCheckOut,
                  pageBuilder: (context, state) {
                    final missingType = state.uri.queryParameters["missingType"] ?? "";
                    final date = state.uri.queryParameters["date"] ?? "";
                    final idClock = state.uri.queryParameters["idClock"] ?? "";
                    final outTime = state.uri.queryParameters["outTime"] ?? "";
                    final inTime = state.uri.queryParameters["inTime"] ?? "";
                    return MaterialPage(
                      key: state.pageKey,
                      child: AddMissingScreenView(missingType: missingType,date: date,idClock: idClock,outTime: outTime,inTime: inTime),
                    );
                  }
              ),

            ]),
            GoRoute(
                path:  routeLeavePassage,
                pageBuilder: (context, state) {
                  return MaterialPage(
                    key: state.pageKey,
                    child: LeavePassageScreenView(),
                  );
                },
              routes: [
                GoRoute(
                    path:  routeAddLeavePassage,
                    pageBuilder: (context, state) {
                      return MaterialPage(
                        key: state.pageKey,
                        child: AddLeavePassageScreenView(),
                      );
                    },
                    routes: [

                    ]
                ),
                GoRoute(
                    path:  routeEditLeavePassage,
                    pageBuilder: (context, state) {
                      final leavePassageID = state.uri.queryParameters["leavePassageID"] ?? "";
                      final idSalaryMonth = state.uri.queryParameters["idSalaryMonth"] ?? "";
                      final LeavePassageData data = state.extra as LeavePassageData;
                      return MaterialPage(
                        key: state.pageKey,
                        child: EditLeavePassageScreenView(
                            leavePassageData: data,
                            leavePassageID: leavePassageID,idSalaryMonth: idSalaryMonth),
                      );
                    },
                    routes: [

                    ]
                ),

              ]
            ),
            GoRoute(
              path:  routeApplyLeave,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: ApplyLeaveScreenView(isFromReport: false,selectedFromDate: "",selectedToDate: "",),
                );
              },
            ),
            GoRoute(
              path:  routeResignationRequest,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: ResignationScreen(),
                );
              },
            ),
            GoRoute(
              path:  routeLeaveReport,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: LeaveReportDashboard(),
                );
              },
                routes: [
                  GoRoute(
                    path:  routeUpdateLeave,
                    pageBuilder: (context, state) {
                      final LeaveApplicationsEmployeeModel data = state.extra as LeaveApplicationsEmployeeModel;
                      return MaterialPage(
                        key: state.pageKey,
                        child: UpdateLeaveScreenView(leaveApplicationsModel:data),
                      );
                    },)
                ]
            ),
            GoRoute(
              path:  routePaySlip,
              pageBuilder: (context, state) {
                return MaterialPage(
                  key: state.pageKey,
                  child: PaySlipScreen(),
                );
              },
              routes: [
                GoRoute(
                  path:  routePdfView,
                  pageBuilder: (context, state) {
                    final filePath = state.uri.queryParameters["filePath"] ?? "";
                    final monthName = state.uri.queryParameters["monthName"] ?? "";
                    return MaterialPage(
                      key: state.pageKey,
                      child: PDFScreenView(
                          monthName: monthName,
                          filePath: filePath),
                    );
                  },
                ),
                GoRoute(
                  path:  routePaySlipDetail,
                  pageBuilder: (context, state) {
                    final IdSalaryMonth = state.uri.queryParameters["IdSalaryMonth"] ?? "";
                    final IdSalaryName = state.uri.queryParameters["IdSalaryName"] ?? "";
                    final IdEmployeeSalary = state.uri.queryParameters["IdEmployeeSalary"] ?? "";
                    return MaterialPage(
                      key: state.pageKey,
                      child: PaySlipDetailScreen(IdSalaryMonth: IdSalaryMonth,IdSalaryName: IdSalaryName,IdEmployeeSalary: IdEmployeeSalary),
                    );
                  },
                ),
              ]
            ),

          ],
        ),
      ],
    ),
  ],
  errorPageBuilder: (context, state) => MaterialPage(
    child: ErrorScreen(exception: state.error.toString()),
    key: state.pageKey,
  ),
  redirect: (BuildContext context, GoRouterState state) {
    return null;
  },
);
