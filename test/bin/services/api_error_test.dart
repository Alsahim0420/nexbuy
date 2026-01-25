import 'package:test/test.dart';
import '../../../bin/services/api_error.dart' as bin;

void main() {
  group('ApiError', () {
    test('NetworkError debe tener un mensaje', () {
      final error = bin.NetworkError('Error de conexión');
      expect(error.message, 'Error de conexión');
      expect(error.toString(), 'Error de conexión');
    });

    test('ServerError debe tener un mensaje y statusCode opcional', () {
      final error = bin.ServerError('Error del servidor', statusCode: 404);
      expect(error.message, 'Error del servidor');
      expect(error.statusCode, 404);
      expect(error.toString(), 'ServerError(404): Error del servidor');
    });

    test('ServerError sin statusCode debe mostrar mensaje sin código', () {
      final error = bin.ServerError('Error del servidor');
      expect(error.message, 'Error del servidor');
      expect(error.statusCode, isNull);
      expect(error.toString(), 'ServerError: Error del servidor');
    });

    test('ParsingError debe tener un mensaje', () {
      final error = bin.ParsingError('Error al parsear JSON');
      expect(error.message, 'Error al parsear JSON');
      expect(error.toString(), 'Error al parsear JSON');
    });

    test('UnknownError debe tener un mensaje', () {
      final error = bin.UnknownError('Error desconocido');
      expect(error.message, 'Error desconocido');
      expect(error.toString(), 'Error desconocido');
    });
  });
}
