class JokeModel {
  final String type;
  final String setup;
  final String punchline;
  final int id;

  JokeModel({
    required this.type,
    required this.setup,
    required this.punchline,
    required this.id,
  });

  JokeModel copyWith({
    String? type,
    String? setup,
    String? punchline,
    int? id,
  }) => JokeModel(
    type: type ?? this.type,
    setup: setup ?? this.setup,
    punchline: punchline ?? this.punchline,
    id: id ?? this.id,
  );

  factory JokeModel.fromJson(Map<String, dynamic> json) => JokeModel(
    type: json["type"],
    setup: json["setup"],
    punchline: json["punchline"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "type": type,
    "setup": setup,
    "punchline": punchline,
    "id": id,
  };
}
