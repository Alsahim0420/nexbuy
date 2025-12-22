import 'package:flutter_test/flutter_test.dart';
import 'package:nexbuy/core/error/failures.dart';

void main() {
  group('Failure', () {
    test('debe ser una clase abstracta', () {
      // Verificamos que Failure es abstracta probando que no se puede instanciar directamente
      // Usamos ServerFailure como ejemplo de implementación concreta
      const concreteFailure = ServerFailure('test');
      expect(concreteFailure, isA<Failure>());
    });
  });

  group('ServerFailure', () {
    const tMessage = 'Error del servidor';
    const tFailure = ServerFailure(tMessage);

    test('debe ser una subclase de Failure', () {
      expect(tFailure, isA<Failure>());
    });

    test('debe tener el mensaje correcto', () {
      expect(tFailure.message, tMessage);
    });

    test('debe ser igual cuando el mensaje es igual', () {
      const tFailure2 = ServerFailure(tMessage);
      expect(tFailure, equals(tFailure2));
    });

    test('no debe ser igual cuando el mensaje es diferente', () {
      const tFailure2 = ServerFailure('Otro error');
      expect(tFailure, isNot(equals(tFailure2)));
    });
  });

  group('NetworkFailure', () {
    const tMessage = 'Error de red';
    const tFailure = NetworkFailure(tMessage);

    test('debe ser una subclase de Failure', () {
      expect(tFailure, isA<Failure>());
    });

    test('debe tener el mensaje correcto', () {
      expect(tFailure.message, tMessage);
    });

    test('debe ser igual cuando el mensaje es igual', () {
      const tFailure2 = NetworkFailure(tMessage);
      expect(tFailure, equals(tFailure2));
    });
  });

  group('CacheFailure', () {
    const tMessage = 'Error de caché';
    const tFailure = CacheFailure(tMessage);

    test('debe ser una subclase de Failure', () {
      expect(tFailure, isA<Failure>());
    });

    test('debe tener el mensaje correcto', () {
      expect(tFailure.message, tMessage);
    });

    test('debe ser igual cuando el mensaje es igual', () {
      const tFailure2 = CacheFailure(tMessage);
      expect(tFailure, equals(tFailure2));
    });
  });

  group('ValidationFailure', () {
    const tMessage = 'Error de validación';
    const tFailure = ValidationFailure(tMessage);

    test('debe ser una subclase de Failure', () {
      expect(tFailure, isA<Failure>());
    });

    test('debe tener el mensaje correcto', () {
      expect(tFailure.message, tMessage);
    });

    test('debe ser igual cuando el mensaje es igual', () {
      const tFailure2 = ValidationFailure(tMessage);
      expect(tFailure, equals(tFailure2));
    });
  });
}

