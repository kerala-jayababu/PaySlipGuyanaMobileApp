import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

void openPlayStore() async {
  final url = Platform.isAndroid
      ? "https://play.google.com/store/apps/details?id=com.payslip.guyana"
      : "https://apps.apple.com/app/idYOUR_APP_ID";

  if (await canLaunchUrl(Uri.parse(url))) {
    await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  }
}
