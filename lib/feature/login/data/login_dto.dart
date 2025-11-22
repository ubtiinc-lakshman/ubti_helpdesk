class UserDataModel {
  UserDataModel({
    required this.message,
    required this.statusCode,
    required this.result,
  });

  final String message;
  final int statusCode;
  final List<Result> result;

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      message: json["Message"] ?? "",
      statusCode: json["StatusCode"] ?? 0,
      result: json["Result"] == null
          ? []
          : List<Result>.from(json["Result"]!.map((x) => Result.fromJson(x))),
    );
  }

  Map<String, dynamic> toJson() => {
        "Message": message,
        "StatusCode": statusCode,
        "Result": result.map((x) => x?.toJson()).toList(),
      };
}

class Result {
  Result({
    required this.tenantId,
    required this.tenantName,
    required this.tenantCode,
    required this.authenticationTypeCode,
    required this.userId,
    required this.userName,
    required this.emailAddress,
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.roles,
    required this.organizationIDs,
    required this.token,
    required this.expiresUtc,
    required this.subscriptionId,
    required this.isMeterBillingEnabled,
    required this.subscriptionStatus,
    required this.isEmailVerified,
    required this.organizationName,
    required this.designation,
    required this.productCode,
    required this.productId,
    required this.appProductIds,
  });

  final int tenantId;
  final String tenantName;
  final String tenantCode;
  final String authenticationTypeCode;
  final int userId;
  final String userName;
  final String emailAddress;
  final String firstName;
  final String lastName;
  final String middleName;
  final String roles;
  final List<int> organizationIDs;
  final String token;
  final DateTime? expiresUtc;
  final String subscriptionId;
  final bool isMeterBillingEnabled;
  final String subscriptionStatus;
  final bool isEmailVerified;
  final String organizationName;
  final dynamic designation;
  final String productCode;
  final int productId;
  final List<dynamic> appProductIds;

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      tenantId: json["TenantID"] ?? 0,
      tenantName: json["TenantName"] ?? "",
      tenantCode: json["TenantCODE"] ?? "",
      authenticationTypeCode: json["AuthenticationTypeCODE"] ?? "",
      userId: json["UserID"] ?? 0,
      userName: json["UserName"] ?? "",
      emailAddress: json["EmailAddress"] ?? "",
      firstName: json["FirstName"] ?? "",
      lastName: json["LastName"] ?? "",
      middleName: json["MiddleName"] ?? "",
      roles: json["Roles"] ?? "",
      organizationIDs: json["OrganizationIDs"] == null
          ? []
          : List<int>.from(json["OrganizationIDs"]!.map((x) => x)),
      token: json["Token"] ?? "",
      expiresUtc: DateTime.tryParse(json["ExpiresUtc"] ?? ""),
      subscriptionId: json["SubscriptionId"] ?? "",
      isMeterBillingEnabled: json["IsMeterBillingEnabled"] ?? false,
      subscriptionStatus: json["SubscriptionStatus"] ?? "",
      isEmailVerified: json["IsEmailVerified"] ?? false,
      organizationName: json["OrganizationName"] ?? "",
      designation: json["Designation"],
      productCode: json["ProductCode"] ?? "",
      productId: json["ProductID"] ?? 0,
      appProductIds: json["AppProductIds"] == null
          ? []
          : List<dynamic>.from(json["AppProductIds"]!.map((x) => x)),
    );
  }

  Map<String, dynamic> toJson() => {
        "TenantID": tenantId,
        "TenantName": tenantName,
        "TenantCODE": tenantCode,
        "AuthenticationTypeCODE": authenticationTypeCode,
        "UserID": userId,
        "UserName": userName,
        "EmailAddress": emailAddress,
        "FirstName": firstName,
        "LastName": lastName,
        "MiddleName": middleName,
        "Roles": roles,
        "OrganizationIDs": organizationIDs.map((x) => x).toList(),
        "Token": token,
        "ExpiresUtc": expiresUtc?.toIso8601String(),
        "SubscriptionId": subscriptionId,
        "IsMeterBillingEnabled": isMeterBillingEnabled,
        "SubscriptionStatus": subscriptionStatus,
        "IsEmailVerified": isEmailVerified,
        "OrganizationName": organizationName,
        "Designation": designation,
        "ProductCode": productCode,
        "ProductID": productId,
        "AppProductIds": appProductIds.map((x) => x).toList(),
      };
}
