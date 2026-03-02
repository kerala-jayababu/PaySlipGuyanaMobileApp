import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:payslipguyana/components/attendance_detail/controller/attendance_detail_controller.dart';
import 'package:payslipguyana/components/attendance_detail/data/repositories/attendance_repository.dart';
import 'package:payslipguyana/config/app_layout_styles.dart';
import 'package:payslipguyana/config/app_text_styles.dart';
import 'package:payslipguyana/config/palette.dart';
import 'package:payslipguyana/routes/routes.dart';
import 'package:payslipguyana/utils/format_date.dart';

class AttendanceDetailScreen extends StatefulWidget {
  AttendanceDetailScreen({required this.date,required this.filterDate,required this.firstInTime,required this.lastOutTime,
    required this.expectedInTime,required this.expectedOutTime,required this.totalHours,
    required this.actualHours,
    required this.statusDetail,Key? key}) : super(key: key);
  String date;
  String filterDate;
  String firstInTime;
  String lastOutTime;
  String expectedInTime;
  String expectedOutTime;
  String totalHours;
  String actualHours;
  String statusDetail;
  @override
  State<AttendanceDetailScreen> createState() => _AttendanceDetailScreenState();
}

class _AttendanceDetailScreenState extends State<AttendanceDetailScreen> {

  final AttendanceDetailController attendanceController = Get.put(
    AttendanceDetailController(AttendanceDetailRepository()),
  );

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    attendanceController.fetchAttendanceReportDetail(widget.date, context);
    return  Padding(
      padding: EdgeInsets.only(top: topPadding,left: 15.0,right: 15.0,bottom: 15.0),
      child: SingleChildScrollView(
      child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 15.0),
            topWidget(),
            SizedBox(height: 10.0),
            expectedSchedule(),
            attendanceList(),
            timeDurationWidget(),
            SizedBox(height: 10.0),
            statusDetailWidget(widget.statusDetail,widget.date,widget.firstInTime,context),
            SizedBox(height: 10.0),
           /* Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    padding: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors().blueColor,
                          AppColors().blueColor2,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),borderRadius: BorderRadius.circular(8.0)),
                    child: Text("Download Report", style: AppTextStyles().textStyle12WhiteBold)),
              ],
            ),
            SizedBox(height: 10.0),*/
          ],
        ),
      ),
    );
  }
  Widget topWidget(){
    return   Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(width: 10.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(widget.filterDate, style: AppTextStyles().textStyle13BoldBlack),
            Text(formatDateString(widget.date), style: AppTextStyles().textStyle12Black),
          ],
        )
      ],
    );
  }
  Widget expectedSchedule(){
    return Container(
        decoration: boxDecoration(color: Colors.blue,radius: 15.0),
        padding: EdgeInsets.only(left: 3.0),
        margin: EdgeInsets.only(bottom: 10.0),
        child:  Container(
            decoration: boxDecorationBorder(borderColor:Colors.black12,color: Colors.white,radius: 10.0),
            padding: EdgeInsets.all(15.0),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(  "Expected Schedule", style: AppTextStyles().textStyle12BlackBold),

                SizedBox(height: 10.0),
                Row(
                  children: [
                    Icon(Icons.login,size: 20.0,color: Colors.blue),
                    SizedBox(width: 10.0),
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("First In", style: AppTextStyles().textStyle12Black54),
                            Text( formatTimeFromApi(widget.expectedInTime), style: AppTextStyles().textStyle12BlackBold),
                          ],
                        )),
                    Icon(Icons.logout,size: 20.0,color: Colors.red),
                    SizedBox(width: 10.0),
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Last Out", style: AppTextStyles().textStyle12Black54),
                            Text(formatTimeFromApi(widget.expectedOutTime), style: AppTextStyles().textStyle12BlackBold),
                          ],
                        ))
                  ],
                ),
              ],
            ))
    );
  }
  String formatTimeFromApi(String dateTime) {
    try {
      if (dateTime == null || dateTime.isEmpty) {
        return "--";
      }
      final DateTime parsed = DateTime.parse(dateTime);
      return DateFormat('hh:mm a').format(parsed);
    } catch (e) {
      return "--";
    }
  }
  Widget attendanceList(){
    return  Container(
        decoration: boxDecoration(color: Colors.green,radius: 15.0),
        padding: EdgeInsets.only(left: 3.0),
        margin: EdgeInsets.only(bottom: 10.0),
        child:  Container(
            decoration: boxDecorationBorder(borderColor:Colors.black12,color: Colors.white,radius: 10.0),
            padding: EdgeInsets.all(15.0),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child:Text(  "Actual Attendance", style: AppTextStyles().textStyle12BlackBold)),
        Obx(() {
          if (attendanceController.isLoading.value) {
            return const Center(child: SizedBox());
          }
          final records = attendanceController.attendanceDetails;
          return Container(
                        padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 10.0),
                        decoration: boxDecoration(color: Colors.grey.shade200,radius: 8.0),
                        child: Text(
                            records.length<2? "${records.length} Record":
                            "${records.length} Records", style: AppTextStyles().textStyle12Black));})
                  ],
                ),
                SizedBox(height: 10.0),
                listWidget(),
                SizedBox(height: 10.0),
               /* Divider(
                  height: 1,color: Colors.black12,
                ),
                Padding(
                  padding: EdgeInsets.only(top: 10.0,bottom: 5.0),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("First In", style: AppTextStyles().textStyle12Black54),
                              SizedBox(width: 5.0),
                              Text( "07:30 AM", style: AppTextStyles().textStyle12BlackBold),
                            ],
                          )),
                      SizedBox(width: 10.0),
                      Expanded(
                          flex: 1,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("Last Out", style: AppTextStyles().textStyle12Black54),
                              SizedBox(width: 5.0),
                              Text("08:30 AM", style: AppTextStyles().textStyle12BlackBold),
                            ],
                          ))
                    ],
                  ),
                ),*/
              ],
            ))
    );
  }
  Widget listWidget(){
    return  Obx(() {
      if (attendanceController.isLoading.value) {
        return Center(child: CircularProgressIndicator(color: AppColors().blueColor));
      }

      final records = attendanceController.attendanceDetails;

      if (records.isEmpty) {
        return Center(
          child: Text("No data found!", style: AppTextStyles().textStyle14Black),
        );
      }

      return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const ScrollPhysics(),
      itemCount: attendanceController.attendanceDetails.length,
      itemBuilder: (context, index) {
        var data = attendanceController.attendanceDetails[index];
        return Container(
              decoration: boxDecoration(color: Colors.green.shade50,radius: 10.0),
              padding: EdgeInsets.all(8.0),
              margin: EdgeInsets.only(bottom: 5.0),
              child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 5.0,bottom: 10.0),
                        child: Row(
                          children: [
                            Expanded(child:Text(  "Session ${index+1}", style: AppTextStyles().textStyle12Green)),
                            Text(data.totalHoursText.toString(), style: AppTextStyles().textStyle12Black)
                          ],
                        ),
                      ),
                      Row(
                        children: [

                          Expanded(
                              flex: 1,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.login,size: 15.0,color: Colors.green),
                                  SizedBox(width: 5.0),
                                  Text("In", style: AppTextStyles().textStyle12Green),
                                  SizedBox(width: 10.0),
                                  Text( data.inTime.toString(), style: AppTextStyles().textStyle12BlackBold),
                                ],
                              )),
                          Expanded(
                              flex: 1,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Icon(Icons.logout,size: 15.0,color: Colors.red),
                                  SizedBox(width: 5.0),
                                  Text("Out", style: AppTextStyles().textStyle12Red),
                                  SizedBox(width: 10.0),
                                  Text( data.outTime.toString(), style: AppTextStyles().textStyle12BlackBold),
                                ],
                              )),
                        ],
                  ),
                    SizedBox(height: 5.0)
                    ],
              )
          );
      },
    );});
  }
  Widget timeDurationWidget(){
    return Container(
      decoration: boxDecorationBorder(radius: 15.0,color: Colors.deepPurple.shade50,borderColor: Colors.black12),
      padding: EdgeInsets.all(10.0),
      child: Column(
        children: [
          Row(children: [
            Container(
              decoration: boxDecorationCircle(color: Colors.deepPurple.shade100),
              padding: EdgeInsets.all(10.0),
              child: Icon(Icons.access_time_sharp,color: Colors.deepPurple.shade500,size: 20.0),
            ),
            SizedBox(width: 10.0),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
              Text( "Total Duration", style: AppTextStyles().textStyle12Black),
              Text( widget.totalHours, style: AppTextStyles().textStyle14BlackBold),
            ],))
          ],),
          SizedBox(height: 15.0),
          Row(children: [
            Container(
              decoration: boxDecorationCircle(color: Colors.blueGrey.shade100),
              padding: EdgeInsets.all(10.0),
              child: Icon(Icons.access_time_sharp,color: Colors.blue.shade500,size: 20.0),
            ),
            SizedBox(width: 10.0),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text( "Actual Duration", style: AppTextStyles().textStyle12Black),
                Text(widget. actualHours, style: AppTextStyles().textStyle14BlackBold),
              ],))
          ],),
        ],
      ),
    );
  }
  Widget statusDetailWidget(String title,String date,String startTime,BuildContext context){
    return Container(
      decoration: boxDecorationBorder(radius: 15.0,color: Colors.blue.shade50,borderColor: Colors.blue.shade200),
      padding: EdgeInsets.all(10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(Icons.access_time_sharp,size: 18.0,color: Colors.blue),
          SizedBox(width: 5.0),
          Expanded(child:
          Column(
      crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text( "Status Detail", style: AppTextStyles().textStyle12Black),
              Text( title, style: AppTextStyles().textStyle12Blue),
            ],
          )),
          SizedBox(width: 2.0),

          widget. statusDetail=="Worked on Holiday" ||
              widget.statusDetail==" Satisfactory 1.00 Hrs Extra" ||
              widget.statusDetail=="Worked on PUBLICHOLIDAY"?
          GestureDetector(
             onTap: ()=>context.go("/$routeDashboard/$routeAttendanceReport/$routeAddOvertimeTransaction2?date=$date&startTime=$startTime"),
            child: Container(
                padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 10.0),
                decoration: boxDecoration(color: Colors.blue,radius: 8.0),
                child: Text("Overtime", style: AppTextStyles().textStyle12White)),
          ):SizedBox()
        ],)
    );
  }

}
