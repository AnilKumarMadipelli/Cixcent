import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  final bool success;
  final User user;
  final String message;

  LoginResponse({
    this.success = false,
    this.user = const User(), // Default to an empty User object
    this.message = "",
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    success: json["success"] ?? false,
    user: json["user"] == null ? const User() : User.fromJson(json["user"]),
    message: json["message"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "user": user.toJson(),
    "message": message,
  };
}

class User {
  final String token;
  final String firstName;
  final String lastName;
  final String clientReference;
  final String mobileNumber;
  final String businessName;
  final String address;
  final String message;
  final String staffReference;
  final int roleId;
  final String roleReference;
  final String staffNumber;
  final List<Permission> permissions;
  final List<PagePermission> pagePermissions;
  final bool hasActiveSession;
  final bool allowAccountDelete;

  const User({
    this.token = "",
    this.firstName = "",
    this.lastName = "",
    this.clientReference = "",
    this.mobileNumber = "",
    this.businessName = "",
    this.address = "",
    this.message = "",
    this.staffReference = "",
    this.roleId = 0,
    this.roleReference = "",
    this.staffNumber = "",
    this.permissions = const [],
    this.pagePermissions = const [],
    this.hasActiveSession = false,
    this.allowAccountDelete = false,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    token: json["token"] ?? "",
    firstName: json["firstName"] ?? "",
    lastName: json["lastName"] ?? "",
    clientReference: json["clientReference"] ?? "",
    mobileNumber: json["mobileNumber"] ?? "",
    businessName: json["businessName"] ?? "",
    address: json["address"] ?? "",
    message: json["message"] ?? "",
    staffReference: json["staffReference"] ?? "",
    roleId: json["roleId"] ?? 0,
    roleReference: json["roleReference"] ?? "",
    staffNumber: json["staffNumber"] ?? "",
    hasActiveSession: json["hasActiveSession"] ?? false,
    allowAccountDelete: json["allowAccountDelete"] ?? false,
    permissions: json["permissions"] == null
        ? const []
        : List<Permission>.from(
        json["permissions"].map((x) => Permission.fromJson(x))),
    pagePermissions: json["pagePermissions"] == null
        ? const []
        : List<PagePermission>.from(
        json["pagePermissions"].map((x) => PagePermission.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "token": token,
    "firstName": firstName,
    "lastName": lastName,
    "clientReference": clientReference,
    "mobileNumber": mobileNumber,
    "businessName": businessName,
    "address": address,
    "message": message,
    "staffReference": staffReference,
    "roleId": roleId,
    "roleReference": roleReference,
    "staffNumber": staffNumber,
    "hasActiveSession": hasActiveSession,
    "allowAccountDelete": allowAccountDelete,
    "permissions": List<dynamic>.from(permissions.map((x) => x.toJson())),
    "pagePermissions": List<dynamic>.from(pagePermissions.map((x) => x.toJson())),
  };
}

class Permission {
  final int id;
  final String moduleName;
  final String name;

  const Permission({
    this.id = 0,
    this.moduleName = "",
    this.name = "",
  });

  factory Permission.fromJson(Map<String, dynamic> json) => Permission(
    id: json["id"] ?? 0,
    moduleName: json["moduleName"] ?? "",
    name: json["name"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "moduleName": moduleName,
    "name": name,
  };
}

class PagePermission {
  final int pageId;
  final String pageName;

  const PagePermission({
    this.pageId = 0,
    this.pageName = "",
  });

  factory PagePermission.fromJson(Map<String, dynamic> json) => PagePermission(
    pageId: json["pageId"] ?? 0,
    pageName: json["pageName"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "pageId": pageId,
    "pageName": pageName,
  };
}