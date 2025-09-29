// To parse this JSON data, do
//
//     final categoriesModal = categoriesModalFromJson(jsonString);

import 'dart:convert';

List<CategoriesModal> categoriesModalFromJson(String str) =>
    List<CategoriesModal>.from(
        json.decode(str).map((x) => CategoriesModal.fromJson(x)));

String categoriesModalToJson(List<CategoriesModal> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CategoriesModal {
  String? slug;
  String? name;
  String? url;

  CategoriesModal({
    this.slug,
    this.name,
    this.url,
  });

  factory CategoriesModal.fromJson(Map<String, dynamic> json) =>
      CategoriesModal(
        slug: json["slug"],
        name: json["name"],
        url: json["url"],
      );

  Map<String, dynamic> toJson() => {
        "slug": slug,
        "name": name,
        "url": url,
      };
}
