/// Modelo de datos inmutable para representar un Usuario de la API Fake Store
class UserModel {
  final int id;
  final String email;
  final String username;
  final UserName name;
  final UserAddress address;
  final String phone;

  const UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
    required this.address,
    required this.phone,
  });

  /// Factory constructor para crear un UserModel desde JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      email: json['email'] as String,
      username: json['username'] as String,
      name: UserName.fromJson(json['name'] as Map<String, dynamic>),
      address: UserAddress.fromJson(json['address'] as Map<String, dynamic>),
      phone: json['phone'] as String,
    );
  }

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'username': username,
      'name': name.toJson(),
      'address': address.toJson(),
      'phone': phone,
    };
  }

  @override
  String toString() {
    return 'UserModel(id: $id, username: $username, email: $email, name: ${name.firstname} ${name.lastname})';
  }
}

/// Modelo de datos inmutable para representar el Nombre de un Usuario
class UserName {
  final String firstname;
  final String lastname;

  const UserName({
    required this.firstname,
    required this.lastname,
  });

  /// Factory constructor para crear un UserName desde JSON
  factory UserName.fromJson(Map<String, dynamic> json) {
    return UserName(
      firstname: json['firstname'] as String,
      lastname: json['lastname'] as String,
    );
  }

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
    };
  }

  @override
  String toString() => 'UserName(firstname: $firstname, lastname: $lastname)';
}

/// Modelo de datos inmutable para representar la Dirección de un Usuario
class UserAddress {
  final UserLocation geolocation;
  final String city;
  final String street;
  final int number;
  final String zipcode;

  const UserAddress({
    required this.geolocation,
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  /// Factory constructor para crear un UserAddress desde JSON
  factory UserAddress.fromJson(Map<String, dynamic> json) {
    return UserAddress(
      geolocation: UserLocation.fromJson(json['geolocation'] as Map<String, dynamic>),
      city: json['city'] as String,
      street: json['street'] as String,
      number: json['number'] as int,
      zipcode: json['zipcode'] as String,
    );
  }

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'geolocation': geolocation.toJson(),
      'city': city,
      'street': street,
      'number': number,
      'zipcode': zipcode,
    };
  }

  @override
  String toString() {
    return 'UserAddress(city: $city, street: $street, number: $number, zipcode: $zipcode)';
  }
}

/// Modelo de datos inmutable para representar la Geolocalización de una Dirección
class UserLocation {
  final String lat;
  final String long;

  const UserLocation({
    required this.lat,
    required this.long,
  });

  /// Factory constructor para crear un UserLocation desde JSON
  factory UserLocation.fromJson(Map<String, dynamic> json) {
    return UserLocation(
      lat: json['lat'] as String,
      long: json['long'] as String,
    );
  }

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'lat': lat,
      'long': long,
    };
  }

  @override
  String toString() => 'UserLocation(lat: $lat, long: $long)';
}
