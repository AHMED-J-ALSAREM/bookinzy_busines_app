// To parse this JSON data, do
//
//     final workflowModel = workflowModelFromJson(jsonString);

import 'dart:convert';

WorkflowModel workflowModelFromJson(String str) => WorkflowModel.fromJson(json.decode(str));

String workflowModelToJson(WorkflowModel data) => json.encode(data.toJson());

class WorkflowModel {
  int? id;
  String? name;
  String? when;
  String? data;
  int? isActive;
  int? tenantId;

  WorkflowModel({
    this.id,
    this.name,
    this.when,
    this.data,
    this.isActive,
    this.tenantId,
  });

  factory WorkflowModel.fromJson(Map<String, dynamic> json) => WorkflowModel(
    id: json["id"],
    name: json["name"],
    when: json["when"],
    data: json["data"],
    isActive: json["is_active"],
    tenantId: json["tenant_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "when": when,
    "data": data,
    "is_active": isActive,
    "tenant_id": tenantId,
  };
}
