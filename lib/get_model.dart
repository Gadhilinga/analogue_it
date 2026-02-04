// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

List<GetAllModel> welcomeFromJson(String str) => List<GetAllModel>.from(json.decode(str).map((x) => GetAllModel.fromJson(x)));

String welcomeToJson(List<GetAllModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetAllModel {
    final int? userId;
    final int? id;
    final String? title;
    final String? body;

    GetAllModel({
        this.userId,
        this.id,
        this.title,
        this.body,
    });

    factory GetAllModel.fromJson(Map<String, dynamic> json) => GetAllModel(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "body": body,
    };
}
