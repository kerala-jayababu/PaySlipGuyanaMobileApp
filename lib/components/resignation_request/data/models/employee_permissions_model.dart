class EmployeePermissionsModel {
  bool? success;
  String? message;
  List<PermissionData>? data;

  EmployeePermissionsModel(
      {this.success, this.message, this.data});

  EmployeePermissionsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <PermissionData>[];
      json['data'].forEach((v) {
        data!.add(new PermissionData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PermissionData {
  int? idPayrollScreen;
  String? screenName;
  dynamic validPermissions;
  int? idParentPayrollScreen;
  int? idEmployeePermission;
  dynamic orderNumber;
  List<SubMenus>? subMenus;

  PermissionData(
      {this.idPayrollScreen,
        this.screenName,
        this.validPermissions,
        this.idParentPayrollScreen,
        this.idEmployeePermission,
        this.orderNumber,
        this.subMenus});

  PermissionData.fromJson(Map<String, dynamic> json) {
    idPayrollScreen = json['idPayrollScreen'];
    screenName = json['screenName'];
    validPermissions = json['validPermissions'];
    idParentPayrollScreen = json['idParentPayrollScreen'];
    idEmployeePermission = json['idEmployeePermission'];
    orderNumber = json['orderNumber'];
    if (json['subMenus'] != null) {
      subMenus = <SubMenus>[];
      json['subMenus'].forEach((v) {
        subMenus!.add(new SubMenus.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idPayrollScreen'] = this.idPayrollScreen;
    data['screenName'] = this.screenName;
    data['validPermissions'] = this.validPermissions;
    data['idParentPayrollScreen'] = this.idParentPayrollScreen;
    data['idEmployeePermission'] = this.idEmployeePermission;
    data['orderNumber'] = this.orderNumber;
    if (this.subMenus != null) {
      data['subMenus'] = this.subMenus!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubMenus {
  int? idPayrollScreen;
  String? screenName;
  String? screenCode;
  dynamic validPermissions;
  int? idParentPayrollScreen;
  dynamic orderNumber;
  dynamic apptype;
  dynamic enabled;
  int? idEmployeePermission;
  dynamic idRolePermission;

  SubMenus(
      {this.idPayrollScreen,
        this.screenName,
        this.screenCode,
        this.validPermissions,
        this.idParentPayrollScreen,
        this.orderNumber,
        this.apptype,
        this.enabled,
        this.idEmployeePermission,
        this.idRolePermission});

  SubMenus.fromJson(Map<String, dynamic> json) {
    idPayrollScreen = json['idPayrollScreen'];
    screenName = json['screenName'];
    screenCode = json['screenCode'];
    validPermissions = json['validPermissions'];
    idParentPayrollScreen = json['idParentPayrollScreen'];
    orderNumber = json['orderNumber'];
    apptype = json['apptype'];
    enabled = json['enabled'];
    idEmployeePermission = json['idEmployeePermission'];
    idRolePermission = json['idRolePermission'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['idPayrollScreen'] = this.idPayrollScreen;
    data['screenName'] = this.screenName;
    data['screenCode'] = this.screenCode;
    data['validPermissions'] = this.validPermissions;
    data['idParentPayrollScreen'] = this.idParentPayrollScreen;
    data['orderNumber'] = this.orderNumber;
    data['apptype'] = this.apptype;
    data['enabled'] = this.enabled;
    data['idEmployeePermission'] = this.idEmployeePermission;
    data['idRolePermission'] = this.idRolePermission;
    return data;
  }
}