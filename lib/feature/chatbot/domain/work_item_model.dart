class WorkItem {
  final int id;
  final String title;
  final String type;
  final String state;
  final String description;

  WorkItem({
    required this.id,
    required this.title,
    required this.type,
    required this.state,
    required this.description,
  });

  factory WorkItem.fromJson(Map<String, dynamic> json) {
    final fields = json["fields"] ?? {};

    return WorkItem(
      id: json["id"],
      title: fields["System.Title"] ?? "",
      type: fields["System.WorkItemType"] ?? "",
      state: fields["System.State"] ?? "",
      description: fields["System.Description"] ?? "",
    );
  }
}
