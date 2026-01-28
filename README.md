# Proyecto Dart: Consumo de API Fake Store


## Estructura del Proyecto

```
.
├── pubspec.yaml              # Configuración del proyecto Dart
├── main.dart                 # Script principal
├── test_simple.dart          # Script de prueba simple
├── models/                   # Modelos de datos inmutables
│   ├── product_model.dart   # Modelo de Producto
│   ├── category_model.dart  # Modelo de Categoría
│   └── user_model.dart      # Modelo de Usuario
├── services/                 # Servicios de API
│   ├── fake_store_service.dart # Servicio HTTP principal
│   └── api_error.dart        # Clases de error
├── utils/                     # Utilidades
│   └── logger.dart          # Sistema de logging
└── README.md                  # Esta documentación
```

## Endpoints Consumidos

1. **GET /products** - Obtiene todos los productos disponibles
2. **GET /products/categories** - Obtiene todas las categorías de productos
3. **GET /users** - Obtiene todos los usuarios registrados

## Instalación y Ejecución

### Requisitos Previos

- Dart SDK 3.8.1 o superior
- Conexión a internet

### Pasos para Ejecutar

1. Clona el repositorio:
   ```bash
   git clone https://github.com/Alsahim0420/nexbuy
   cd nexbuy
   ```

2. Instala las dependencias:
   ```bash
   dart pub get
   ```
   
   **IMPORTANTE**: Usa `dart pub get`

3. Ejecuta el script:
   ```bash
   dart run main.dart
   ```
   
   O para una prueba simple:
   ```bash
   dart run test_simple.dart
   ```



## Características del Proyecto

### 1. Modelos de Datos Inmutables

Todos los modelos utilizan `final` y constructores `const` para garantizar inmutabilidad:

- **ProductModel**: Representa un producto con id, título, precio, descripción, categoría, imagen y rating
- **CategoryModel**: Representa una categoría de productos
- **UserModel**: Representa un usuario con información completa (nombre, dirección, geolocalización)

### 2. Manejo de Errores con Either

El proyecto utiliza `Either<ApiError, Datos>` con una implementación propia (sin dependencias externas deprecadas):

- **Left (ApiError)**: Representa un error
  - `NetworkError`: Errores de conexión, timeout
  - `ServerError`: Errores HTTP (4xx, 5xx)
  - `ParsingError`: Errores al parsear JSON
  - `UnknownError`: Errores no categorizados
- **Right (Datos)**: Representa éxito con los datos


### 3. Servicio HTTP

`FakeStoreService` encapsula toda la lógica de comunicación con la API:
- Timeout de 10 segundos
- Manejo de errores completo
- Retorna `Either` para type safety

### 4. Presentación en Consola

El script muestra los datos de manera estructurada y legible:
- Formato con separadores visuales
- Información relevante de cada modelo
- Manejo visible de errores
- Limitación de resultados para legibilidad

## Ejemplo de Salida

```
──────────────────────────────────────────────────────────────────────────────
  Iniciando consumo de API Fake Store
──────────────────────────────────────────────────────────────────────────────

[INFO] Solicitando productos de la API...
[✓] Productos obtenidos exitosamente: 20

[INFO] Productos (mostrando primeros 5)
──────────────────────────────────────────────────────────────────────────────
  ID: 1
  Precio: $109.95
  Categoría: men's clothing
  Rating: 3.9 ⭐ (120 reseñas)
```

## Dependencias

- `http: ^1.2.0`: Cliente HTTP para realizar peticiones
- Implementación propia de `Either` en `core/either.dart` (sin dependencias deprecadas)




