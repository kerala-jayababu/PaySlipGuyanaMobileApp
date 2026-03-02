class AppConstants {
  static const String devMainUrl = "http://217.216.50.125:8083/";
  static const String prodMainUrl = "https://api.yourcompany.com/";

  /////////////////////////////////
  static const bool isProduction = false;

  static String get mainUrl => isProduction ? prodMainUrl : devMainUrl;

  static String get baseUrl => "${mainUrl}api/v1/";
  ////////////Employee Permissions///////////
  static const String getEmployeePermissionsURL = "RoleBasedScreens/GetEmployeePermissionsById?";
  /////////////////////////////////
  static const String getSystemParametersUrl = "MasterData/GetSystemParameters";
  static const String loginUrl = "account/login";
  static const String getOTPUrl = "Account/SetOTP?";
  static const String validOTPUrl = "Account/ValidateOTP?";

  ////Attendance Report//////
  static const String attendanceReportUrl = "Shift/GetDayAttendanceDetails?";
  static const String attendanceDetailUrl = "Shift/GetClockInClockOutDetails?";

  ////ClockInClockOut Report//////
  static const String checkInCheckOutUrl = "Shift/GetClockInClockOutDetailsOfEmployeeGroupedByDate?";
  static const String updateClockInOutMissingEntriesUrl = "Shift/UpdateClockInOutMissingEntries";

  /////Leave Passage//////
  static const String getLeavePassagesListUrl = "LeavePassages/GetLeavePassagesByemployeeId?";
  static const String updateLeavePassagesListUrl = "LeavePassages/UpdateLeavePassage";
  static const String addLeavePassagesListUrl = "LeavePassages/AddLeavePassage";

  //Overtime Transaction
  static const String overtimeTransactionUrl = "SelfPortal/GetOvertimeTransactionsForSelfPortal?";
  static const String addOvertimeTransactionUrl = "PayRollManagement/AddOvertimeTransaction";
  static const String updateOvertimeTransactionUrl = "PayRollManagement/UpdateOvertimeTransaction";
  static const String overTimeTransactionAllowedUrl = "PayRollManagement/IsOverTimeTransactionAllowed/";

  //Apply Leave
  static const String getAllWorkYears = "Common/GetAllWorkYears";
  static const String getLeaveEmployeeUrl = "LeaveManagement/GetLeaveSetupOfAnEmployee?";
  static const String calculateLeaveDaysAsyncUrl = "LeaveManagement/CalculateLeaveDaysAsync?";
  static const String applyLeaveUrl = "LeaveManagement/AddUpdateLeaveApplication";
  static const String updateLeaveApplicationUrl = "LeaveManagement/AddUpdateLeaveApplication";
  static const String leaveApplicationsEmployeeUrl = "LeaveManagement/GetLeaveApplicationsEmployee?";
  static const String cancelLeaveApplicationsUrl = "LeaveManagement/CancelLeaveApplication";

  //Leave Report
  static const String leaveReportDashboardUrl = "LeaveManagement/GetLeaveDashboardEmployee?";

  //Payslip
  static const String getAllSalaryMonthsUrl = "Common/GetAllSalaryMonths?";
  static const String getCurrentWorkYearMonthsUrl = "LeavePassages/GetCurrentWorkYearMonths";
  static const String getSalaryDetailsEmployeeUrl = "SelfPortal/GetSalaryDetailsEmployee?";
  static const String generatePayslipPdfUrl = "SalaryGeneration/GeneratePayslipPdf?";
  static const String getPaySlipDetailsUrl = "SelfPortal/GetPaySlipDetails?";

  //Profile
  static const String getEmployeeProfileUrl = "Employee/GetEmployeeProfileByID?";
  static const String getEmployeeBankAccountsUrl = "Employee/GetEmployeeBankAccountsByID?";
  static const String getEmployeeQualificationsUrl = "Employee/GetEmployeeQualifications?";
  static const String getEmployeeExperiencesUrl = "Employee/GetEmployeeExperiences?";
  //Resignation
  static const String submitResignationUrl ="EmployeeOffBoarding/SubmitResignation";
  static const String getExitTypesUrl ="EmployeeOffBoarding/GetExitTypes";
  //Notification
  static const String getEmployeeNotificationUrl ="Common/GetMobileNotificationsForEmployee?";
  static const String updateEmployeeNotificationUrl ="Common/UpdateMobileNotificationReadStatus?";
  //Manual Access
  static const String forgotAccessCardMissingEntryUrl ="Shift/ForgotAccessCardMissingEntry";
}
