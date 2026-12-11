class UserModel {
  String id;
  String name;
  String address;
  String contact;
  String email;

  //named argument constructor
  UserModel({
    required this.id,
    required this.name,
    required this.address,
    required this.contact,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'contact': contact,
      'email': email,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      name: map['name'] as String,
      address: map['address'] as String,
      contact: map['contact'] as String,
      email: map['email'] as String,
    );
  }
}

