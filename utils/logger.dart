/// Sistema de logging profesional para la aplicación
/// Proporciona diferentes niveles de log con formato estructurado
class Logger {
  /// Log de información general
  static void info(String message, {Map<String, dynamic>? context}) {
    _log(LogLevel.info, message, context: context);
  }

  /// Log de éxito/operación exitosa
  static void success(String message, {Map<String, dynamic>? context}) {
    _log(LogLevel.success, message, context: context);
  }

  /// Log de advertencia
  static void warning(String message, {Map<String, dynamic>? context}) {
    _log(LogLevel.warning, message, context: context);
  }

  /// Log de error
  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? context,
  }) {
    _log(
      LogLevel.error,
      message,
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  /// Log de datos estructurados (para mostrar información de modelos)
  static void data(String title, Map<String, dynamic> data) {
    final buffer = StringBuffer();
    buffer.writeln('\n${_getHeader(LogLevel.info)} $title');
    buffer.writeln(_getSeparator());

    data.forEach((key, value) {
      buffer.writeln('  $key: $value');
    });

    buffer.writeln(_getSeparator());
    // IMPORTANTE: Imprimir el buffer
    print(buffer.toString());
  }

  /// Log de sección (para agrupar información relacionada)
  static void section(String title) {
    final buffer = StringBuffer();
    buffer.writeln('\n${_getSeparator()}');
    buffer.writeln('  $title');
    buffer.writeln(_getSeparator());
    // IMPORTANTE: Imprimir el buffer
    print(buffer.toString());
  }

  /// Log de lista de items
  static void list(String title, List<String> items, {int? maxItems}) {
    final buffer = StringBuffer();
    buffer.writeln('\n${_getHeader(LogLevel.info)} $title');
    buffer.writeln(_getSeparator());

    final itemsToShow = maxItems != null && items.length > maxItems
        ? items.take(maxItems)
        : items;

    for (var i = 0; i < itemsToShow.length; i++) {
      buffer.writeln('  ${i + 1}. ${items[i]}');
    }

    if (maxItems != null && items.length > maxItems) {
      buffer.writeln('  ... y ${items.length - maxItems} elementos más');
    }

    buffer.writeln(_getSeparator());
    buffer.writeln('  Total: ${items.length}');
    // IMPORTANTE: Imprimir el buffer
    print(buffer.toString());
  }

  static void _log(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? context,
  }) {
    final buffer = StringBuffer();
    buffer.write(_getHeader(level));
    buffer.write(' $message');

    if (context != null && context.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('  Contexto:');
      context.forEach((key, value) {
        buffer.writeln('    $key: $value');
      });
    }

    if (error != null) {
      buffer.writeln();
      buffer.writeln('  Error: $error');
    }

    if (stackTrace != null) {
      buffer.writeln();
      buffer.writeln('  StackTrace: $stackTrace');
    }

    // IMPORTANTE: Imprimir el buffer
    print(buffer.toString());
  }

  static String _getHeader(LogLevel level) {
    switch (level) {
      case LogLevel.info:
        return '[INFO]';
      case LogLevel.success:
        return '[✓]';
      case LogLevel.warning:
        return '[⚠]';
      case LogLevel.error:
        return '[✗]';
    }
  }

  static String _getSeparator() {
    return '─' * 60;
  }
}

enum LogLevel { info, success, warning, error }
