class AccountModel {
  String mobile;
  String name;
  String password;
  List profiles;
  AccountModel({
    this.mobile = '',
    this.name = '',
    this.password = '',
    this.profiles = const [],
  });
  factory AccountModel.fromFireStore(Map<String, dynamic>? json) {
    return AccountModel(
      mobile: json?['mobile'] ?? "",
      name: json?['name'] ?? "",
      password: json?['password'] ?? "",
      profiles: json?['profiles'] ?? [],
    );
  }
  Map<String, dynamic> toFirestore() {
    return {
      'mobile': mobile,
      'name': name,
      'password': password,
      'profiles': profiles,
    };
  }
}
