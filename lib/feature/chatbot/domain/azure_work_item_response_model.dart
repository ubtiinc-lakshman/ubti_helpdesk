class AzureWorkItem {
  final int id;
  final int rev;
  final WorkItemFields fields;
  final WorkItemLinks links;
  final String url;

  AzureWorkItem({
    required this.id,
    required this.rev,
    required this.fields,
    required this.links,
    required this.url,
  });

  factory AzureWorkItem.fromJson(Map<String, dynamic> json) {
    return AzureWorkItem(
      id: json['id'],
      rev: json['rev'],
      fields: WorkItemFields.fromJson(json['fields']),
      links: WorkItemLinks.fromJson(json['_links']),
      url: json['url'],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "rev": rev,
        "fields": fields.toJson(),
        "_links": links.toJson(),
        "url": url,
      };
}

/// ----------------------------------------
/// Fields
/// ----------------------------------------
class WorkItemFields {
  final String areaPath;
  final String teamProject;
  final String iterationPath;
  final String workItemType;
  final String state;
  final String reason;
  final String createdDate;
  final Identity createdBy;
  final String changedDate;
  final Identity changedBy;
  final int commentCount;
  final String title;
  final String boardColumn;
  final bool boardColumnDone;

  WorkItemFields({
    required this.areaPath,
    required this.teamProject,
    required this.iterationPath,
    required this.workItemType,
    required this.state,
    required this.reason,
    required this.createdDate,
    required this.createdBy,
    required this.changedDate,
    required this.changedBy,
    required this.commentCount,
    required this.title,
    required this.boardColumn,
    required this.boardColumnDone,
  });

  factory WorkItemFields.fromJson(Map<String, dynamic> json) {
    return WorkItemFields(
      areaPath: json["System.AreaPath"],
      teamProject: json["System.TeamProject"],
      iterationPath: json["System.IterationPath"],
      workItemType: json["System.WorkItemType"],
      state: json["System.State"],
      reason: json["System.Reason"],
      createdDate: json["System.CreatedDate"],
      createdBy: Identity.fromJson(json["System.CreatedBy"]),
      changedDate: json["System.ChangedDate"],
      changedBy: Identity.fromJson(json["System.ChangedBy"]),
      commentCount: json["System.CommentCount"],
      title: json["System.Title"],
      boardColumn: json["System.BoardColumn"],
      boardColumnDone: json["System.BoardColumnDone"],
    );
  }

  Map<String, dynamic> toJson() => {
        "System.AreaPath": areaPath,
        "System.TeamProject": teamProject,
        "System.IterationPath": iterationPath,
        "System.WorkItemType": workItemType,
        "System.State": state,
        "System.Reason": reason,
        "System.CreatedDate": createdDate,
        "System.CreatedBy": createdBy.toJson(),
        "System.ChangedDate": changedDate,
        "System.ChangedBy": changedBy.toJson(),
        "System.CommentCount": commentCount,
        "System.Title": title,
        "System.BoardColumn": boardColumn,
        "System.BoardColumnDone": boardColumnDone,
      };
}

/// ----------------------------------------
/// CreatedBy / ChangedBy Identity Node
/// ----------------------------------------
class Identity {
  final String displayName;
  final String url;
  final IdentityLinks links;
  final String id;
  final String uniqueName;
  final String imageUrl;
  final String descriptor;

  Identity({
    required this.displayName,
    required this.url,
    required this.links,
    required this.id,
    required this.uniqueName,
    required this.imageUrl,
    required this.descriptor,
  });

  factory Identity.fromJson(Map<String, dynamic> json) {
    return Identity(
      displayName: json["displayName"],
      url: json["url"],
      links: IdentityLinks.fromJson(json["_links"]),
      id: json["id"],
      uniqueName: json["uniqueName"],
      imageUrl: json["imageUrl"],
      descriptor: json["descriptor"],
    );
  }

  Map<String, dynamic> toJson() => {
        "displayName": displayName,
        "url": url,
        "_links": links.toJson(),
        "id": id,
        "uniqueName": uniqueName,
        "imageUrl": imageUrl,
        "descriptor": descriptor,
      };
}

class IdentityLinks {
  final AvatarLink avatar;

  IdentityLinks({required this.avatar});

  factory IdentityLinks.fromJson(Map<String, dynamic> json) {
    return IdentityLinks(
      avatar: AvatarLink.fromJson(json["avatar"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "avatar": avatar.toJson(),
      };
}

class AvatarLink {
  final String href;

  AvatarLink({required this.href});

  factory AvatarLink.fromJson(Map<String, dynamic> json) {
    return AvatarLink(href: json["href"]);
  }

  Map<String, dynamic> toJson() => {
        "href": href,
      };
}

/// ----------------------------------------
/// _links section
/// ----------------------------------------
class WorkItemLinks {
  final SimpleLink self;
  final SimpleLink updates;
  final SimpleLink revisions;
  final SimpleLink comments;
  final SimpleLink html;
  final SimpleLink workItemType;
  final SimpleLink fields;

  WorkItemLinks({
    required this.self,
    required this.updates,
    required this.revisions,
    required this.comments,
    required this.html,
    required this.workItemType,
    required this.fields,
  });

  factory WorkItemLinks.fromJson(Map<String, dynamic> json) {
    return WorkItemLinks(
      self: SimpleLink.fromJson(json["self"]),
      updates: SimpleLink.fromJson(json["workItemUpdates"]),
      revisions: SimpleLink.fromJson(json["workItemRevisions"]),
      comments: SimpleLink.fromJson(json["workItemComments"]),
      html: SimpleLink.fromJson(json["html"]),
      workItemType: SimpleLink.fromJson(json["workItemType"]),
      fields: SimpleLink.fromJson(json["fields"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "self": self.toJson(),
        "workItemUpdates": updates.toJson(),
        "workItemRevisions": revisions.toJson(),
        "workItemComments": comments.toJson(),
        "html": html.toJson(),
        "workItemType": workItemType.toJson(),
        "fields": fields.toJson(),
      };
}

class SimpleLink {
  final String href;

  SimpleLink({required this.href});

  factory SimpleLink.fromJson(Map<String, dynamic> json) {
    return SimpleLink(href: json["href"]);
  }

  Map<String, dynamic> toJson() => {"href": href};
}
