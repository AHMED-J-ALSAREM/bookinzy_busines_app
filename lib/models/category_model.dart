// To parse this JSON data, do
//
//     final serviceCategoryModel = serviceCategoryModelFromJson(jsonString);

import 'dart:convert';

ServiceCategoryModel serviceCategoryModelFromJson(String str) => ServiceCategoryModel.fromJson(json.decode(str));

String serviceCategoryModelToJson(ServiceCategoryModel data) => json.encode(data.toJson());

class ServiceCategoryModel {
  String? name;
  int? parentId;
  int? tenantId;
  int? id;

  ServiceCategoryModel({
    this.name,
    this.parentId,
    this.tenantId,
    this.id,
  });

  factory ServiceCategoryModel.fromJson(Map<String, dynamic> json) => ServiceCategoryModel(
    name: json["name"],
    parentId: json["parent_id"],
    tenantId: json["tenant_id"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "parent_id": parentId,
    "tenant_id": tenantId,
    "id": id,
  };
}
