class ApiConfig {
  static const String baseUrl = "https://ubti-stage-df-admin.azurewebsites.net";

  static const String forgotPassword = "$baseUrl/api/v1/Auth/ForgotPassword";
  static const String isRegistered = "$baseUrl/api/v1/Auth/IsRegistered";
  static const String token = "$baseUrl/common/oauth2/v2.0/token";
  static const String authLogin = "$baseUrl/auth/login";
}
