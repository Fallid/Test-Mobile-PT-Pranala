import 'dart:convert';

List<TodoList> todoListFromJson(String str) => List<TodoList>.from(json.decode(str).map((x) => TodoList.fromJson(x)));

String todoListToJson(List<TodoList> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TodoList {
    int userId;
    int id;
    String title;
    bool completed;

    TodoList({
        required this.userId,
        required this.id,
        required this.title,
        required this.completed,
    });

    factory TodoList.fromJson(Map<String, dynamic> json) => TodoList(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        completed: json["completed"],
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "completed": completed,
    };
}