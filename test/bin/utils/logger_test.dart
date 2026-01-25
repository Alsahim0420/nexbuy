import 'package:test/test.dart';
import '../../../bin/utils/logger.dart' as bin;

void main() {
  group('Logger', () {
    test('info debe ejecutarse sin errores', () {
      expect(() => bin.Logger.info('Test message'), returnsNormally);
    });

    test('success debe ejecutarse sin errores', () {
      expect(() => bin.Logger.success('Test success'), returnsNormally);
    });

    test('warning debe ejecutarse sin errores', () {
      expect(() => bin.Logger.warning('Test warning'), returnsNormally);
    });

    test('error debe ejecutarse sin errores', () {
      expect(() => bin.Logger.error('Test error'), returnsNormally);
    });

    test('error con contexto debe ejecutarse sin errores', () {
      expect(
        () => bin.Logger.error(
          'Test error',
          context: {'key': 'value'},
        ),
        returnsNormally,
      );
    });

    test('data debe ejecutarse sin errores', () {
      expect(
        () => bin.Logger.data(
          'Test Title',
          {'key1': 'value1', 'key2': 'value2'},
        ),
        returnsNormally,
      );
    });

    test('section debe ejecutarse sin errores', () {
      expect(() => bin.Logger.section('Test Section'), returnsNormally);
    });

    test('list debe ejecutarse sin errores', () {
      expect(
        () => bin.Logger.list(
          'Test List',
          ['item1', 'item2', 'item3'],
        ),
        returnsNormally,
      );
    });

    test('list con maxItems debe ejecutarse sin errores', () {
      expect(
        () => bin.Logger.list(
          'Test List',
          ['item1', 'item2', 'item3', 'item4', 'item5'],
          maxItems: 3,
        ),
        returnsNormally,
      );
    });
  });
}
