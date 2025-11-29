// services/ticket_service.dart
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../feature/chatbot/domain/azure_work_item_response_model.dart';
import '../feature/chatbot/domain/work_item_model.dart';

class AzureBoardService {
  final String organization;
  final String project;
  final String pat;

  AzureBoardService({
    required this.organization,
    required this.project,
    required this.pat,
  });

  /// Base URL
  String get _baseUrl =>
      "https://dev.azure.com/$organization/$project/_apis/wit";
  final url = Uri.parse(
    "https://dev.azure.com/OneByteArmy/Ubtiinc_point/_apis/wit/workitems/\$Issue?api-version=7.0",
  );

  /// Auth Header
  Map<String, String> get _headers => {
        "Content-Type": "application/json-patch+json",
        "Authorization": "Basic ${base64Encode(utf8.encode(':$pat'))}",
      };

  // -------------------------------------------------------------
  // 1️⃣ CREATE A WORK ITEM (Issue / Task / Bug / etc.)
  // -------------------------------------------------------------
  Future<AzureWorkItem> createWorkItem({
    required String type, // Issue, Bug, Task, User Story
    required String title,
    String? description,
  }) async {
    final url = Uri.parse("$_baseUrl/workitems/\$$type?api-version=7.0");
    final body = [
      {"op": "add", "path": "/fields/System.Title", "value": title},
      {"op": "add", "path": "/fields/System.Description", "value": description}
    ];

    final response =
        await http.patch(url, headers: _headers, body: jsonEncode(body));
    debugPrint("create work item: ${response.toString()}");
    if (response.statusCode == 200 || response.statusCode == 201) {
      return AzureWorkItem.fromJson(jsonDecode(response.body));
    } else {
      debugPrint("Failed to create work item: ${response.body}");
      throw Exception("Failed to create work item: ${response.body}");
    }
  }

  // -------------------------------------------------------------
  // 2️⃣ GET ALL WORK ITEMS (LIST)
  // -------------------------------------------------------------
  Future<List<WorkItem>> getWorkItems({int top = 20}) async {
    final url = Uri.parse(
        'https://dev.azure.com/$organization/$project/_apis/wit/wiql?api-version=7.0');

    final query = {
      "query":
          "SELECT [System.Id], [System.Title], [System.State] FROM WorkItems"
    };

    final response = await http.post(
      url,
      headers: _headers,
      body: jsonEncode(query),
    );
    if (response.statusCode == 200) {
      final workItemIds = (jsonDecode(response.body)["workItems"] as List)
          .map((e) => e["id"] as int)
          .toList();

      final result = <WorkItem>[];

      for (var id in workItemIds) {
        result.add(await getWorkItem(id));
      }
      debugPrint("create work item: ${response.toString()}");
      return result;
    } else {
      throw Exception("Failed to fetch items: ${response.body}");
    }
  }

  // -------------------------------------------------------------
  // 3️⃣ GET WORK ITEM BY ID
  // -------------------------------------------------------------
  Future<WorkItem> getWorkItem(int id) async {
    final url = Uri.parse(
        'https://dev.azure.com/$organization/$project/_apis/wit/workitems/$id?api-version=7.0');
    final response = await http.get(url, headers: _headers);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WorkItem.fromJson(data);
    } else {
      throw Exception("Failed to load work item: ${response.body}");
    }
  }

  // -------------------------------------------------------------
  // 4️⃣ UPDATE WORK ITEM
  // -------------------------------------------------------------
  Future<Map<String, dynamic>> updateWorkItem({
    required int id,
    String? title,
    String? description,
    String? state, // e.g. "Active", "Closed"
  }) async {
    final url = Uri.parse("$_baseUrl/workitems/$id?api-version=7.0");

    final List<Map<String, dynamic>> body = [];

    if (title != null) {
      body.add(
          {"op": "replace", "path": "/fields/System.Title", "value": title});
    }

    if (description != null) {
      body.add({
        "op": "replace",
        "path": "/fields/System.Description",
        "value": description
      });
    }

    if (state != null) {
      body.add(
          {"op": "replace", "path": "/fields/System.State", "value": state});
    }

    final response =
        await http.patch(url, headers: _headers, body: jsonEncode(body));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to update item: ${response.body}");
    }
  }

  // -------------------------------------------------------------
  // 5️⃣ DELETE WORK ITEM
  // -------------------------------------------------------------
  Future<void> deleteWorkItem(int id) async {
    final url = Uri.parse("$_baseUrl/workitems/$id?api-version=7.0");

    final response = await http.delete(url, headers: _headers);

    if (response.statusCode != 200) {
      throw Exception("Failed to delete: ${response.body}");
    }
  }
}
