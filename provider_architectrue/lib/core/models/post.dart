class Post {
  int userId;
  int id;
  String title;
  String body;
  int likes;
  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
    required this.likes,
  });
  Post.fromJson(Map<String, dynamic> json)
    : userId = json["userId"],
      id = json["id"],
      title = json["title"],
      body = json["body"],
      likes = 0;

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
    "likes": likes,
  };
}
