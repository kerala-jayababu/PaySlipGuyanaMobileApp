import 'package:package_info_plus/package_info_plus.dart';

Future<String> getAppVersion() async {
  try {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appName = packageInfo.appName;
    String packageName = packageInfo.packageName;
    String version = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    return version;
  } catch (e) {
   // debugPrint("Error getting app version: $e");
    return "0";
  }

}
