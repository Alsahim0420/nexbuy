# Prueba Técnica - Consumo de API Fake Store

## Descripción

Este script en Dart demuestra el consumo de la API Fake Store utilizando programación funcional con `Either` para el manejo de errores. El script consume tres endpoints diferentes y muestra los resultados de manera legible en la consola.

## Estructura del Proyecto

```
bin/
├── main.dart                    # Script principal
├── models/                      # Modelos de datos inmutables
│   ├── product_model.dart      # Modelo de Producto
│   ├── category_model.dart     # Modelo de Categoría
│   └── user_model.dart         # Modelo de Usuario
├── services/                    # Servicios de API
│   ├── fake_store_service.dart # Servicio HTTP principal
│   └── api_error.dart          # Clases de error
└── README.md                    # Esta documentación
```

## Endpoints Consumidos

1. **GET /products** - Obtiene todos los productos disponibles
2. **GET /products/categories** - Obtiene todas las categorías de productos
3. **GET /users** - Obtiene todos los usuarios registrados

## Diseño de Modelos de Datos

### 1. ProductModel

Modelo inmutable que representa un producto de la tienda.

**Propiedades:**
- `id` (int): Identificador único del producto
- `title` (String): Título del producto
- `price` (double): Precio del producto
- `description` (String): Descripción detallada
- `category` (String): Categoría a la que pertenece
- `image` (String): URL de la imagen del producto
- `rating` (ProductRating): Calificación del producto

**Inmutabilidad:** Todas las propiedades son `final` y el constructor es `const`, garantizando que una vez creado, el objeto no puede ser modificado.

**Métodos:**
- `fromJson()`: Factory constructor para crear instancias desde JSON
- `toJson()`: Convierte el modelo a formato JSON
- `toString()`: Representación legible del objeto

### 2. CategoryModel

Modelo inmutable que representa una categoría de productos.

**Propiedades:**
- `name` (String): Nombre de la categoría

**Inmutabilidad:** La propiedad es `final` y el constructor es `const`.

**Métodos:**
- `fromString()`: Factory constructor desde String
- `fromJson()`: Factory constructor desde JSON
- `toJson()`: Convierte a String

### 3. UserModel

Modelo inmutable que representa un usuario del sistema.

**Propiedades:**
- `id` (int): Identificador único del usuario
- `email` (String): Correo electrónico
- `username` (String): Nombre de usuario
- `name` (UserName): Nombre completo (firstname, lastname)
- `address` (UserAddress): Dirección completa del usuario
- `phone` (String): Número de teléfono

**Modelos anidados:**
- `UserName`: Nombre y apellido
- `UserAddress`: Dirección con geolocalización
- `UserLocation`: Coordenadas geográficas (lat, long)

**Inmutabilidad:** Todas las propiedades son `final` y los constructores son `const`.

## Solicitud y Procesamiento de la API

### Servicio HTTP (FakeStoreService)

El servicio `FakeStoreService` encapsula toda la lógica de comunicación con la API:

1. **Configuración:**
   - URL base: `https://fakestoreapi.com`
   - Cliente HTTP configurable (por defecto usa `http.Client()`)
   - Timeout de 10 segundos para todas las peticiones

2. **Métodos principales:**
   - `getProducts()`: Obtiene todos los productos
   - `getCategories()`: Obtiene todas las categorías
   - `getUsers()`: Obtiene todos los usuarios

3. **Flujo de procesamiento:**
   ```
   1. Construir URI del endpoint
   2. Realizar petición HTTP GET con timeout
   3. Verificar código de estado HTTP
   4. Parsear respuesta JSON
   5. Convertir JSON a modelos de datos
   6. Retornar Either<ApiError, Datos>
   ```

### Manejo de Errores

El servicio utiliza `Either` de la biblioteca `dartz` para manejo funcional de errores:

- **Left (ApiError)**: Representa un error
- **Right (Datos)**: Representa éxito con los datos

**Tipos de Error:**
- `NetworkError`: Errores de conexión, timeout
- `ServerError`: Errores HTTP (4xx, 5xx)
- `ParsingError`: Errores al parsear JSON
- `UnknownError`: Errores no categorizados

**Ejemplo de uso:**
```dart
final result = await service.getProducts();

result.fold(
  (error) => print('Error: ${error.message}'),
  (products) => print('Éxito: ${products.length} productos'),
);
```

## Implementación del Control de Errores con Either

### Ventajas de usar Either

1. **Type Safety**: El compilador fuerza el manejo de ambos casos (éxito y error)
2. **Inmutabilidad**: Los errores y datos son inmutables
3. **Composabilidad**: Fácil de combinar múltiples operaciones
4. **Funcional**: Sigue principios de programación funcional

### Patrón de Uso

```dart
Future<Either<ApiError, List<ProductModel>>> getProducts() async {
  try {
    // ... lógica de petición HTTP
    if (success) {
      return Right(products);  // Éxito
    } else {
      return Left(ServerError('...'));  // Error
    }
  } catch (e) {
    return Left(NetworkError('...'));  // Error
  }
}
```

### Manejo en el Consumidor

```dart
result.fold(
  // Caso Left (Error)
  (error) {
    // Manejar error
  },
  // Caso Right (Éxito)
  (data) {
    // Procesar datos
  },
);
```

## Presentación en Consola

El script principal (`main.dart`) muestra los datos de manera legible:

1. **Formato estructurado**: Usa separadores visuales (`=`, `-`)
2. **Información relevante**: Muestra los campos más importantes de cada modelo
3. **Manejo de errores visible**: Muestra claramente cuando ocurre un error
4. **Limitación de resultados**: Muestra solo los primeros elementos para legibilidad

### Ejemplo de Salida

```
================================================================================
CONSUMO DE API FAKE STORE - PRUEBA TÉCNICA
================================================================================

📦 ENDPOINT 1: OBTENER PRODUCTOS
URL: https://fakestoreapi.com/products

✅ Éxito: Se obtuvieron 20 productos

PRIMEROS 5 PRODUCTOS:

1. Fjallraven - Foldsack No. 1 Backpack
   ID: 1
   Precio: $109.95
   Categoría: men's clothing
   Rating: 3.9/5.0 (120 reseñas)
   Descripción: Your perfect pack for everyday use and walks in the forest...
```

## Ejecución

Para ejecutar el script:

```bash
# Instalar dependencias
flutter pub get

# Ejecutar el script
dart run bin/main.dart
```

## Decisiones de Diseño

### 1. Inmutabilidad en Modelos

**Decisión:** Todos los modelos son inmutables usando `final` y `const`.

**Razón:** 
- Previene bugs por mutación accidental
- Facilita el razonamiento sobre el código
- Mejora la seguridad en programación concurrente

### 2. Uso de Either para Errores

**Decisión:** Usar `Either<ApiError, Datos>` en lugar de excepciones o valores nulos.

**Razón:**
- Type safety: El compilador fuerza el manejo de errores
- Funcional: Sigue principios de programación funcional
- Explícito: Los errores son parte del tipo de retorno

### 3. Separación de Responsabilidades

**Decisión:** Separar modelos, servicios y lógica de presentación.

**Razón:**
- Mantenibilidad: Código más fácil de mantener y testear
- Reutilización: Los modelos y servicios pueden reutilizarse
- Claridad: Cada archivo tiene una responsabilidad única

### 4. Factory Constructors

**Decisión:** Usar factory constructors (`fromJson`) en lugar de constructores normales.

**Razón:**
- Flexibilidad: Permite lógica adicional durante la creación
- Convención: Patrón estándar en Dart para deserialización
- Validación: Permite validar datos antes de crear el objeto

## Dependencias

- `dartz: ^0.10.1`: Para el tipo `Either` y programación funcional
- `http: ^1.2.0`: Para realizar peticiones HTTP

## Conclusión

Este script demuestra:
- ✅ Consumo de múltiples endpoints de la API Fake Store
- ✅ Modelos de datos inmutables bien diseñados
- ✅ Manejo de errores funcional con Either
- ✅ Presentación clara y legible en consola
- ✅ Código bien estructurado y mantenible
