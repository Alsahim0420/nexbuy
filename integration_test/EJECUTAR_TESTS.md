# 🧪 Cómo Ejecutar los Tests de Integración

## Opción 1: Ejecutar en Chrome (Web) - ⚡ Más Rápido

Esta es la opción más rápida y recomendada para desarrollo:

```bash
# Ejecutar todos los tests en Chrome
flutter test integration_test/ -d chrome

# Ejecutar un test específico en Chrome
flutter test integration_test/auth_flow_test.dart -d chrome
flutter test integration_test/product_flow_test.dart -d chrome
flutter test integration_test/cart_flow_test.dart -d chrome
flutter test integration_test/app_test.dart -d chrome
```

## Opción 2: Ejecutar en Simulador iOS

```bash
# Primero, asegúrate de que el simulador esté corriendo
open -a Simulator

# Luego ejecuta los tests
flutter test integration_test/ -d "iPhone 17 Pro Max"

# O ejecuta un test específico
flutter test integration_test/auth_flow_test.dart -d "iPhone 17 Pro Max"
```

## Opción 3: Ejecutar en Dispositivo iOS Físico

```bash
# Ejecutar en tu iPhone conectado
flutter test integration_test/ -d "00008110-001934620C53801E"

# O usa el nombre del dispositivo
flutter test integration_test/ -d "iPhone de Pablo Andres"
```

## Opción 4: Ejecutar en macOS Desktop

```bash
flutter test integration_test/ -d macos
```

## Comandos Útiles

### Ver dispositivos disponibles
```bash
flutter devices
```

### Ejecutar con salida detallada (verbose)
```bash
flutter test integration_test/ -d chrome --verbose
```

### Ejecutar un test específico con nombre
```bash
flutter test integration_test/auth_flow_test.dart -d chrome --name "Login exitoso"
```

### Ejecutar con cobertura
```bash
flutter test integration_test/ -d chrome --coverage
```

## Ejemplo Completo - Primera Ejecución

```bash
# 1. Asegúrate de estar en el directorio del proyecto
cd /Users/pablo/Desktop/PRAGMA/nexbuy

# 2. Instala las dependencias (si no lo has hecho)
flutter pub get

# 3. Ejecuta los tests en Chrome (más rápido)
flutter test integration_test/ -d chrome

# 4. O ejecuta un test específico para empezar
flutter test integration_test/auth_flow_test.dart -d chrome
```

## ⚠️ Notas Importantes

1. **Primera ejecución puede ser lenta**: La primera vez que ejecutas los tests, Flutter necesita compilar la aplicación, lo cual puede tomar varios minutos.

2. **Conexión a Internet**: Los tests necesitan conexión a internet porque la app consume la API Fake Store.

3. **Tiempos de espera**: Los tests incluyen tiempos de espera para que la API responda. Si fallan, puede ser porque:
   - La API está lenta o no responde
   - Necesitas aumentar los tiempos de espera en los tests

4. **Chrome debe estar instalado**: Para ejecutar en Chrome, necesitas tener Google Chrome instalado.

## 🐛 Solución de Problemas

### Error: "No devices found"
```bash
# Verifica los dispositivos disponibles
flutter devices

# Si no hay dispositivos, inicia un emulador
flutter emulators --launch <emulator-id>
```

### Error: "TimeoutException"
- Los tests están esperando que la API responda
- Verifica tu conexión a internet
- Puede que necesites aumentar los tiempos de espera en los archivos de test

### Error: "Widget not found"
- Verifica que la UI no haya cambiado
- Usa `--verbose` para ver más detalles del error

### ⚠️ Problema: La app se "descompila" (crash) después del login

**Síntomas:**
- El test pasa el login exitosamente
- Pero luego falla al intentar verificar elementos del home
- Puede mostrar errores de widgets no encontrados

**Causa:**
Después del login, la aplicación necesita tiempo para:
1. Completar la autenticación
2. Redirigir al home
3. Cargar los productos destacados desde la API
4. Renderizar la UI completamente

**Solución aplicada:**
Los tests ahora incluyen tiempos de espera mejorados:
- Espera inicial después del tap del botón de login
- Tiempo adicional para la redirección
- Tiempo para que la página se cargue completamente
- Verificación condicional de elementos que pueden tardar en aparecer

**Si el problema persiste:**
1. Verifica tu conexión a internet (la app necesita la API Fake Store)
2. Aumenta los tiempos de espera en los tests si tu conexión es lenta
3. Ejecuta los tests con `--verbose` para ver exactamente dónde falla:
   ```bash
   flutter test integration_test/auth_flow_test.dart -d chrome --verbose
   ```
4. Verifica que la API Fake Store esté disponible y respondiendo

## 📊 Ver Resultados

Los tests mostrarán:
- ✅ Tests que pasaron
- ❌ Tests que fallaron con el error específico
- ⏱️ Tiempo total de ejecución

Ejemplo de salida:
```
00:02 +1: Login exitoso con usuario demo
00:05 +2: Navegación a página de registro
00:08 +3: All tests passed!
```

