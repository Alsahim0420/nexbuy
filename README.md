# NexBuy - Aplicación E-Commerce

## Descripción General

NexBuy es una aplicación eCommerce completa desarrollada en Flutter que permite a los usuarios explorar, buscar y comprar productos de manera intuitiva. La aplicación consume datos de la API Fake Store y utiliza Material Design para la interfaz de usuario.

## Demo

![NexBuy Demo](https://res.cloudinary.com/panmecar/image/upload/v1769388822/shopyland/Grabaci%C3%B3n-de-pantalla-2026-01-23-a-la_s_-8.45.49_a.m._x9g0td.gif)

## Características Principales

- **Página Principal**: Vista general con productos destacados y promociones
- **Catálogo de Productos**: Navegación y filtrado por categorías
- **Búsqueda**: Búsqueda de productos por nombre, descripción o categoría
- **Detalle de Producto**: Información detallada con imágenes, descripción y ratings
- **Autenticación**: Sistema de registro e inicio de sesión
- **Carrito de Compras**: Gestión completa del carrito con ajuste de cantidades
- **Soporte y Contacto**: Información de contacto y formulario de contacto
- **Diseño Responsive**: Adaptable a diferentes tamaños de pantalla

## Tecnologías Utilizadas

- **Flutter**: Framework multiplataforma
- **Dart**: Lenguaje de programación
- **BLoC**: Gestión de estado (flutter_bloc)
- **GoRouter**: Navegación y routing
- **GetIt**: Inyección de dependencias
- **dartz**: Programación funcional (Either para manejo de errores)
- **http**: Cliente HTTP para consumir la API Fake Store
- **Material Design**: Sistema de diseño de Flutter

## Estructura del Proyecto

La aplicación sigue una arquitectura Clean Architecture con separación clara de responsabilidades:

```
lib/
├── main.dart                    # Punto de entrada de la aplicación
├── core/                        # Funcionalidades core
│   ├── error/                  # Manejo de errores
│   ├── injection/              # Inyección de dependencias (GetIt)
│   ├── usecase/                # Casos de uso base
│   └── util/                   # Utilidades
├── domain/                      # Capa de dominio (lógica de negocio)
│   ├── entities/               # Entidades de dominio
│   │   ├── product.dart
│   │   ├── user.dart
│   │   └── cart_item.dart
│   ├── repositories/           # Interfaces de repositorios
│   └── usecases/               # Casos de uso
│       ├── auth/               # Casos de uso de autenticación
│       ├── cart/               # Casos de uso del carrito
│       └── product/            # Casos de uso de productos
├── data/                        # Capa de datos
│   ├── datasources/            # Fuentes de datos (local y remoto)
│   ├── mappers/               # Mappers entre modelos y entidades
│   ├── models/                 # Modelos de datos
│   └── repositories/           # Implementaciones de repositorios
├── presentation/                # Capa de presentación
│   └── bloc/                   # BLoCs para gestión de estado
│       ├── auth/               # AuthBloc
│       ├── cart/               # CartBloc
│       └── product/            # ProductBloc
├── pages/                       # Páginas de la aplicación
│   ├── home_page.dart
│   ├── catalog_page.dart
│   ├── search_page.dart
│   ├── product_detail_page.dart
│   ├── login_page.dart
│   ├── register_page.dart
│   ├── cart_page.dart
│   └── support_page.dart
├── widgets/                     # Widgets reutilizables
│   ├── product_card.dart
│   └── cart_item_widget.dart
└── routes/                      # Configuración de rutas
    └── app_router.dart

bin/                             # Paquete de demostración
├── main.dart                    # Script de demostración
├── models/                      # Modelos del paquete
├── services/                    # Servicios (FakeStoreService)
└── utils/                       # Utilidades (Logger)

test/                            # Tests
├── bin/                        # Tests del paquete bin/
├── core/                       # Tests de core
├── data/                       # Tests de data layer
├── domain/                     # Tests de domain layer
├── integration/                # Tests de integración
├── pages/                      # Tests de páginas
├── presentation/               # Tests de BLoC
└── widgets/                    # Tests de widgets
```

## Instalación

### Requisitos Previos

- Flutter SDK 3.8.1 o superior
- Dart SDK 3.8.1 o superior
- Conexión a internet para descargar dependencias

### Pasos de Instalación

1. Clona el repositorio o descarga el código fuente
2. Navega al directorio del proyecto:
   ```bash
   cd nexbuy
   ```

3. Instala las dependencias:
   ```bash
   flutter pub get
   ```

4. Ejecuta la aplicación:
   ```bash
   flutter run
   ```

## Configuración

La aplicación está configurada para funcionar con:
- **API**: Fake Store API (https://fakestoreapi.com)
- **Diseño**: Material Design 3
- **Gestión de Estado**: BLoC Pattern
- **Inyección de Dependencias**: GetIt

## Funcionalidades Detalladas

### 1. Página Principal

- Muestra un banner de bienvenida
- Botones de acción rápida para navegar al catálogo o búsqueda
- Grid de productos destacados (mejor calificados)
- Diseño responsive que se adapta a diferentes tamaños de pantalla

### 2. Catálogo de Productos

- Lista completa de productos disponibles
- Filtrado por categorías
- Grid responsive que muestra productos en formato de tarjetas
- Navegación al detalle del producto al hacer clic

### 3. Búsqueda de Productos

- Búsqueda de productos
- Filtrado por nombre, descripción o categoría
- Muestra resultados en tiempo real

### 4. Detalle de Producto

- Imagen del producto
- Información completa: título, precio, descripción, rating
- Selector de cantidad
- Botón para agregar al carrito
- Validación de autenticación antes de agregar al carrito

### 5. Autenticación

#### Login
- Formulario con validación
- Campos: Email y contraseña
- Link a página de registro
- Botón para autocompletar usuario demo

#### Registro
- Formulario con validación completa
- Campos: Nombre, Email, Contraseña, Confirmar Contraseña
- Validación de coincidencia de contraseñas
- Link a página de login

**Nota**: La autenticación es simulada (no conecta con un backend real)

### 6. Carrito de Compras

- Lista de productos agregados
- Ajuste de cantidades
- Eliminación de productos
- Cálculo automático de totales
- Resumen del pedido
- Opción para limpiar el carrito
- Requiere autenticación

### 7. Soporte y Contacto

- Información de contacto (horarios, email, teléfono, dirección)
- Diseño responsive con layout adaptativo

## Arquitectura

La aplicación sigue una arquitectura Clean Architecture con las siguientes capas:

1. **Capa de Dominio (Domain)**: Contiene la lógica de negocio pura
   - Entidades: Objetos de negocio inmutables
   - Repositorios: Interfaces que definen contratos de datos
   - Use Cases: Lógica de negocio específica

2. **Capa de Datos (Data)**: Implementa las fuentes de datos
   - Data Sources: Acceso a datos (local y remoto)
   - Repositories: Implementaciones de los repositorios del dominio
   - Models: Modelos de datos para serialización

3. **Capa de Presentación (Presentation)**: Interfaz de usuario
   - BLoC: Gestión de estado reactiva
   - Pages: Pantallas de la aplicación
   - Widgets: Componentes reutilizables

### Gestión de Estado

Se utiliza el patrón BLoC para la gestión de estado:
- `ProductBloc`: Maneja el estado de productos (carga, filtrado, búsqueda)
- `AuthBloc`: Maneja el estado de autenticación (login, registro, logout)
- `CartBloc`: Gestiona el carrito de compras (agregar, eliminar, actualizar)

### Manejo de Errores

Se utiliza `Either` de la librería `dartz` para manejo funcional de errores:
- `Left`: Representa un error (Failure)
- `Right`: Representa un éxito (datos)

### Inyección de Dependencias

Se utiliza GetIt para la inyección de dependencias:
- Configuración centralizada en `injection_container.dart`
- Registro de BLoCs, use cases, repositorios y data sources

### Navegación

Se utiliza GoRouter para la navegación:
- Rutas definidas en `app_router.dart`
- Protección de rutas basada en autenticación
- Navegación tipo-stack con soporte para deep linking

## Testing

La aplicación incluye una suite completa de tests:

### Cobertura de Tests

- **Cobertura Total**: 86.0% (superior al 80% requerido)
- **Tests Unitarios**: Implementados para todas las capas
- **Tests de Widgets**: Implementados para widgets y páginas principales
- **Tests de Integración**: Implementados para flujos críticos
- **Tests del Paquete bin/**: Implementados

### Ejecutar Tests

```bash
# Ejecutar todos los tests con cobertura
flutter test --coverage

# Generar informe HTML (requiere lcov)
genhtml coverage/lcov.info -o coverage/html --no-function-coverage --no-branch-coverage
```

### Estructura de Tests

- `test/domain/`: Tests de entidades y casos de uso
- `test/data/`: Tests de repositorios, data sources y modelos
- `test/presentation/`: Tests de BLoC
- `test/pages/`: Tests de páginas
- `test/widgets/`: Tests de widgets
- `test/integration/`: Tests de integración
- `test/bin/`: Tests del paquete bin/

## Paquete bin/

El proyecto incluye un paquete de demostración en `bin/` que muestra:
- Consumo de la API Fake Store
- Modelos de datos inmutables
- Manejo de errores con Either
- Sistema de logging estructurado

Para ejecutar el paquete:
```bash
dart run bin/main.dart
```

## Limitaciones Conocidas

1. **Autenticación**: Es simulada, no hay persistencia real ni backend
2. **Pago**: El flujo de pago no está implementado
3. **Persistencia**: El carrito no persiste entre sesiones
4. **Favoritos**: No hay funcionalidad de favoritos
5. **Historial**: No hay historial de compras

## Mejoras Futuras

- [ ] Implementar persistencia local (SharedPreferences/SQLite)
- [ ] Agregar funcionalidad de favoritos
- [ ] Implementar flujo de pago completo
- [ ] Agregar historial de compras
- [ ] Implementar notificaciones push
- [ ] Agregar modo oscuro
- [ ] Implementar internacionalización (i18n)

## Problemas Conocidos

- La API Fake Store puede tener limitaciones de rate limiting
- Las imágenes pueden tardar en cargar en conexiones lentas

## Contribución

Para contribuir al proyecto:

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agrega nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## Licencia

Este proyecto es parte de una prueba técnica y está destinado únicamente para fines educativos y de evaluación.

## Autor

Desarrollado como parte de un proyecto académico

## Contacto

Para preguntas o sugerencias sobre esta implementación, por favor contacta al desarrollador.

---

**Nota**: Esta aplicación es un prototipo funcional diseñado para demostrar habilidades en desarrollo Flutter, arquitectura Clean Architecture, gestión de estado con BLoC, y testing con cobertura superior al 80%.
