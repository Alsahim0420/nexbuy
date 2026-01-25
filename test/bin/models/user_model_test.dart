import 'package:test/test.dart';
import '../../../bin/models/user_model.dart' as bin;

void main() {
  group('UserModel', () {
    test('debe crear un UserModel correctamente', () {
      final user = bin.UserModel(
        id: 1,
        email: 'test@example.com',
        username: 'testuser',
        name: bin.UserName(firstname: 'John', lastname: 'Doe'),
        address: bin.UserAddress(
          geolocation: bin.UserLocation(lat: '40.7128', long: '-74.0060'),
          city: 'New York',
          street: 'Main St',
          number: 123,
          zipcode: '10001',
        ),
        phone: '123-456-7890',
      );

      expect(user.id, 1);
      expect(user.email, 'test@example.com');
      expect(user.username, 'testuser');
      expect(user.name.firstname, 'John');
      expect(user.name.lastname, 'Doe');
      expect(user.address.city, 'New York');
      expect(user.phone, '123-456-7890');
    });

    test('debe crear un UserModel desde JSON', () {
      final json = {
        'id': 1,
        'email': 'test@example.com',
        'username': 'testuser',
        'name': {
          'firstname': 'John',
          'lastname': 'Doe',
        },
        'address': {
          'geolocation': {
            'lat': '40.7128',
            'long': '-74.0060',
          },
          'city': 'New York',
          'street': 'Main St',
          'number': 123,
          'zipcode': '10001',
        },
        'phone': '123-456-7890',
      };

      final user = bin.UserModel.fromJson(json);

      expect(user.id, 1);
      expect(user.email, 'test@example.com');
      expect(user.username, 'testuser');
      expect(user.name.firstname, 'John');
      expect(user.name.lastname, 'Doe');
      expect(user.address.city, 'New York');
      expect(user.address.street, 'Main St');
      expect(user.address.number, 123);
      expect(user.address.zipcode, '10001');
      expect(user.address.geolocation.lat, '40.7128');
      expect(user.address.geolocation.long, '-74.0060');
      expect(user.phone, '123-456-7890');
    });

    test('debe convertir un UserModel a JSON', () {
      final user = bin.UserModel(
        id: 1,
        email: 'test@example.com',
        username: 'testuser',
        name: bin.UserName(firstname: 'John', lastname: 'Doe'),
        address: bin.UserAddress(
          geolocation: bin.UserLocation(lat: '40.7128', long: '-74.0060'),
          city: 'New York',
          street: 'Main St',
          number: 123,
          zipcode: '10001',
        ),
        phone: '123-456-7890',
      );

      final json = user.toJson();

      expect(json['id'], 1);
      expect(json['email'], 'test@example.com');
      expect(json['username'], 'testuser');
      expect(json['name']['firstname'], 'John');
      expect(json['name']['lastname'], 'Doe');
      expect(json['address']['city'], 'New York');
      expect(json['phone'], '123-456-7890');
    });
  });

  group('UserName', () {
    test('debe crear un UserName correctamente', () {
      final name = bin.UserName(firstname: 'John', lastname: 'Doe');
      expect(name.firstname, 'John');
      expect(name.lastname, 'Doe');
    });

    test('debe crear un UserName desde JSON', () {
      final json = {
        'firstname': 'John',
        'lastname': 'Doe',
      };

      final name = bin.UserName.fromJson(json);
      expect(name.firstname, 'John');
      expect(name.lastname, 'Doe');
    });

    test('debe convertir un UserName a JSON', () {
      final name = bin.UserName(firstname: 'John', lastname: 'Doe');
      final json = name.toJson();

      expect(json['firstname'], 'John');
      expect(json['lastname'], 'Doe');
    });
  });

  group('UserAddress', () {
    test('debe crear un UserAddress correctamente', () {
      final address = bin.UserAddress(
        geolocation: bin.UserLocation(lat: '40.7128', long: '-74.0060'),
        city: 'New York',
        street: 'Main St',
        number: 123,
        zipcode: '10001',
      );

      expect(address.city, 'New York');
      expect(address.street, 'Main St');
      expect(address.number, 123);
      expect(address.zipcode, '10001');
    });

    test('debe crear un UserAddress desde JSON', () {
      final json = {
        'geolocation': {
          'lat': '40.7128',
          'long': '-74.0060',
        },
        'city': 'New York',
        'street': 'Main St',
        'number': 123,
        'zipcode': '10001',
      };

      final address = bin.UserAddress.fromJson(json);
      expect(address.city, 'New York');
      expect(address.street, 'Main St');
      expect(address.number, 123);
      expect(address.zipcode, '10001');
    });
  });

  group('UserLocation', () {
    test('debe crear un UserLocation correctamente', () {
      final location = bin.UserLocation(lat: '40.7128', long: '-74.0060');
      expect(location.lat, '40.7128');
      expect(location.long, '-74.0060');
    });

    test('debe crear un UserLocation desde JSON', () {
      final json = {
        'lat': '40.7128',
        'long': '-74.0060',
      };

      final location = bin.UserLocation.fromJson(json);
      expect(location.lat, '40.7128');
      expect(location.long, '-74.0060');
    });
  });
}
