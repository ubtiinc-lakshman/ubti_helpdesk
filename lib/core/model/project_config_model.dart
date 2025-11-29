class AppProjectResponse {
  final AppProject? appProject;

  AppProjectResponse({this.appProject});

  factory AppProjectResponse.fromJson(Map<String, dynamic> json) {
    return AppProjectResponse(
      appProject: json['app_project_by_pk'] != null
          ? AppProject.fromJson(json['app_project_by_pk'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'app_project_by_pk': appProject?.toJson(),
    };
  }
}

class AppProject {
  final String authority;
  final String clientId;
  final String geminiKey;
  final int id;
  final String openAiKey;
  final String organisation;
  final String project;
  final String redirectUri;
  final String tenantId;
  final String pat;

  AppProject({
    required this.authority,
    required this.clientId,
    required this.geminiKey,
    required this.id,
    required this.openAiKey,
    required this.organisation,
    required this.project,
    required this.redirectUri,
    required this.tenantId,
    required this.pat,
  });

  factory AppProject.fromJson(Map<String, dynamic> json) {
    return AppProject(
      authority: json['authority'] ?? '',
      clientId: json['clientId'] ?? '',
      geminiKey: json['geminiKey'] ?? '',
      id: json['id'] ?? 0,
      openAiKey: json['openAiKey'] ?? '',
      organisation: json['organisation'] ?? '',
      project: json['project'] ?? '',
      redirectUri: json['redirectUri'] ?? '',
      tenantId: json['tenantId'] ?? '',
      pat: json['pat'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'authority': authority,
      'clientId': clientId,
      'geminiKey': geminiKey,
      'id': id,
      'openAiKey': openAiKey,
      'organisation': organisation,
      'project': project,
      'redirectUri': redirectUri,
      'tenantId': tenantId,
      'pat': pat,
    };
  }
}
