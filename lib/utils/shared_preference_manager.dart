import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefManager {
  SharedPrefManager.internal();
  static final SharedPrefManager shared = SharedPrefManager.internal();
  factory SharedPrefManager() => shared;
  final String _loginStatus = "LoginStatus";
  final String _token = "Token";
  final String _userID = "UserID";
  final String _email = "UserEmail";
  final String _name = "UserName";
  final String _role = "UserRole";
  final String _image = "UserImage";

  Future<bool> getLoginStatus() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_loginStatus) ?? false;
  }

  Future<bool> setLoginStatus(bool loginStatus) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setBool(_loginStatus, loginStatus);
  }

  Future<String> getToken() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_token) ?? "";
  }

  Future<bool> setToken(userName) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_token, userName);
  }
  Future<String> getUserID() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_userID) ?? "";
  }

  Future<bool> setUserID(userID) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_userID, userID);
  }

  Future<String> getUserEmail() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_email) ?? "";
  }

  Future<bool> setUserEmail(email) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_email, email);
  }
  Future<String> getUserName() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_name) ?? "";
  }

  Future<bool> setUserName(name) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_name, name);
  }
  Future<String> getUserRole() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_role) ?? "";
  }

  Future<bool> setUserRole(role) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_role, role);
  }

  Future<String> getUserImage() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_image) ?? "";
  }

  Future<bool> setUserImage(role) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.setString(_image, role);
  }
  Future<void> clearUserData() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.remove(_loginStatus);
    await preferences.remove(_token);
    await preferences.remove(_userID);
    await preferences.remove(_email);
    await preferences.remove(_name);
    await preferences.remove(_role);
    await preferences.remove(_image);
    await preferences.clear();
  }

}
