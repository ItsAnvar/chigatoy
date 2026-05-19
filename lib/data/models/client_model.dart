class Client {
  final String name;
  final String age;
  final String gender;

  Client({
    required this.name,
    required this.age,
    required this.gender,
  });

  Map<String, dynamic> toJson() => {
        "name": name,
        "age": age,
        "gender": gender,
      };

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      name: json["name"],
      age: json["age"],
      gender: json["gender"],
    );
  }
}