class UserData {
  int userId;
  int id;
  String title;
  bool completed;

  UserData({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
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
