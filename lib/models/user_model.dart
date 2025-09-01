class UserModel {
  final String uid;
  final String name;
  final String email;
  final String? image;
  final int? phonenumber;

  UserModel({
    required this.name,
    required this.email,
    required this.uid,
    this.image,
    this.phonenumber,
  });
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      uid: json['uid'] ?? '',
      image: json['imge'],
      phonenumber: (json['phonenumber'] as num).toInt(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      name: 'name',
      email: "email",
      uid: "uid",
      phonenumber: 'phonenumber',
      image: "image",
    };
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? image,
    int? phonenumber,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      uid: uid,
      image: image ?? this.image,
      phonenumber: phonenumber ?? this.phonenumber,
    );
  }

  @override
  String toString() {
    return "UserModel(name: $name, email: $email, uid: $uid, image:$image, phonenumber:$phonenumber)";
  }
}
