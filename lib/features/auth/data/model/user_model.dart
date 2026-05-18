class UserModel {
  final String phoneNum;
  final String otp;

  UserModel({required this.phoneNum, required this.otp});

  factory UserModel.fromMap(Map<String, dynamic> json) {

    return UserModel(
      phoneNum: json['phoneNUm'],
      otp: json['otp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "phoneNum": phoneNum,
      "otp": otp,
    };
  }
}
