class AddressModel {
  AddressModel({
    this.address,
    this.id,
    this.email,
    this.username,
    this.password,
    this.firstName,
    this.lastName,
    this.phone,
    this.image,
  });

  AddressModel.fromJson(dynamic json) {
    address =
        json['address'] != null ? Address.fromJson(json['address']) : null;
    id = json['id'];
    email = json['email'];
    username = json['username'];
    password = json['password'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    phone = json['phone'];
    image = json['image'];
  }

  Address? address;
  int? id;
  String? email;
  String? username;
  String? password;
  String? firstName;
  String? lastName;
  String? phone;
  String? image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (address != null) {
      map['address'] = address?.toJson();
    }
    map['id'] = id;
    map['email'] = email;
    map['username'] = username;
    map['password'] = password;
    map['firstName'] = firstName;
    map['lastName'] = lastName;
    map['phone'] = phone;
    map['image'] = image;
    return map;
  }
}

class Address {
  Address({
    this.address,
    this.city,
    this.state,
    this.stateCode,
    this.postalCode,
    this.coordinates,
    this.country,
  });

  Address.fromJson(dynamic json) {
    address = json['address'];
    city = json['city'];
    state = json['state'];
    stateCode = json['stateCode'];
    postalCode = json['postalCode'];
    coordinates = json['coordinates'] != null
        ? Coordinates.fromJson(json['coordinates'])
        : null;
    country = json['country'];
  }

  String? address;
  String? city;
  String? state;
  String? stateCode;
  String? postalCode;
  Coordinates? coordinates;
  String? country;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['address'] = address;
    map['city'] = city;
    map['state'] = state;
    map['stateCode'] = stateCode;
    map['postalCode'] = postalCode;
    if (coordinates != null) {
      map['coordinates'] = coordinates?.toJson();
    }
    map['country'] = country;
    return map;
  }
}

class Coordinates {
  Coordinates({
    this.lat,
    this.lng,
  });

  Coordinates.fromJson(dynamic json) {
    lat = (json['lat'] as num?)?.toDouble();
    lng = (json['lng'] as num?)?.toDouble();
  }

  double? lat;
  double? lng;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['lat'] = lat;
    map['lng'] = lng;
    return map;
  }
}
