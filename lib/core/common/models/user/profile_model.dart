import 'dart:convert';

class ProfileModel {
  final int id;
  final int userId;
  String profileImagePath;
  String selectGender;
  String maritalStatus;
  String fullName;
  DateTime dateOfBirth;
  String height;
  String weight;
  String education;
  String occupation;
  String income;
  String selfGotra;
  String maternalGotra;
  bool manglik;
  String city;
  String father;
  String fatherOccupation;
  String mother;
  String motherOccupation;
  dynamic brother;
  String sister;
  String contactNo;
  String email;
  String address;
  String aboutYourself;
  bool isverified;
  DateTime createdAt;
  DateTime updatedAt;
  bool liked;
  bool requestSent;
  int viewCount;

  ProfileModel({
    required this.id,
    required this.userId,
    required this.profileImagePath,
    required this.selectGender,
    required this.maritalStatus,
    required this.fullName,
    required this.dateOfBirth,
    required this.height,
    required this.weight,
    required this.education,
    required this.occupation,
    required this.income,
    required this.selfGotra,
    required this.maternalGotra,
    required this.manglik,
    required this.city,
    required this.father,
    required this.fatherOccupation,
    required this.mother,
    required this.motherOccupation,
    required this.brother,
    required this.sister,
    required this.contactNo,
    required this.email,
    required this.address,
    required this.aboutYourself,
    required this.isverified,
    required this.createdAt,
    required this.updatedAt,
    this.liked = false,
    this.requestSent = false,
    required this.viewCount,
  });

  ProfileModel copyWith(
          {int? id,
          int? userId,
          String? profileImagePath,
          String? selectGender,
          String? maritalStatus,
          String? fullName,
          DateTime? dateOfBirth,
          String? height,
          String? weight,
          String? education,
          String? occupation,
          String? income,
          String? selfGotra,
          String? maternalGotra,
          bool? manglik,
          String? city,
          String? father,
          String? fatherOccupation,
          String? mother,
          String? motherOccupation,
          dynamic brother,
          String? sister,
          String? contactNo,
          String? email,
          String? address,
          String? aboutYourself,
          bool? isverified,
          DateTime? createdAt,
          DateTime? updatedAt,
          bool? liked,
          int? viewCount,
          bool? requestSent}) =>
      ProfileModel(
          id: id ?? this.id,
          userId: userId ?? this.userId,
          profileImagePath: profileImagePath ?? this.profileImagePath,
          selectGender: selectGender ?? this.selectGender,
          maritalStatus: maritalStatus ?? this.maritalStatus,
          fullName: fullName ?? this.fullName,
          dateOfBirth: dateOfBirth ?? this.dateOfBirth,
          height: height ?? this.height,
          weight: weight ?? this.weight,
          education: education ?? this.education,
          occupation: occupation ?? this.occupation,
          income: income ?? this.income,
          selfGotra: selfGotra ?? this.selfGotra,
          maternalGotra: maternalGotra ?? this.maternalGotra,
          manglik: manglik ?? this.manglik,
          city: city ?? this.city,
          father: father ?? this.father,
          fatherOccupation: fatherOccupation ?? this.fatherOccupation,
          mother: mother ?? this.mother,
          motherOccupation: motherOccupation ?? this.motherOccupation,
          brother: brother ?? this.brother,
          sister: sister ?? this.sister,
          contactNo: contactNo ?? this.contactNo,
          email: email ?? this.email,
          address: address ?? this.address,
          aboutYourself: aboutYourself ?? this.aboutYourself,
          isverified: isverified ?? this.isverified,
          createdAt: createdAt ?? this.createdAt,
          updatedAt: updatedAt ?? this.updatedAt,
          liked: liked ?? this.liked,
          requestSent: requestSent ?? this.requestSent,
          viewCount: viewCount ?? this.viewCount
      );

  factory ProfileModel.fromJson(String str) =>
      ProfileModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ProfileModel.fromMap(Map<String, dynamic> json) => ProfileModel(
        id: json["id"] ?? 0,
        userId: json["user_id"] ?? 0,
        profileImagePath: json["profile_image_path"] ?? "",
        selectGender: json["select_gender"] ?? "",
        maritalStatus: json["marital_status"] ?? "",
        fullName: json["full_name"] ?? "",
        dateOfBirth: DateTime.parse(json["date_of_birth"] ?? "1999-12-12"),
        height: json["height"] ?? "",
        weight: json["weight"] ?? "",
        education: json["education"] ?? "",
        occupation: json["occupation"] ?? "",
        income: json["income"] ?? "",
        selfGotra: json["self_gotra"] ?? "",
        maternalGotra: json["maternal_gotra"] ?? "",
        manglik: (json["manglik"] is bool)
            ? json["manglik"]
            : json["manglik"] == 1
                ? true
                : false,
        city: json["city"] ?? "",
        father: json["father"] ?? "",
        fatherOccupation: json["father_occupation"] ?? "",
        mother: json["mother"] ?? "",
        motherOccupation: json["mother_occupation"] ?? "",
        brother: json["brother"] ?? "",
        sister: json["sister"] ?? "",
        contactNo: json["contact_no"] ?? "",
        email: json["email"] ?? "",
        address: json["address"] ?? "",
        aboutYourself: json["about_yourself"] ?? "",
        isverified: (json["isverified"] is bool)
            ? json["isverified"]
            : json["isverified"] == 1
                ? true
                : false,
        createdAt: DateTime.parse(json["created_at"] ?? "1999-12-12"),
        updatedAt: DateTime.parse(json["updated_at"] ?? "1999-12-12"),
        liked: json['liked'] ?? false,
        viewCount: json["view_count"],
        requestSent: (json["requestSent"] is bool)
            ? json["requestSent"]
            : json["requestSent"] == 1
                ? true
                : false,
      );

  Map<String, dynamic> toMap() => {
        // "id": id,
        "user_id": userId,
        "profile_image_path": profileImagePath,
        "select_gender": selectGender,
        "marital_status": maritalStatus,
        "full_name": fullName,
        "date_of_birth":
            "${dateOfBirth.year.toString().padLeft(4, '0')}-${dateOfBirth.month.toString().padLeft(2, '0')}-${dateOfBirth.day.toString().padLeft(2, '0')}",
        "height": height,
        "weight": weight,
        "education": education,
        "occupation": occupation,
        "income": income,
        "self_gotra": selfGotra,
        "maternal_gotra": maternalGotra,
        "manglik": manglik,
        "city": city,
        "father": father,
        "father_occupation": fatherOccupation,
        "mother": mother,
        "mother_occupation": motherOccupation,
        "brother": brother,
        "sister": sister,
        "contact_no": contactNo,
        "email": email,
        "address": address,
        "about_yourself": aboutYourself,
        "view_count": viewCount,
        "isverified": isverified == true ? 1 : 0,
        // "liked": liked == true ? 1 : 0,
        // "isverified": isverified,
        // "created_at": createdAt.toIso8601String(),
        // "updated_at": updatedAt.toIso8601String(),
      };

  static ProfileModel empty() => ProfileModel(
        id: 0,
        userId: 0,
        profileImagePath: "",
        selectGender: "",
        maritalStatus: "",
        fullName: "",
        dateOfBirth: DateTime.now(),
        height: "",
        weight: "",
        education: "",
        occupation: "",
        income: "",
        selfGotra: "",
        maternalGotra: "",
        manglik: false,
        city: "",
        father: "",
        fatherOccupation: "",
        mother: "",
        motherOccupation: "",
        brother: "",
        sister: "",
        contactNo: "",
        email: "",
        address: "",
        aboutYourself: "",
        isverified: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        viewCount: 0
      );
}
