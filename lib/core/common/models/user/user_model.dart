class UserModel {
  String? select;
  String? creatorId;
  String? id;
  String? name;
  String? age;
  String? selfcast;
  String? profession;
  String? manglik;
  String? address;
  String? url;
  bool? isRequestSent;
  num? height;
  num? weight;
  String? education;
  String? income;
  String? matrcast;
  String? fathername;
  String? fatheroccu;
  String? mothername;
  String? motheroccu;
  String? brother;
  String? sister;
  num? mobno;
  String? email;
  String? secaddress;
  String? aboutYourself;
  String? gender;
  String? maritalStatus;
  List<dynamic> favorite;
  List<dynamic> selfFavourite;
  List<dynamic> sendedReq;
  bool? isApproved;
  List<ReceivedRequestModel> receiveRequest;

  UserModel({
    this.select = '',
    this.name = '',
    this.creatorId = '',
    this.id = '',
    this.age = '',
    this.selfcast = '',
    this.profession = '',
    this.manglik = '',
    this.address = '',
    this.url = '',
    this.isRequestSent = false,
    this.isApproved = false,
    this.height = 0,
    this.weight = 0,
    this.education = '',
    this.income = '',
    this.matrcast = '',
    this.fathername = '',
    this.fatheroccu = '',
    this.mothername = '',
    this.motheroccu = '',
    this.brother = '',
    this.sister = '',
    this.mobno = 0000000000,
    this.email = '',
    this.secaddress = '',
    this.aboutYourself = '',
    this.maritalStatus = '',
    this.gender = '',
    this.sendedReq = const [],
    this.favorite = const [],
    this.selfFavourite = const [],
    this.receiveRequest = const [],
  });

  factory UserModel.fromFireStore(Map<String, dynamic> json) {
    return UserModel(
      creatorId: json['creatorId'],
      id: json['id'],
      select: json['select'],
      name: json['name'],
      age: json['age'],
      selfcast: json['cast'],
      profession: json['profession'],
      manglik: json['manglik'],
      address: json['address'],
      url: json['url'],
      isRequestSent: json['isRequestSent'] ?? false,
      isApproved: json['isApproved'] ?? false,
      height: json['height'],
      weight: json['weight'],
      education: json['education'],
      income: json['income'],
      matrcast: json['matrcast'],
      fathername: json['fathername'],
      fatheroccu: json['fatheroccu'],
      mothername: json['mothername'],
      motheroccu: json['motheroccu'],
      brother: json['brother'],
      sister: json['sister'],
      mobno: json['mobno'],
      email: json['email'],
      secaddress: json['secaddress'],
      favorite: json['favorite'] ?? [],
      maritalStatus: json['maritalStatus'],
      gender: json['gender'],
      selfFavourite: json['selfFavourite'] ?? [],
      sendedReq: json['sendedReq'] ?? [],
      aboutYourself: json['aboutYourself'],
      receiveRequest: (json['receiveRequest'] as List?)
              ?.map((receiver) => ReceivedRequestModel.fromFireStore(receiver))
              .toList() ??
          [],
    );
  }

  // Method to convert UserModel to a JSON object
  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'creatorId': creatorId,
      'name': name,
      'select': select,
      'age': age,
      'cast': selfcast,
      'profession': profession,
      'manglik': manglik,
      'address': address,
      'url': url,
      'isRequestSent': isRequestSent,
      'isApproved': isApproved,
      'height': height,
      'weight': weight,
      'education': education,
      'income': income,
      'matrcast': matrcast,
      'fathername': fathername,
      'fatheroccu': fatheroccu,
      'mothername': mothername,
      'motheroccu': motheroccu,
      'brother': brother,
      'sister': sister,
      'mobno': mobno,
      'email': email,
      'secaddress': secaddress,
      'favorite': favorite,
      'maritalStatus': maritalStatus,
      'sendedReq': sendedReq,
      'selfFavourite': selfFavourite,
      'aboutYourself': aboutYourself,
      'gender': gender,
      'receiveRequest':
          receiveRequest.map((receiver) => receiver.toFirestore()).toList(),
    };
  }
}

class ReceivedRequestModel {
  String? senderId;
  String? senderProfileId;
  String? receiverId;
  DateTime? sendTime;
  DateTime? updateTime;
  RequestType type;

  ReceivedRequestModel(
      {this.senderId,
      required this.senderProfileId,
      this.receiverId,
      this.sendTime,
      this.updateTime,
      required this.type});

  factory ReceivedRequestModel.fromFireStore(Map<String, dynamic> json) {
    return ReceivedRequestModel(
      type: firestoreStringValue(json['type'] ?? "Pending"),
      senderId: json['senderId'],
      senderProfileId: json['senderProfileId'] ?? "",
      receiverId: json['receiverId'],
      sendTime: json['sendTime'],
      updateTime: json['updateTime'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'senderId': senderId,
      'senderProfileId': senderProfileId,
      'receiverId': receiverId,
      'sendTime': sendTime,
      'updateTime': updateTime,
      'type': firetoString(type)
    };
  }

// Extension to convert a string to an enum value
}

enum RequestType { accepted, pending, rejected }

RequestType firestoreStringValue(String value) {
  switch (value) {
    case 'Accepted':
      return RequestType.accepted;
    case 'Pending':
      return RequestType.pending;
    case 'Rejected':
      return RequestType.rejected;
    default:
      return RequestType.pending;
  }
}

String firetoString(RequestType value) {
  switch (value) {
    case RequestType.accepted:
      return 'Accepted';

    case RequestType.pending:
      return 'Pending';
    case RequestType.rejected:
      return 'Rejected';
  }
}
