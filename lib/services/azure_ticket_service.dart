// services/ticket_service.dart
import 'dart:convert';

import 'package:http/http.dart' as http;

class TicketService {
  final String organization;
  final String project;
  final String pat;

  TicketService({
    required this.organization,
    required this.project,
    required this.pat,
  });

  Future<void> createTicket(String title, String description) async {
    final url = Uri.parse(
        'https://dev.azure.com/$organization/$project/_apis/wit/workitems/\$Issue?api-version=7.0');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json-patch+json',
        'Authorization': 'Basic ${base64Encode(utf8.encode(':$pat'))}',
      },
      body: jsonEncode([
        {"op": "add", "path": "/fields/System.Title", "value": title},
        {
          "op": "add",
          "path": "/fields/System.Description",
          "value": description
        },
      ]),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to create ticket: ${response.body}');
    }
  }
}
